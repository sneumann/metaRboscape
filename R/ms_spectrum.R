#' Create a new MsSpectrum
#'
#' @description
#' MsSpectrum Class
#'
#' @docType class
#' @title MsSpectrum
#' @description MsSpectrum Class
#' @format An \code{R6Class} generator object
#' @field signals  list(\link{Signal}) [optional]
#' @field analysisId  character [optional]
#' @field meanMeasuredMz  numeric [optional]
#' @field rtInSeconds  numeric [optional]
#' @field ccs  numeric [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
MsSpectrum <- R6::R6Class(
  "MsSpectrum",
  public = list(
    `signals` = NULL,
    `analysisId` = NULL,
    `meanMeasuredMz` = NULL,
    `rtInSeconds` = NULL,
    `ccs` = NULL,

    #' @description
    #' Initialize a new MsSpectrum class.
    #'
    #' @param signals signals
    #' @param analysisId analysisId
    #' @param meanMeasuredMz meanMeasuredMz
    #' @param rtInSeconds rtInSeconds
    #' @param ccs ccs
    #' @param ... Other optional arguments.
    initialize = function(`signals` = NULL, `analysisId` = NULL, `meanMeasuredMz` = NULL, `rtInSeconds` = NULL, `ccs` = NULL, ...) {
      if (!is.null(`signals`)) {
        stopifnot(is.vector(`signals`), length(`signals`) != 0)
        sapply(`signals`, function(x) stopifnot(R6::is.R6(x)))
        if (!identical(`signals`, unique(`signals`))) {
          stop("Error! Items in `signals` are not unique.")
        }
        self$`signals` <- `signals`
      }
      if (!is.null(`analysisId`)) {
        if (!(is.character(`analysisId`) && length(`analysisId`) == 1)) {
          stop(paste("Error! Invalid data for `analysisId`. Must be a string:", `analysisId`))
        }
        self$`analysisId` <- `analysisId`
      }
      if (!is.null(`meanMeasuredMz`)) {
        if (!(is.numeric(`meanMeasuredMz`) && length(`meanMeasuredMz`) == 1)) {
          stop(paste("Error! Invalid data for `meanMeasuredMz`. Must be a number:", `meanMeasuredMz`))
        }
        self$`meanMeasuredMz` <- `meanMeasuredMz`
      }
      if (!is.null(`rtInSeconds`)) {
        if (!(is.numeric(`rtInSeconds`) && length(`rtInSeconds`) == 1)) {
          stop(paste("Error! Invalid data for `rtInSeconds`. Must be a number:", `rtInSeconds`))
        }
        self$`rtInSeconds` <- `rtInSeconds`
      }
      if (!is.null(`ccs`)) {
        if (!(is.numeric(`ccs`) && length(`ccs`) == 1)) {
          stop(paste("Error! Invalid data for `ccs`. Must be a number:", `ccs`))
        }
        self$`ccs` <- `ccs`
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
    #' @return MsSpectrum as a base R list.
    #' @examples
    #' # convert array of MsSpectrum (x) to a data frame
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
    #' Convert MsSpectrum to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      MsSpectrumObject <- list()
      if (!is.null(self$`signals`)) {
        MsSpectrumObject[["signals"]] <-
          lapply(self$`signals`, function(x) x$toSimpleType())
      }
      if (!is.null(self$`analysisId`)) {
        MsSpectrumObject[["analysisId"]] <-
          self$`analysisId`
      }
      if (!is.null(self$`meanMeasuredMz`)) {
        MsSpectrumObject[["meanMeasuredMz"]] <-
          self$`meanMeasuredMz`
      }
      if (!is.null(self$`rtInSeconds`)) {
        MsSpectrumObject[["rtInSeconds"]] <-
          self$`rtInSeconds`
      }
      if (!is.null(self$`ccs`)) {
        MsSpectrumObject[["ccs"]] <-
          self$`ccs`
      }
      return(MsSpectrumObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of MsSpectrum
    #'
    #' @param input_json the JSON input
    #' @return the instance of MsSpectrum
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`signals`)) {
        self$`signals` <- ApiClient$new()$deserializeObj(this_object$`signals`, "set[Signal]", loadNamespace("metaRboscape"))
        if (!identical(self$`signals`, unique(self$`signals`))) {
          stop("Error! Items in `signals` are not unique.")
        }
      }
      if (!is.null(this_object$`analysisId`)) {
        self$`analysisId` <- this_object$`analysisId`
      }
      if (!is.null(this_object$`meanMeasuredMz`)) {
        self$`meanMeasuredMz` <- this_object$`meanMeasuredMz`
      }
      if (!is.null(this_object$`rtInSeconds`)) {
        self$`rtInSeconds` <- this_object$`rtInSeconds`
      }
      if (!is.null(this_object$`ccs`)) {
        self$`ccs` <- this_object$`ccs`
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return MsSpectrum in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of MsSpectrum
    #'
    #' @param input_json the JSON input
    #' @return the instance of MsSpectrum
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`signals` <- ApiClient$new()$deserializeObj(this_object$`signals`, "set[Signal]", loadNamespace("metaRboscape"))
      if (!identical(self$`signals`, unique(self$`signals`))) {
        stop("Error! Items in `signals` are not unique.")
      }
      self$`analysisId` <- this_object$`analysisId`
      self$`meanMeasuredMz` <- this_object$`meanMeasuredMz`
      self$`rtInSeconds` <- this_object$`rtInSeconds`
      self$`ccs` <- this_object$`ccs`
      self
    },

    #' @description
    #' Validate JSON input with respect to MsSpectrum and throw an exception if invalid
    #'
    #' @param input the JSON input
    validateJSON = function(input) {
      input_json <- jsonlite::fromJSON(input)
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of MsSpectrum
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
# MsSpectrum$unlock()
#
## Below is an example to define the print function
# MsSpectrum$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# MsSpectrum$lock()

