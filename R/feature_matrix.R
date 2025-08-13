#' Create a new FeatureMatrix
#'
#' @description
#' FeatureMatrix Class
#'
#' @docType class
#' @title FeatureMatrix
#' @description FeatureMatrix Class
#' @format An \code{R6Class} generator object
#' @field intensities  list(list(numeric)) [optional]
#' @field featureIds  list(character) [optional]
#' @field analysisIds  list(character) [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
FeatureMatrix <- R6::R6Class(
  "FeatureMatrix",
  public = list(
    `intensities` = NULL,
    `featureIds` = NULL,
    `analysisIds` = NULL,

    #' @description
    #' Initialize a new FeatureMatrix class.
    #'
    #' @param intensities intensities
    #' @param featureIds featureIds
    #' @param analysisIds analysisIds
    #' @param ... Other optional arguments.
    initialize = function(`intensities` = NULL, `featureIds` = NULL, `analysisIds` = NULL, ...) {
      if (!is.null(`intensities`)) {
        stopifnot(is.vector(`intensities`), length(`intensities`) != 0)
        sapply(`intensities`, function(x) stopifnot(R6::is.R6(x)))
        self$`intensities` <- `intensities`
      }
      if (!is.null(`featureIds`)) {
        stopifnot(is.vector(`featureIds`), length(`featureIds`) != 0)
        sapply(`featureIds`, function(x) stopifnot(is.character(x)))
        self$`featureIds` <- `featureIds`
      }
      if (!is.null(`analysisIds`)) {
        stopifnot(is.vector(`analysisIds`), length(`analysisIds`) != 0)
        sapply(`analysisIds`, function(x) stopifnot(is.character(x)))
        self$`analysisIds` <- `analysisIds`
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
    #' @return FeatureMatrix as a base R list.
    #' @examples
    #' # convert array of FeatureMatrix (x) to a data frame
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
    #' Convert FeatureMatrix to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      FeatureMatrixObject <- list()
      if (!is.null(self$`intensities`)) {
        FeatureMatrixObject[["intensities"]] <-
          lapply(self$`intensities`, function(x) x$toSimpleType())
      }
      if (!is.null(self$`featureIds`)) {
        FeatureMatrixObject[["featureIds"]] <-
          self$`featureIds`
      }
      if (!is.null(self$`analysisIds`)) {
        FeatureMatrixObject[["analysisIds"]] <-
          self$`analysisIds`
      }
      return(FeatureMatrixObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of FeatureMatrix
    #'
    #' @param input_json the JSON input
    #' @return the instance of FeatureMatrix
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`intensities`)) {
        self$`intensities` <- ApiClient$new()$deserializeObj(this_object$`intensities`, "array[array[numeric]]", loadNamespace("metaRboscape"))
      }
      if (!is.null(this_object$`featureIds`)) {
        self$`featureIds` <- ApiClient$new()$deserializeObj(this_object$`featureIds`, "array[character]", loadNamespace("metaRboscape"))
      }
      if (!is.null(this_object$`analysisIds`)) {
        self$`analysisIds` <- ApiClient$new()$deserializeObj(this_object$`analysisIds`, "array[character]", loadNamespace("metaRboscape"))
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return FeatureMatrix in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of FeatureMatrix
    #'
    #' @param input_json the JSON input
    #' @return the instance of FeatureMatrix
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`intensities` <- ApiClient$new()$deserializeObj(this_object$`intensities`, "array[array[numeric]]", loadNamespace("metaRboscape"))
      self$`featureIds` <- ApiClient$new()$deserializeObj(this_object$`featureIds`, "array[character]", loadNamespace("metaRboscape"))
      self$`analysisIds` <- ApiClient$new()$deserializeObj(this_object$`analysisIds`, "array[character]", loadNamespace("metaRboscape"))
      self
    },

    #' @description
    #' Validate JSON input with respect to FeatureMatrix and throw an exception if invalid
    #'
    #' @param input the JSON input
    validateJSON = function(input) {
      input_json <- jsonlite::fromJSON(input)
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of FeatureMatrix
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
# FeatureMatrix$unlock()
#
## Below is an example to define the print function
# FeatureMatrix$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# FeatureMatrix$lock()

