#' Create a new MainIonDetails
#'
#' @description
#' MainIonDetails Class
#'
#' @docType class
#' @title MainIonDetails
#' @description MainIonDetails Class
#' @format An \code{R6Class} generator object
#' @field featureId  character [optional]
#' @field mainIonNotation  character [optional]
#' @field mz  numeric [optional]
#' @field mayReassignPrimaryIon  character [optional]
#' @field retentionTimeInSeconds  numeric [optional]
#' @field ccs  numeric [optional]
#' @field msSpectrum  \link{MsSpectrum} [optional]
#' @field msMsSpectrum  \link{MsMsSpectrum} [optional]
#' @field msMsSpectrumDeiso  \link{MsMsSpectrum} [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
MainIonDetails <- R6::R6Class(
  "MainIonDetails",
  public = list(
    `featureId` = NULL,
    `mainIonNotation` = NULL,
    `mz` = NULL,
    `mayReassignPrimaryIon` = NULL,
    `retentionTimeInSeconds` = NULL,
    `ccs` = NULL,
    `msSpectrum` = NULL,
    `msMsSpectrum` = NULL,
    `msMsSpectrumDeiso` = NULL,

    #' @description
    #' Initialize a new MainIonDetails class.
    #'
    #' @param featureId featureId
    #' @param mainIonNotation mainIonNotation
    #' @param mz mz
    #' @param mayReassignPrimaryIon mayReassignPrimaryIon
    #' @param retentionTimeInSeconds retentionTimeInSeconds
    #' @param ccs ccs
    #' @param msSpectrum msSpectrum
    #' @param msMsSpectrum msMsSpectrum
    #' @param msMsSpectrumDeiso msMsSpectrumDeiso
    #' @param ... Other optional arguments.
    initialize = function(`featureId` = NULL, `mainIonNotation` = NULL, `mz` = NULL, `mayReassignPrimaryIon` = NULL, `retentionTimeInSeconds` = NULL, `ccs` = NULL, `msSpectrum` = NULL, `msMsSpectrum` = NULL, `msMsSpectrumDeiso` = NULL, ...) {
      if (!is.null(`featureId`)) {
        if (!(is.character(`featureId`) && length(`featureId`) == 1)) {
          stop(paste("Error! Invalid data for `featureId`. Must be a string:", `featureId`))
        }
        self$`featureId` <- `featureId`
      }
      if (!is.null(`mainIonNotation`)) {
        if (!(is.character(`mainIonNotation`) && length(`mainIonNotation`) == 1)) {
          stop(paste("Error! Invalid data for `mainIonNotation`. Must be a string:", `mainIonNotation`))
        }
        self$`mainIonNotation` <- `mainIonNotation`
      }
      if (!is.null(`mz`)) {
        if (!(is.numeric(`mz`) && length(`mz`) == 1)) {
          stop(paste("Error! Invalid data for `mz`. Must be a number:", `mz`))
        }
        self$`mz` <- `mz`
      }
      if (!is.null(`mayReassignPrimaryIon`)) {
        if (!(is.logical(`mayReassignPrimaryIon`) && length(`mayReassignPrimaryIon`) == 1)) {
          stop(paste("Error! Invalid data for `mayReassignPrimaryIon`. Must be a boolean:", `mayReassignPrimaryIon`))
        }
        self$`mayReassignPrimaryIon` <- `mayReassignPrimaryIon`
      }
      if (!is.null(`retentionTimeInSeconds`)) {
        if (!(is.numeric(`retentionTimeInSeconds`) && length(`retentionTimeInSeconds`) == 1)) {
          stop(paste("Error! Invalid data for `retentionTimeInSeconds`. Must be a number:", `retentionTimeInSeconds`))
        }
        self$`retentionTimeInSeconds` <- `retentionTimeInSeconds`
      }
      if (!is.null(`ccs`)) {
        if (!(is.numeric(`ccs`) && length(`ccs`) == 1)) {
          stop(paste("Error! Invalid data for `ccs`. Must be a number:", `ccs`))
        }
        self$`ccs` <- `ccs`
      }
      if (!is.null(`msSpectrum`)) {
        stopifnot(R6::is.R6(`msSpectrum`))
        self$`msSpectrum` <- `msSpectrum`
      }
      if (!is.null(`msMsSpectrum`)) {
        stopifnot(R6::is.R6(`msMsSpectrum`))
        self$`msMsSpectrum` <- `msMsSpectrum`
      }
      if (!is.null(`msMsSpectrumDeiso`)) {
        stopifnot(R6::is.R6(`msMsSpectrumDeiso`))
        self$`msMsSpectrumDeiso` <- `msMsSpectrumDeiso`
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
    #' @return MainIonDetails as a base R list.
    #' @examples
    #' # convert array of MainIonDetails (x) to a data frame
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
    #' Convert MainIonDetails to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      MainIonDetailsObject <- list()
      if (!is.null(self$`featureId`)) {
        MainIonDetailsObject[["featureId"]] <-
          self$`featureId`
      }
      if (!is.null(self$`mainIonNotation`)) {
        MainIonDetailsObject[["mainIonNotation"]] <-
          self$`mainIonNotation`
      }
      if (!is.null(self$`mz`)) {
        MainIonDetailsObject[["mz"]] <-
          self$`mz`
      }
      if (!is.null(self$`mayReassignPrimaryIon`)) {
        MainIonDetailsObject[["mayReassignPrimaryIon"]] <-
          self$`mayReassignPrimaryIon`
      }
      if (!is.null(self$`retentionTimeInSeconds`)) {
        MainIonDetailsObject[["retentionTimeInSeconds"]] <-
          self$`retentionTimeInSeconds`
      }
      if (!is.null(self$`ccs`)) {
        MainIonDetailsObject[["ccs"]] <-
          self$`ccs`
      }
      if (!is.null(self$`msSpectrum`)) {
        MainIonDetailsObject[["msSpectrum"]] <-
          self$`msSpectrum`$toSimpleType()
      }
      if (!is.null(self$`msMsSpectrum`)) {
        MainIonDetailsObject[["msMsSpectrum"]] <-
          self$`msMsSpectrum`$toSimpleType()
      }
      if (!is.null(self$`msMsSpectrumDeiso`)) {
        MainIonDetailsObject[["msMsSpectrumDeiso"]] <-
          self$`msMsSpectrumDeiso`$toSimpleType()
      }
      return(MainIonDetailsObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of MainIonDetails
    #'
    #' @param input_json the JSON input
    #' @return the instance of MainIonDetails
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`featureId`)) {
        self$`featureId` <- this_object$`featureId`
      }
      if (!is.null(this_object$`mainIonNotation`)) {
        self$`mainIonNotation` <- this_object$`mainIonNotation`
      }
      if (!is.null(this_object$`mz`)) {
        self$`mz` <- this_object$`mz`
      }
      if (!is.null(this_object$`mayReassignPrimaryIon`)) {
        self$`mayReassignPrimaryIon` <- this_object$`mayReassignPrimaryIon`
      }
      if (!is.null(this_object$`retentionTimeInSeconds`)) {
        self$`retentionTimeInSeconds` <- this_object$`retentionTimeInSeconds`
      }
      if (!is.null(this_object$`ccs`)) {
        self$`ccs` <- this_object$`ccs`
      }
      if (!is.null(this_object$`msSpectrum`)) {
        `msspectrum_object` <- MsSpectrum$new()
        `msspectrum_object`$fromJSON(jsonlite::toJSON(this_object$`msSpectrum`, auto_unbox = TRUE, digits = NA))
        self$`msSpectrum` <- `msspectrum_object`
      }
      if (!is.null(this_object$`msMsSpectrum`)) {
        `msmsspectrum_object` <- MsMsSpectrum$new()
        `msmsspectrum_object`$fromJSON(jsonlite::toJSON(this_object$`msMsSpectrum`, auto_unbox = TRUE, digits = NA))
        self$`msMsSpectrum` <- `msmsspectrum_object`
      }
      if (!is.null(this_object$`msMsSpectrumDeiso`)) {
        `msmsspectrumdeiso_object` <- MsMsSpectrum$new()
        `msmsspectrumdeiso_object`$fromJSON(jsonlite::toJSON(this_object$`msMsSpectrumDeiso`, auto_unbox = TRUE, digits = NA))
        self$`msMsSpectrumDeiso` <- `msmsspectrumdeiso_object`
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return MainIonDetails in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of MainIonDetails
    #'
    #' @param input_json the JSON input
    #' @return the instance of MainIonDetails
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`featureId` <- this_object$`featureId`
      self$`mainIonNotation` <- this_object$`mainIonNotation`
      self$`mz` <- this_object$`mz`
      self$`mayReassignPrimaryIon` <- this_object$`mayReassignPrimaryIon`
      self$`retentionTimeInSeconds` <- this_object$`retentionTimeInSeconds`
      self$`ccs` <- this_object$`ccs`
      self$`msSpectrum` <- MsSpectrum$new()$fromJSON(jsonlite::toJSON(this_object$`msSpectrum`, auto_unbox = TRUE, digits = NA))
      self$`msMsSpectrum` <- MsMsSpectrum$new()$fromJSON(jsonlite::toJSON(this_object$`msMsSpectrum`, auto_unbox = TRUE, digits = NA))
      self$`msMsSpectrumDeiso` <- MsMsSpectrum$new()$fromJSON(jsonlite::toJSON(this_object$`msMsSpectrumDeiso`, auto_unbox = TRUE, digits = NA))
      self
    },

    #' @description
    #' Validate JSON input with respect to MainIonDetails and throw an exception if invalid
    #'
    #' @param input the JSON input
    validateJSON = function(input) {
      input_json <- jsonlite::fromJSON(input)
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of MainIonDetails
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
# MainIonDetails$unlock()
#
## Below is an example to define the print function
# MainIonDetails$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# MainIonDetails$lock()

