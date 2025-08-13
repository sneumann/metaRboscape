#' Create a new MsMsSpectrum
#'
#' @description
#' MsMsSpectrum Class
#'
#' @docType class
#' @title MsMsSpectrum
#' @description MsMsSpectrum Class
#' @format An \code{R6Class} generator object
#' @field signals  list(\link{Signal}) [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
MsMsSpectrum <- R6::R6Class(
  "MsMsSpectrum",
  public = list(
    `signals` = NULL,

    #' @description
    #' Initialize a new MsMsSpectrum class.
    #'
    #' @param signals signals
    #' @param ... Other optional arguments.
    initialize = function(`signals` = NULL, ...) {
      if (!is.null(`signals`)) {
        stopifnot(is.vector(`signals`), length(`signals`) != 0)
        sapply(`signals`, function(x) stopifnot(R6::is.R6(x)))
        if (!identical(`signals`, unique(`signals`))) {
          stop("Error! Items in `signals` are not unique.")
        }
        self$`signals` <- `signals`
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
    #' @return MsMsSpectrum as a base R list.
    #' @examples
    #' # convert array of MsMsSpectrum (x) to a data frame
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
    #' Convert MsMsSpectrum to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      MsMsSpectrumObject <- list()
      if (!is.null(self$`signals`)) {
        MsMsSpectrumObject[["signals"]] <-
          lapply(self$`signals`, function(x) x$toSimpleType())
      }
      return(MsMsSpectrumObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of MsMsSpectrum
    #'
    #' @param input_json the JSON input
    #' @return the instance of MsMsSpectrum
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`signals`)) {
        self$`signals` <- ApiClient$new()$deserializeObj(this_object$`signals`, "set[Signal]", loadNamespace("metaRboscape"))
        if (!identical(self$`signals`, unique(self$`signals`))) {
          stop("Error! Items in `signals` are not unique.")
        }
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return MsMsSpectrum in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of MsMsSpectrum
    #'
    #' @param input_json the JSON input
    #' @return the instance of MsMsSpectrum
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`signals` <- ApiClient$new()$deserializeObj(this_object$`signals`, "set[Signal]", loadNamespace("metaRboscape"))
      if (!identical(self$`signals`, unique(self$`signals`))) {
        stop("Error! Items in `signals` are not unique.")
      }
      self
    },

    #' @description
    #' Validate JSON input with respect to MsMsSpectrum and throw an exception if invalid
    #'
    #' @param input the JSON input
    validateJSON = function(input) {
      input_json <- jsonlite::fromJSON(input)
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of MsMsSpectrum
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
# MsMsSpectrum$unlock()
#
## Below is an example to define the print function
# MsMsSpectrum$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# MsMsSpectrum$lock()

