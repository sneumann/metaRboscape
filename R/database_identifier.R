#' Create a new DatabaseIdentifier
#'
#' @description
#' DatabaseIdentifier Class
#'
#' @docType class
#' @title DatabaseIdentifier
#' @description DatabaseIdentifier Class
#' @format An \code{R6Class} generator object
#' @field label  character [optional]
#' @field identifier  character [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
DatabaseIdentifier <- R6::R6Class(
  "DatabaseIdentifier",
  public = list(
    `label` = NULL,
    `identifier` = NULL,

    #' @description
    #' Initialize a new DatabaseIdentifier class.
    #'
    #' @param label label
    #' @param identifier identifier
    #' @param ... Other optional arguments.
    initialize = function(`label` = NULL, `identifier` = NULL, ...) {
      if (!is.null(`label`)) {
        if (!(is.character(`label`) && length(`label`) == 1)) {
          stop(paste("Error! Invalid data for `label`. Must be a string:", `label`))
        }
        self$`label` <- `label`
      }
      if (!is.null(`identifier`)) {
        if (!(is.character(`identifier`) && length(`identifier`) == 1)) {
          stop(paste("Error! Invalid data for `identifier`. Must be a string:", `identifier`))
        }
        self$`identifier` <- `identifier`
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
    #' @return DatabaseIdentifier as a base R list.
    #' @examples
    #' # convert array of DatabaseIdentifier (x) to a data frame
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
    #' Convert DatabaseIdentifier to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      DatabaseIdentifierObject <- list()
      if (!is.null(self$`label`)) {
        DatabaseIdentifierObject[["label"]] <-
          self$`label`
      }
      if (!is.null(self$`identifier`)) {
        DatabaseIdentifierObject[["identifier"]] <-
          self$`identifier`
      }
      return(DatabaseIdentifierObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of DatabaseIdentifier
    #'
    #' @param input_json the JSON input
    #' @return the instance of DatabaseIdentifier
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`label`)) {
        self$`label` <- this_object$`label`
      }
      if (!is.null(this_object$`identifier`)) {
        self$`identifier` <- this_object$`identifier`
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return DatabaseIdentifier in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of DatabaseIdentifier
    #'
    #' @param input_json the JSON input
    #' @return the instance of DatabaseIdentifier
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`label` <- this_object$`label`
      self$`identifier` <- this_object$`identifier`
      self
    },

    #' @description
    #' Validate JSON input with respect to DatabaseIdentifier and throw an exception if invalid
    #'
    #' @param input the JSON input
    validateJSON = function(input) {
      input_json <- jsonlite::fromJSON(input)
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of DatabaseIdentifier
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
# DatabaseIdentifier$unlock()
#
## Below is an example to define the print function
# DatabaseIdentifier$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# DatabaseIdentifier$lock()

