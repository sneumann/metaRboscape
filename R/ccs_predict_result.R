#' Create a new CCSPredictResult
#'
#' @description
#' CCSPredictResult Class
#'
#' @docType class
#' @title CCSPredictResult
#' @description CCSPredictResult Class
#' @format An \code{R6Class} generator object
#' @field structure  \link{Structure} [optional]
#' @field ionNotation  character [optional]
#' @field predictedCcs  numeric [optional]
#' @field resultMessage  character [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
CCSPredictResult <- R6::R6Class(
  "CCSPredictResult",
  public = list(
    `structure` = NULL,
    `ionNotation` = NULL,
    `predictedCcs` = NULL,
    `resultMessage` = NULL,

    #' @description
    #' Initialize a new CCSPredictResult class.
    #'
    #' @param structure structure
    #' @param ionNotation ionNotation
    #' @param predictedCcs predictedCcs
    #' @param resultMessage resultMessage
    #' @param ... Other optional arguments.
    initialize = function(`structure` = NULL, `ionNotation` = NULL, `predictedCcs` = NULL, `resultMessage` = NULL, ...) {
      if (!is.null(`structure`)) {
        stopifnot(R6::is.R6(`structure`))
        self$`structure` <- `structure`
      }
      if (!is.null(`ionNotation`)) {
        if (!(is.character(`ionNotation`) && length(`ionNotation`) == 1)) {
          stop(paste("Error! Invalid data for `ionNotation`. Must be a string:", `ionNotation`))
        }
        self$`ionNotation` <- `ionNotation`
      }
      if (!is.null(`predictedCcs`)) {
        if (!(is.numeric(`predictedCcs`) && length(`predictedCcs`) == 1)) {
          stop(paste("Error! Invalid data for `predictedCcs`. Must be a number:", `predictedCcs`))
        }
        self$`predictedCcs` <- `predictedCcs`
      }
      if (!is.null(`resultMessage`)) {
        if (!(is.character(`resultMessage`) && length(`resultMessage`) == 1)) {
          stop(paste("Error! Invalid data for `resultMessage`. Must be a string:", `resultMessage`))
        }
        self$`resultMessage` <- `resultMessage`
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
    #' @return CCSPredictResult as a base R list.
    #' @examples
    #' # convert array of CCSPredictResult (x) to a data frame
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
    #' Convert CCSPredictResult to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      CCSPredictResultObject <- list()
      if (!is.null(self$`structure`)) {
        CCSPredictResultObject[["structure"]] <-
          self$`structure`$toSimpleType()
      }
      if (!is.null(self$`ionNotation`)) {
        CCSPredictResultObject[["ionNotation"]] <-
          self$`ionNotation`
      }
      if (!is.null(self$`predictedCcs`)) {
        CCSPredictResultObject[["predictedCcs"]] <-
          self$`predictedCcs`
      }
      if (!is.null(self$`resultMessage`)) {
        CCSPredictResultObject[["resultMessage"]] <-
          self$`resultMessage`
      }
      return(CCSPredictResultObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of CCSPredictResult
    #'
    #' @param input_json the JSON input
    #' @return the instance of CCSPredictResult
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`structure`)) {
        `structure_object` <- Structure$new()
        `structure_object`$fromJSON(jsonlite::toJSON(this_object$`structure`, auto_unbox = TRUE, digits = NA))
        self$`structure` <- `structure_object`
      }
      if (!is.null(this_object$`ionNotation`)) {
        self$`ionNotation` <- this_object$`ionNotation`
      }
      if (!is.null(this_object$`predictedCcs`)) {
        self$`predictedCcs` <- this_object$`predictedCcs`
      }
      if (!is.null(this_object$`resultMessage`)) {
        self$`resultMessage` <- this_object$`resultMessage`
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return CCSPredictResult in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of CCSPredictResult
    #'
    #' @param input_json the JSON input
    #' @return the instance of CCSPredictResult
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`structure` <- Structure$new()$fromJSON(jsonlite::toJSON(this_object$`structure`, auto_unbox = TRUE, digits = NA))
      self$`ionNotation` <- this_object$`ionNotation`
      self$`predictedCcs` <- this_object$`predictedCcs`
      self$`resultMessage` <- this_object$`resultMessage`
      self
    },

    #' @description
    #' Validate JSON input with respect to CCSPredictResult and throw an exception if invalid
    #'
    #' @param input the JSON input
    validateJSON = function(input) {
      input_json <- jsonlite::fromJSON(input)
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of CCSPredictResult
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
# CCSPredictResult$unlock()
#
## Below is an example to define the print function
# CCSPredictResult$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# CCSPredictResult$lock()

