#' Create a new AnnotationToolConfiguration
#'
#' @description
#' AnnotationToolConfiguration Class
#'
#' @docType class
#' @title AnnotationToolConfiguration
#' @description AnnotationToolConfiguration Class
#' @format An \code{R6Class} generator object
#' @field id  character [optional]
#' @field name  character [optional]
#' @field scoringConfiguration  \link{ScoringConfiguration} [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
AnnotationToolConfiguration <- R6::R6Class(
  "AnnotationToolConfiguration",
  public = list(
    `id` = NULL,
    `name` = NULL,
    `scoringConfiguration` = NULL,

    #' @description
    #' Initialize a new AnnotationToolConfiguration class.
    #'
    #' @param id id
    #' @param name name
    #' @param scoringConfiguration scoringConfiguration
    #' @param ... Other optional arguments.
    initialize = function(`id` = NULL, `name` = NULL, `scoringConfiguration` = NULL, ...) {
      if (!is.null(`id`)) {
        if (!(is.character(`id`) && length(`id`) == 1)) {
          stop(paste("Error! Invalid data for `id`. Must be a string:", `id`))
        }
        self$`id` <- `id`
      }
      if (!is.null(`name`)) {
        if (!(is.character(`name`) && length(`name`) == 1)) {
          stop(paste("Error! Invalid data for `name`. Must be a string:", `name`))
        }
        self$`name` <- `name`
      }
      if (!is.null(`scoringConfiguration`)) {
        stopifnot(R6::is.R6(`scoringConfiguration`))
        self$`scoringConfiguration` <- `scoringConfiguration`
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
    #' @return AnnotationToolConfiguration as a base R list.
    #' @examples
    #' # convert array of AnnotationToolConfiguration (x) to a data frame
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
    #' Convert AnnotationToolConfiguration to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      AnnotationToolConfigurationObject <- list()
      if (!is.null(self$`id`)) {
        AnnotationToolConfigurationObject[["id"]] <-
          self$`id`
      }
      if (!is.null(self$`name`)) {
        AnnotationToolConfigurationObject[["name"]] <-
          self$`name`
      }
      if (!is.null(self$`scoringConfiguration`)) {
        AnnotationToolConfigurationObject[["scoringConfiguration"]] <-
          self$`scoringConfiguration`$toSimpleType()
      }
      return(AnnotationToolConfigurationObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of AnnotationToolConfiguration
    #'
    #' @param input_json the JSON input
    #' @return the instance of AnnotationToolConfiguration
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`id`)) {
        self$`id` <- this_object$`id`
      }
      if (!is.null(this_object$`name`)) {
        self$`name` <- this_object$`name`
      }
      if (!is.null(this_object$`scoringConfiguration`)) {
        `scoringconfiguration_object` <- ScoringConfiguration$new()
        `scoringconfiguration_object`$fromJSON(jsonlite::toJSON(this_object$`scoringConfiguration`, auto_unbox = TRUE, digits = NA))
        self$`scoringConfiguration` <- `scoringconfiguration_object`
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return AnnotationToolConfiguration in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of AnnotationToolConfiguration
    #'
    #' @param input_json the JSON input
    #' @return the instance of AnnotationToolConfiguration
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`id` <- this_object$`id`
      self$`name` <- this_object$`name`
      self$`scoringConfiguration` <- ScoringConfiguration$new()$fromJSON(jsonlite::toJSON(this_object$`scoringConfiguration`, auto_unbox = TRUE, digits = NA))
      self
    },

    #' @description
    #' Validate JSON input with respect to AnnotationToolConfiguration and throw an exception if invalid
    #'
    #' @param input the JSON input
    validateJSON = function(input) {
      input_json <- jsonlite::fromJSON(input)
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of AnnotationToolConfiguration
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
# AnnotationToolConfiguration$unlock()
#
## Below is an example to define the print function
# AnnotationToolConfiguration$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# AnnotationToolConfiguration$lock()

