#' Create a new Mobilogram
#'
#' @description
#' Mobilogram Class
#'
#' @docType class
#' @title Mobilogram
#' @description Mobilogram Class
#' @format An \code{R6Class} generator object
#' @field inverseIonMobilities  list(numeric) [optional]
#' @field intensities  list(numeric) [optional]
#' @field analysisId  character [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
Mobilogram <- R6::R6Class(
  "Mobilogram",
  public = list(
    `inverseIonMobilities` = NULL,
    `intensities` = NULL,
    `analysisId` = NULL,

    #' @description
    #' Initialize a new Mobilogram class.
    #'
    #' @param inverseIonMobilities inverseIonMobilities
    #' @param intensities intensities
    #' @param analysisId analysisId
    #' @param ... Other optional arguments.
    initialize = function(`inverseIonMobilities` = NULL, `intensities` = NULL, `analysisId` = NULL, ...) {
      if (!is.null(`inverseIonMobilities`)) {
        stopifnot(is.vector(`inverseIonMobilities`), length(`inverseIonMobilities`) != 0)
        sapply(`inverseIonMobilities`, function(x) stopifnot(is.character(x)))
        self$`inverseIonMobilities` <- `inverseIonMobilities`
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
    #' @return Mobilogram as a base R list.
    #' @examples
    #' # convert array of Mobilogram (x) to a data frame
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
    #' Convert Mobilogram to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      MobilogramObject <- list()
      if (!is.null(self$`inverseIonMobilities`)) {
        MobilogramObject[["inverseIonMobilities"]] <-
          self$`inverseIonMobilities`
      }
      if (!is.null(self$`intensities`)) {
        MobilogramObject[["intensities"]] <-
          self$`intensities`
      }
      if (!is.null(self$`analysisId`)) {
        MobilogramObject[["analysisId"]] <-
          self$`analysisId`
      }
      return(MobilogramObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of Mobilogram
    #'
    #' @param input_json the JSON input
    #' @return the instance of Mobilogram
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`inverseIonMobilities`)) {
        self$`inverseIonMobilities` <- ApiClient$new()$deserializeObj(this_object$`inverseIonMobilities`, "array[numeric]", loadNamespace("metaRboscape"))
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
    #' @return Mobilogram in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of Mobilogram
    #'
    #' @param input_json the JSON input
    #' @return the instance of Mobilogram
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`inverseIonMobilities` <- ApiClient$new()$deserializeObj(this_object$`inverseIonMobilities`, "array[numeric]", loadNamespace("metaRboscape"))
      self$`intensities` <- ApiClient$new()$deserializeObj(this_object$`intensities`, "array[numeric]", loadNamespace("metaRboscape"))
      self$`analysisId` <- this_object$`analysisId`
      self
    },

    #' @description
    #' Validate JSON input with respect to Mobilogram and throw an exception if invalid
    #'
    #' @param input the JSON input
    validateJSON = function(input) {
      input_json <- jsonlite::fromJSON(input)
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of Mobilogram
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
# Mobilogram$unlock()
#
## Below is an example to define the print function
# Mobilogram$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# Mobilogram$lock()

