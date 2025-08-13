#' Create a new AnnotatedMsMsFragmentDetails
#'
#' @description
#' AnnotatedMsMsFragmentDetails Class
#'
#' @docType class
#' @title AnnotatedMsMsFragmentDetails
#' @description AnnotatedMsMsFragmentDetails Class
#' @format An \code{R6Class} generator object
#' @field fragmentIonFormula  character [optional]
#' @field accurateMz  numeric [optional]
#' @field msMsSpectrumId  character [optional]
#' @field msMsRuleType  character [optional]
#' @field lipidIdentityLevel  character [optional]
#' @field chainInformation  character [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
AnnotatedMsMsFragmentDetails <- R6::R6Class(
  "AnnotatedMsMsFragmentDetails",
  public = list(
    `fragmentIonFormula` = NULL,
    `accurateMz` = NULL,
    `msMsSpectrumId` = NULL,
    `msMsRuleType` = NULL,
    `lipidIdentityLevel` = NULL,
    `chainInformation` = NULL,

    #' @description
    #' Initialize a new AnnotatedMsMsFragmentDetails class.
    #'
    #' @param fragmentIonFormula fragmentIonFormula
    #' @param accurateMz accurateMz
    #' @param msMsSpectrumId msMsSpectrumId
    #' @param msMsRuleType msMsRuleType
    #' @param lipidIdentityLevel lipidIdentityLevel
    #' @param chainInformation chainInformation
    #' @param ... Other optional arguments.
    initialize = function(`fragmentIonFormula` = NULL, `accurateMz` = NULL, `msMsSpectrumId` = NULL, `msMsRuleType` = NULL, `lipidIdentityLevel` = NULL, `chainInformation` = NULL, ...) {
      if (!is.null(`fragmentIonFormula`)) {
        if (!(is.character(`fragmentIonFormula`) && length(`fragmentIonFormula`) == 1)) {
          stop(paste("Error! Invalid data for `fragmentIonFormula`. Must be a string:", `fragmentIonFormula`))
        }
        self$`fragmentIonFormula` <- `fragmentIonFormula`
      }
      if (!is.null(`accurateMz`)) {
        if (!(is.numeric(`accurateMz`) && length(`accurateMz`) == 1)) {
          stop(paste("Error! Invalid data for `accurateMz`. Must be a number:", `accurateMz`))
        }
        self$`accurateMz` <- `accurateMz`
      }
      if (!is.null(`msMsSpectrumId`)) {
        if (!(is.character(`msMsSpectrumId`) && length(`msMsSpectrumId`) == 1)) {
          stop(paste("Error! Invalid data for `msMsSpectrumId`. Must be a string:", `msMsSpectrumId`))
        }
        self$`msMsSpectrumId` <- `msMsSpectrumId`
      }
      if (!is.null(`msMsRuleType`)) {
        if (!(is.character(`msMsRuleType`) && length(`msMsRuleType`) == 1)) {
          stop(paste("Error! Invalid data for `msMsRuleType`. Must be a string:", `msMsRuleType`))
        }
        self$`msMsRuleType` <- `msMsRuleType`
      }
      if (!is.null(`lipidIdentityLevel`)) {
        if (!(is.character(`lipidIdentityLevel`) && length(`lipidIdentityLevel`) == 1)) {
          stop(paste("Error! Invalid data for `lipidIdentityLevel`. Must be a string:", `lipidIdentityLevel`))
        }
        self$`lipidIdentityLevel` <- `lipidIdentityLevel`
      }
      if (!is.null(`chainInformation`)) {
        if (!(is.character(`chainInformation`) && length(`chainInformation`) == 1)) {
          stop(paste("Error! Invalid data for `chainInformation`. Must be a string:", `chainInformation`))
        }
        self$`chainInformation` <- `chainInformation`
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
    #' @return AnnotatedMsMsFragmentDetails as a base R list.
    #' @examples
    #' # convert array of AnnotatedMsMsFragmentDetails (x) to a data frame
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
    #' Convert AnnotatedMsMsFragmentDetails to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      AnnotatedMsMsFragmentDetailsObject <- list()
      if (!is.null(self$`fragmentIonFormula`)) {
        AnnotatedMsMsFragmentDetailsObject[["fragmentIonFormula"]] <-
          self$`fragmentIonFormula`
      }
      if (!is.null(self$`accurateMz`)) {
        AnnotatedMsMsFragmentDetailsObject[["accurateMz"]] <-
          self$`accurateMz`
      }
      if (!is.null(self$`msMsSpectrumId`)) {
        AnnotatedMsMsFragmentDetailsObject[["msMsSpectrumId"]] <-
          self$`msMsSpectrumId`
      }
      if (!is.null(self$`msMsRuleType`)) {
        AnnotatedMsMsFragmentDetailsObject[["msMsRuleType"]] <-
          self$`msMsRuleType`
      }
      if (!is.null(self$`lipidIdentityLevel`)) {
        AnnotatedMsMsFragmentDetailsObject[["lipidIdentityLevel"]] <-
          self$`lipidIdentityLevel`
      }
      if (!is.null(self$`chainInformation`)) {
        AnnotatedMsMsFragmentDetailsObject[["chainInformation"]] <-
          self$`chainInformation`
      }
      return(AnnotatedMsMsFragmentDetailsObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of AnnotatedMsMsFragmentDetails
    #'
    #' @param input_json the JSON input
    #' @return the instance of AnnotatedMsMsFragmentDetails
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`fragmentIonFormula`)) {
        self$`fragmentIonFormula` <- this_object$`fragmentIonFormula`
      }
      if (!is.null(this_object$`accurateMz`)) {
        self$`accurateMz` <- this_object$`accurateMz`
      }
      if (!is.null(this_object$`msMsSpectrumId`)) {
        self$`msMsSpectrumId` <- this_object$`msMsSpectrumId`
      }
      if (!is.null(this_object$`msMsRuleType`)) {
        self$`msMsRuleType` <- this_object$`msMsRuleType`
      }
      if (!is.null(this_object$`lipidIdentityLevel`)) {
        self$`lipidIdentityLevel` <- this_object$`lipidIdentityLevel`
      }
      if (!is.null(this_object$`chainInformation`)) {
        self$`chainInformation` <- this_object$`chainInformation`
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return AnnotatedMsMsFragmentDetails in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of AnnotatedMsMsFragmentDetails
    #'
    #' @param input_json the JSON input
    #' @return the instance of AnnotatedMsMsFragmentDetails
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`fragmentIonFormula` <- this_object$`fragmentIonFormula`
      self$`accurateMz` <- this_object$`accurateMz`
      self$`msMsSpectrumId` <- this_object$`msMsSpectrumId`
      self$`msMsRuleType` <- this_object$`msMsRuleType`
      self$`lipidIdentityLevel` <- this_object$`lipidIdentityLevel`
      self$`chainInformation` <- this_object$`chainInformation`
      self
    },

    #' @description
    #' Validate JSON input with respect to AnnotatedMsMsFragmentDetails and throw an exception if invalid
    #'
    #' @param input the JSON input
    validateJSON = function(input) {
      input_json <- jsonlite::fromJSON(input)
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of AnnotatedMsMsFragmentDetails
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
# AnnotatedMsMsFragmentDetails$unlock()
#
## Below is an example to define the print function
# AnnotatedMsMsFragmentDetails$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# AnnotatedMsMsFragmentDetails$lock()

