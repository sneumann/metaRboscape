#' Create a new ExperimentInfo
#'
#' @description
#' ExperimentInfo Class
#'
#' @docType class
#' @title ExperimentInfo
#' @description ExperimentInfo Class
#' @format An \code{R6Class} generator object
#' @field experimentId  character [optional]
#' @field name  character [optional]
#' @field groupColors  character [optional]
#' @field groupSymbols  character [optional]
#' @field creationDate  integer [optional]
#' @field samples  list(\link{SampleInfo}) [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
ExperimentInfo <- R6::R6Class(
  "ExperimentInfo",
  public = list(
    `experimentId` = NULL,
    `name` = NULL,
    `groupColors` = NULL,
    `groupSymbols` = NULL,
    `creationDate` = NULL,
    `samples` = NULL,

    #' @description
    #' Initialize a new ExperimentInfo class.
    #'
    #' @param experimentId experimentId
    #' @param name name
    #' @param groupColors groupColors
    #' @param groupSymbols groupSymbols
    #' @param creationDate creationDate
    #' @param samples samples
    #' @param ... Other optional arguments.
    initialize = function(`experimentId` = NULL, `name` = NULL, `groupColors` = NULL, `groupSymbols` = NULL, `creationDate` = NULL, `samples` = NULL, ...) {
      if (!is.null(`experimentId`)) {
        if (!(is.character(`experimentId`) && length(`experimentId`) == 1)) {
          stop(paste("Error! Invalid data for `experimentId`. Must be a string:", `experimentId`))
        }
        self$`experimentId` <- `experimentId`
      }
      if (!is.null(`name`)) {
        if (!(is.character(`name`) && length(`name`) == 1)) {
          stop(paste("Error! Invalid data for `name`. Must be a string:", `name`))
        }
        self$`name` <- `name`
      }
      if (!is.null(`groupColors`)) {
        if (!(is.character(`groupColors`) && length(`groupColors`) == 1)) {
          stop(paste("Error! Invalid data for `groupColors`. Must be a string:", `groupColors`))
        }
        self$`groupColors` <- `groupColors`
      }
      if (!is.null(`groupSymbols`)) {
        if (!(is.character(`groupSymbols`) && length(`groupSymbols`) == 1)) {
          stop(paste("Error! Invalid data for `groupSymbols`. Must be a string:", `groupSymbols`))
        }
        self$`groupSymbols` <- `groupSymbols`
      }
      if (!is.null(`creationDate`)) {
        if (!(is.numeric(`creationDate`) && length(`creationDate`) == 1)) {
          stop(paste("Error! Invalid data for `creationDate`. Must be an integer:", `creationDate`))
        }
        self$`creationDate` <- `creationDate`
      }
      if (!is.null(`samples`)) {
        stopifnot(is.vector(`samples`), length(`samples`) != 0)
        sapply(`samples`, function(x) stopifnot(R6::is.R6(x)))
        self$`samples` <- `samples`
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
    #' @return ExperimentInfo as a base R list.
    #' @examples
    #' # convert array of ExperimentInfo (x) to a data frame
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
    #' Convert ExperimentInfo to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      ExperimentInfoObject <- list()
      if (!is.null(self$`experimentId`)) {
        ExperimentInfoObject[["experimentId"]] <-
          self$`experimentId`
      }
      if (!is.null(self$`name`)) {
        ExperimentInfoObject[["name"]] <-
          self$`name`
      }
      if (!is.null(self$`groupColors`)) {
        ExperimentInfoObject[["groupColors"]] <-
          self$`groupColors`
      }
      if (!is.null(self$`groupSymbols`)) {
        ExperimentInfoObject[["groupSymbols"]] <-
          self$`groupSymbols`
      }
      if (!is.null(self$`creationDate`)) {
        ExperimentInfoObject[["creationDate"]] <-
          self$`creationDate`
      }
      if (!is.null(self$`samples`)) {
        ExperimentInfoObject[["samples"]] <-
          lapply(self$`samples`, function(x) x$toSimpleType())
      }
      return(ExperimentInfoObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of ExperimentInfo
    #'
    #' @param input_json the JSON input
    #' @return the instance of ExperimentInfo
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`experimentId`)) {
        self$`experimentId` <- this_object$`experimentId`
      }
      if (!is.null(this_object$`name`)) {
        self$`name` <- this_object$`name`
      }
      if (!is.null(this_object$`groupColors`)) {
        self$`groupColors` <- this_object$`groupColors`
      }
      if (!is.null(this_object$`groupSymbols`)) {
        self$`groupSymbols` <- this_object$`groupSymbols`
      }
      if (!is.null(this_object$`creationDate`)) {
        self$`creationDate` <- this_object$`creationDate`
      }
      if (!is.null(this_object$`samples`)) {
        self$`samples` <- ApiClient$new()$deserializeObj(this_object$`samples`, "array[SampleInfo]", loadNamespace("metaRboscape"))
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return ExperimentInfo in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of ExperimentInfo
    #'
    #' @param input_json the JSON input
    #' @return the instance of ExperimentInfo
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`experimentId` <- this_object$`experimentId`
      self$`name` <- this_object$`name`
      self$`groupColors` <- this_object$`groupColors`
      self$`groupSymbols` <- this_object$`groupSymbols`
      self$`creationDate` <- this_object$`creationDate`
      self$`samples` <- ApiClient$new()$deserializeObj(this_object$`samples`, "array[SampleInfo]", loadNamespace("metaRboscape"))
      self
    },

    #' @description
    #' Validate JSON input with respect to ExperimentInfo and throw an exception if invalid
    #'
    #' @param input the JSON input
    validateJSON = function(input) {
      input_json <- jsonlite::fromJSON(input)
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of ExperimentInfo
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
# ExperimentInfo$unlock()
#
## Below is an example to define the print function
# ExperimentInfo$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# ExperimentInfo$lock()

