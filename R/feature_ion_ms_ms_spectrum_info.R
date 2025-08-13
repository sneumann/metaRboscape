#' Create a new FeatureIonMsMsSpectrumInfo
#'
#' @description
#' FeatureIonMsMsSpectrumInfo Class
#'
#' @docType class
#' @title FeatureIonMsMsSpectrumInfo
#' @description FeatureIonMsMsSpectrumInfo Class
#' @format An \code{R6Class} generator object
#' @field featureId  character [optional]
#' @field featureIon  \link{FeatureIon} [optional]
#' @field spectra  list(\link{MsMsSpectrum}) [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
FeatureIonMsMsSpectrumInfo <- R6::R6Class(
  "FeatureIonMsMsSpectrumInfo",
  public = list(
    `featureId` = NULL,
    `featureIon` = NULL,
    `spectra` = NULL,

    #' @description
    #' Initialize a new FeatureIonMsMsSpectrumInfo class.
    #'
    #' @param featureId featureId
    #' @param featureIon featureIon
    #' @param spectra spectra
    #' @param ... Other optional arguments.
    initialize = function(`featureId` = NULL, `featureIon` = NULL, `spectra` = NULL, ...) {
      if (!is.null(`featureId`)) {
        if (!(is.character(`featureId`) && length(`featureId`) == 1)) {
          stop(paste("Error! Invalid data for `featureId`. Must be a string:", `featureId`))
        }
        self$`featureId` <- `featureId`
      }
      if (!is.null(`featureIon`)) {
        stopifnot(R6::is.R6(`featureIon`))
        self$`featureIon` <- `featureIon`
      }
      if (!is.null(`spectra`)) {
        stopifnot(is.vector(`spectra`), length(`spectra`) != 0)
        sapply(`spectra`, function(x) stopifnot(R6::is.R6(x)))
        self$`spectra` <- `spectra`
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
    #' @return FeatureIonMsMsSpectrumInfo as a base R list.
    #' @examples
    #' # convert array of FeatureIonMsMsSpectrumInfo (x) to a data frame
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
    #' Convert FeatureIonMsMsSpectrumInfo to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      FeatureIonMsMsSpectrumInfoObject <- list()
      if (!is.null(self$`featureId`)) {
        FeatureIonMsMsSpectrumInfoObject[["featureId"]] <-
          self$`featureId`
      }
      if (!is.null(self$`featureIon`)) {
        FeatureIonMsMsSpectrumInfoObject[["featureIon"]] <-
          self$`featureIon`$toSimpleType()
      }
      if (!is.null(self$`spectra`)) {
        FeatureIonMsMsSpectrumInfoObject[["spectra"]] <-
          lapply(self$`spectra`, function(x) x$toSimpleType())
      }
      return(FeatureIonMsMsSpectrumInfoObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of FeatureIonMsMsSpectrumInfo
    #'
    #' @param input_json the JSON input
    #' @return the instance of FeatureIonMsMsSpectrumInfo
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`featureId`)) {
        self$`featureId` <- this_object$`featureId`
      }
      if (!is.null(this_object$`featureIon`)) {
        `featureion_object` <- FeatureIon$new()
        `featureion_object`$fromJSON(jsonlite::toJSON(this_object$`featureIon`, auto_unbox = TRUE, digits = NA))
        self$`featureIon` <- `featureion_object`
      }
      if (!is.null(this_object$`spectra`)) {
        self$`spectra` <- ApiClient$new()$deserializeObj(this_object$`spectra`, "array[MsMsSpectrum]", loadNamespace("metaRboscape"))
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return FeatureIonMsMsSpectrumInfo in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of FeatureIonMsMsSpectrumInfo
    #'
    #' @param input_json the JSON input
    #' @return the instance of FeatureIonMsMsSpectrumInfo
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`featureId` <- this_object$`featureId`
      self$`featureIon` <- FeatureIon$new()$fromJSON(jsonlite::toJSON(this_object$`featureIon`, auto_unbox = TRUE, digits = NA))
      self$`spectra` <- ApiClient$new()$deserializeObj(this_object$`spectra`, "array[MsMsSpectrum]", loadNamespace("metaRboscape"))
      self
    },

    #' @description
    #' Validate JSON input with respect to FeatureIonMsMsSpectrumInfo and throw an exception if invalid
    #'
    #' @param input the JSON input
    validateJSON = function(input) {
      input_json <- jsonlite::fromJSON(input)
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of FeatureIonMsMsSpectrumInfo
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
# FeatureIonMsMsSpectrumInfo$unlock()
#
## Below is an example to define the print function
# FeatureIonMsMsSpectrumInfo$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# FeatureIonMsMsSpectrumInfo$lock()

