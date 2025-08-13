#' Create a new Chromatogram
#'
#' @description
#' Chromatogram Class
#'
#' @docType class
#' @title Chromatogram
#' @description Chromatogram Class
#' @format An \code{R6Class} generator object
#' @field rtsInSeconds  list(numeric) [optional]
#' @field intensities  list(numeric) [optional]
#' @field analysisId  character [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
Chromatogram <- R6::R6Class(
  "Chromatogram",
  public = list(
    `rtsInSeconds` = NULL,
    `intensities` = NULL,
    `analysisId` = NULL,

    #' @description
    #' Initialize a new Chromatogram class.
    #'
    #' @param rtsInSeconds rtsInSeconds
    #' @param intensities intensities
    #' @param analysisId analysisId
    #' @param ... Other optional arguments.
    initialize = function(`rtsInSeconds` = NULL, `intensities` = NULL, `analysisId` = NULL, ...) {
      if (!is.null(`rtsInSeconds`)) {
        stopifnot(is.vector(`rtsInSeconds`), length(`rtsInSeconds`) != 0)
        sapply(`rtsInSeconds`, function(x) stopifnot(is.character(x)))
        self$`rtsInSeconds` <- `rtsInSeconds`
      }
      if (!is.null(`intensities`)) {
        stopifnot(is.vector(`intensities`), length(`intensities`) != 0)
        sapply(`intensities`, function(x) stopifnot(is.character(x)))
        self$`intensities` <- `intensities`
      }
      if (!is.null(`analysisId`)) {
        if (!(is.character(`analysisId`) && length(`analysisId`) == 1)) {
          stop(paste("Error! Invalid data for `analysisId`. Must be a string:", `analysisId`))
        }
        self$`analysisId` <- `analysisId`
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
    #' @return Chromatogram as a base R list.
    #' @examples
    #' # convert array of Chromatogram (x) to a data frame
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
    #' Convert Chromatogram to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      ChromatogramObject <- list()
      if (!is.null(self$`rtsInSeconds`)) {
        ChromatogramObject[["rtsInSeconds"]] <-
          self$`rtsInSeconds`
      }
      if (!is.null(self$`intensities`)) {
        ChromatogramObject[["intensities"]] <-
          self$`intensities`
      }
      if (!is.null(self$`analysisId`)) {
        ChromatogramObject[["analysisId"]] <-
          self$`analysisId`
      }
      return(ChromatogramObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of Chromatogram
    #'
    #' @param input_json the JSON input
    #' @return the instance of Chromatogram
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`rtsInSeconds`)) {
        self$`rtsInSeconds` <- ApiClient$new()$deserializeObj(this_object$`rtsInSeconds`, "array[numeric]", loadNamespace("metaRboscape"))
      }
      if (!is.null(this_object$`intensities`)) {
        self$`intensities` <- ApiClient$new()$deserializeObj(this_object$`intensities`, "array[numeric]", loadNamespace("metaRboscape"))
      }
      if (!is.null(this_object$`analysisId`)) {
        self$`analysisId` <- this_object$`analysisId`
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return Chromatogram in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of Chromatogram
    #'
    #' @param input_json the JSON input
    #' @return the instance of Chromatogram
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`rtsInSeconds` <- ApiClient$new()$deserializeObj(this_object$`rtsInSeconds`, "array[numeric]", loadNamespace("metaRboscape"))
      self$`intensities` <- ApiClient$new()$deserializeObj(this_object$`intensities`, "array[numeric]", loadNamespace("metaRboscape"))
      self$`analysisId` <- this_object$`analysisId`
      self
    },

    #' @description
    #' Validate JSON input with respect to Chromatogram and throw an exception if invalid
    #'
    #' @param input the JSON input
    validateJSON = function(input) {
      input_json <- jsonlite::fromJSON(input)
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of Chromatogram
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
# Chromatogram$unlock()
#
## Below is an example to define the print function
# Chromatogram$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# Chromatogram$lock()

