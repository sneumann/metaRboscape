#' Create a new ProjectInfo
#'
#' @description
#' ProjectInfo Class
#'
#' @docType class
#' @title ProjectInfo
#' @description ProjectInfo Class
#' @format An \code{R6Class} generator object
#' @field projectId  character [optional]
#' @field name  character [optional]
#' @field description  character [optional]
#' @field owner  character [optional]
#' @field experiments  list(\link{ExperimentInfo}) [optional]
#' @field creationDate  integer [optional]
#' @field attribute  list(\link{SampleAttributeType}) [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
ProjectInfo <- R6::R6Class(
  "ProjectInfo",
  public = list(
    `projectId` = NULL,
    `name` = NULL,
    `description` = NULL,
    `owner` = NULL,
    `experiments` = NULL,
    `creationDate` = NULL,
    `attribute` = NULL,

    #' @description
    #' Initialize a new ProjectInfo class.
    #'
    #' @param projectId projectId
    #' @param name name
    #' @param description description
    #' @param owner owner
    #' @param experiments experiments
    #' @param creationDate creationDate
    #' @param attribute attribute
    #' @param ... Other optional arguments.
    initialize = function(`projectId` = NULL, `name` = NULL, `description` = NULL, `owner` = NULL, `experiments` = NULL, `creationDate` = NULL, `attribute` = NULL, ...) {
      if (!is.null(`projectId`)) {
        if (!(is.character(`projectId`) && length(`projectId`) == 1)) {
          stop(paste("Error! Invalid data for `projectId`. Must be a string:", `projectId`))
        }
        self$`projectId` <- `projectId`
      }
      if (!is.null(`name`)) {
        if (!(is.character(`name`) && length(`name`) == 1)) {
          stop(paste("Error! Invalid data for `name`. Must be a string:", `name`))
        }
        self$`name` <- `name`
      }
      if (!is.null(`description`)) {
        if (!(is.character(`description`) && length(`description`) == 1)) {
          stop(paste("Error! Invalid data for `description`. Must be a string:", `description`))
        }
        self$`description` <- `description`
      }
      if (!is.null(`owner`)) {
        if (!(is.character(`owner`) && length(`owner`) == 1)) {
          stop(paste("Error! Invalid data for `owner`. Must be a string:", `owner`))
        }
        self$`owner` <- `owner`
      }
      if (!is.null(`experiments`)) {
        stopifnot(is.vector(`experiments`), length(`experiments`) != 0)
        sapply(`experiments`, function(x) stopifnot(R6::is.R6(x)))
        self$`experiments` <- `experiments`
      }
      if (!is.null(`creationDate`)) {
        if (!(is.numeric(`creationDate`) && length(`creationDate`) == 1)) {
          stop(paste("Error! Invalid data for `creationDate`. Must be an integer:", `creationDate`))
        }
        self$`creationDate` <- `creationDate`
      }
      if (!is.null(`attribute`)) {
        stopifnot(is.vector(`attribute`), length(`attribute`) != 0)
        sapply(`attribute`, function(x) stopifnot(R6::is.R6(x)))
        self$`attribute` <- `attribute`
      }
    },

    #' @description
    #' Convert to an R object. This method is deprecated. Use `toSimpleType()` instead.
    toJSON = function() {
      .Deprecated(new = "toSimpleType", msg = "Use the '$toSimpleType()' method instead since that is more clearly named. Use '$toJSONString()' to get a JSON string")
      return(self$toSimpleType())
    },

    #' @description
    #' Convert to a List
    #'
    #' Convert the R6 object to a list to work more easily with other tooling.
    #'
    #' @return ProjectInfo as a base R list.
    #' @examples
    #' # convert array of ProjectInfo (x) to a data frame
    #' \dontrun{
    #' library(purrr)
    #' library(tibble)
    #' df <- x |> map(\(y)y$toList()) |> map(as_tibble) |> list_rbind()
    #' df
    #' }
    toList = function() {
      return(self$toSimpleType())
    },

    #' @description
    #' Convert ProjectInfo to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      ProjectInfoObject <- list()
      if (!is.null(self$`projectId`)) {
        ProjectInfoObject[["projectId"]] <-
          self$`projectId`
      }
      if (!is.null(self$`name`)) {
        ProjectInfoObject[["name"]] <-
          self$`name`
      }
      if (!is.null(self$`description`)) {
        ProjectInfoObject[["description"]] <-
          self$`description`
      }
      if (!is.null(self$`owner`)) {
        ProjectInfoObject[["owner"]] <-
          self$`owner`
      }
      if (!is.null(self$`experiments`)) {
        ProjectInfoObject[["experiments"]] <-
          lapply(self$`experiments`, function(x) x$toSimpleType())
      }
      if (!is.null(self$`creationDate`)) {
        ProjectInfoObject[["creationDate"]] <-
          self$`creationDate`
      }
      if (!is.null(self$`attribute`)) {
        ProjectInfoObject[["attribute"]] <-
          lapply(self$`attribute`, function(x) x$toSimpleType())
      }
      return(ProjectInfoObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of ProjectInfo
    #'
    #' @param input_json the JSON input
    #' @return the instance of ProjectInfo
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`projectId`)) {
        self$`projectId` <- this_object$`projectId`
      }
      if (!is.null(this_object$`name`)) {
        self$`name` <- this_object$`name`
      }
      if (!is.null(this_object$`description`)) {
        self$`description` <- this_object$`description`
      }
      if (!is.null(this_object$`owner`)) {
        self$`owner` <- this_object$`owner`
      }
      if (!is.null(this_object$`experiments`)) {
        self$`experiments` <- ApiClient$new()$deserializeObj(this_object$`experiments`, "array[ExperimentInfo]", loadNamespace("metaRboscape"))
      }
      if (!is.null(this_object$`creationDate`)) {
        self$`creationDate` <- this_object$`creationDate`
      }
      if (!is.null(this_object$`attribute`)) {
        self$`attribute` <- ApiClient$new()$deserializeObj(this_object$`attribute`, "array[SampleAttributeType]", loadNamespace("metaRboscape"))
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return ProjectInfo in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of ProjectInfo
    #'
    #' @param input_json the JSON input
    #' @return the instance of ProjectInfo
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`projectId` <- this_object$`projectId`
      self$`name` <- this_object$`name`
      self$`description` <- this_object$`description`
      self$`owner` <- this_object$`owner`
      self$`experiments` <- ApiClient$new()$deserializeObj(this_object$`experiments`, "array[ExperimentInfo]", loadNamespace("metaRboscape"))
      self$`creationDate` <- this_object$`creationDate`
      self$`attribute` <- ApiClient$new()$deserializeObj(this_object$`attribute`, "array[SampleAttributeType]", loadNamespace("metaRboscape"))
      self
    },

    #' @description
    #' Validate JSON input with respect to ProjectInfo and throw an exception if invalid
    #'
    #' @param input the JSON input
    validateJSON = function(input) {
      input_json <- jsonlite::fromJSON(input)
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of ProjectInfo
    toString = function() {
      self$toJSONString()
    },

    #' @description
    #' Return true if the values in all fields are valid.
    #'
    #' @return true if the values in all fields are valid.
    isValid = function() {
      TRUE
    },

    #' @description
    #' Return a list of invalid fields (if any).
    #'
    #' @return A list of invalid fields (if any).
    getInvalidFields = function() {
      invalid_fields <- list()
      invalid_fields
    },

    #' @description
    #' Print the object
    print = function() {
      print(jsonlite::prettify(self$toJSONString()))
      invisible(self)
    }
  ),
  # Lock the class to prevent modifications to the method or field
  lock_class = TRUE
)
## Uncomment below to unlock the class to allow modifications of the method or field
# ProjectInfo$unlock()
#
## Below is an example to define the print function
# ProjectInfo$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# ProjectInfo$lock()

