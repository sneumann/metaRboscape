#' Create a new AQScores
#'
#' @description
#' AQScores Class
#'
#' @docType class
#' @title AQScores
#' @description AQScores Class
#' @format An \code{R6Class} generator object
#' @field mzAQScore  integer [optional]
#' @field rtAQScore  integer [optional]
#' @field isotopePatternAQScore  integer [optional]
#' @field msmsAQScore  integer [optional]
#' @field ccsAQScore  integer [optional]
#' @field mzDeviation  numeric [optional]
#' @field rtDeviation  numeric [optional]
#' @field isotopePatternScore  numeric [optional]
#' @field msmsScore  numeric [optional]
#' @field ccsDeviation  numeric [optional]
#' @field annotationModifiers  list(character) [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
AQScores <- R6::R6Class(
  "AQScores",
  public = list(
    `mzAQScore` = NULL,
    `rtAQScore` = NULL,
    `isotopePatternAQScore` = NULL,
    `msmsAQScore` = NULL,
    `ccsAQScore` = NULL,
    `mzDeviation` = NULL,
    `rtDeviation` = NULL,
    `isotopePatternScore` = NULL,
    `msmsScore` = NULL,
    `ccsDeviation` = NULL,
    `annotationModifiers` = NULL,

    #' @description
    #' Initialize a new AQScores class.
    #'
    #' @param mzAQScore mzAQScore
    #' @param rtAQScore rtAQScore
    #' @param isotopePatternAQScore isotopePatternAQScore
    #' @param msmsAQScore msmsAQScore
    #' @param ccsAQScore ccsAQScore
    #' @param mzDeviation mzDeviation
    #' @param rtDeviation rtDeviation
    #' @param isotopePatternScore isotopePatternScore
    #' @param msmsScore msmsScore
    #' @param ccsDeviation ccsDeviation
    #' @param annotationModifiers annotationModifiers
    #' @param ... Other optional arguments.
    initialize = function(`mzAQScore` = NULL, `rtAQScore` = NULL, `isotopePatternAQScore` = NULL, `msmsAQScore` = NULL, `ccsAQScore` = NULL, `mzDeviation` = NULL, `rtDeviation` = NULL, `isotopePatternScore` = NULL, `msmsScore` = NULL, `ccsDeviation` = NULL, `annotationModifiers` = NULL, ...) {
      if (!is.null(`mzAQScore`)) {
        if (!(is.numeric(`mzAQScore`) && length(`mzAQScore`) == 1)) {
          stop(paste("Error! Invalid data for `mzAQScore`. Must be an integer:", `mzAQScore`))
        }
        self$`mzAQScore` <- `mzAQScore`
      }
      if (!is.null(`rtAQScore`)) {
        if (!(is.numeric(`rtAQScore`) && length(`rtAQScore`) == 1)) {
          stop(paste("Error! Invalid data for `rtAQScore`. Must be an integer:", `rtAQScore`))
        }
        self$`rtAQScore` <- `rtAQScore`
      }
      if (!is.null(`isotopePatternAQScore`)) {
        if (!(is.numeric(`isotopePatternAQScore`) && length(`isotopePatternAQScore`) == 1)) {
          stop(paste("Error! Invalid data for `isotopePatternAQScore`. Must be an integer:", `isotopePatternAQScore`))
        }
        self$`isotopePatternAQScore` <- `isotopePatternAQScore`
      }
      if (!is.null(`msmsAQScore`)) {
        if (!(is.numeric(`msmsAQScore`) && length(`msmsAQScore`) == 1)) {
          stop(paste("Error! Invalid data for `msmsAQScore`. Must be an integer:", `msmsAQScore`))
        }
        self$`msmsAQScore` <- `msmsAQScore`
      }
      if (!is.null(`ccsAQScore`)) {
        if (!(is.numeric(`ccsAQScore`) && length(`ccsAQScore`) == 1)) {
          stop(paste("Error! Invalid data for `ccsAQScore`. Must be an integer:", `ccsAQScore`))
        }
        self$`ccsAQScore` <- `ccsAQScore`
      }
      if (!is.null(`mzDeviation`)) {
        if (!(is.numeric(`mzDeviation`) && length(`mzDeviation`) == 1)) {
          stop(paste("Error! Invalid data for `mzDeviation`. Must be a number:", `mzDeviation`))
        }
        self$`mzDeviation` <- `mzDeviation`
      }
      if (!is.null(`rtDeviation`)) {
        if (!(is.numeric(`rtDeviation`) && length(`rtDeviation`) == 1)) {
          stop(paste("Error! Invalid data for `rtDeviation`. Must be a number:", `rtDeviation`))
        }
        self$`rtDeviation` <- `rtDeviation`
      }
      if (!is.null(`isotopePatternScore`)) {
        if (!(is.numeric(`isotopePatternScore`) && length(`isotopePatternScore`) == 1)) {
          stop(paste("Error! Invalid data for `isotopePatternScore`. Must be a number:", `isotopePatternScore`))
        }
        self$`isotopePatternScore` <- `isotopePatternScore`
      }
      if (!is.null(`msmsScore`)) {
        if (!(is.numeric(`msmsScore`) && length(`msmsScore`) == 1)) {
          stop(paste("Error! Invalid data for `msmsScore`. Must be a number:", `msmsScore`))
        }
        self$`msmsScore` <- `msmsScore`
      }
      if (!is.null(`ccsDeviation`)) {
        if (!(is.numeric(`ccsDeviation`) && length(`ccsDeviation`) == 1)) {
          stop(paste("Error! Invalid data for `ccsDeviation`. Must be a number:", `ccsDeviation`))
        }
        self$`ccsDeviation` <- `ccsDeviation`
      }
      if (!is.null(`annotationModifiers`)) {
        stopifnot(is.vector(`annotationModifiers`), length(`annotationModifiers`) != 0)
        sapply(`annotationModifiers`, function(x) stopifnot(is.character(x)))
        self$`annotationModifiers` <- `annotationModifiers`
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
    #' @return AQScores as a base R list.
    #' @examples
    #' # convert array of AQScores (x) to a data frame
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
    #' Convert AQScores to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      AQScoresObject <- list()
      if (!is.null(self$`mzAQScore`)) {
        AQScoresObject[["mzAQScore"]] <-
          self$`mzAQScore`
      }
      if (!is.null(self$`rtAQScore`)) {
        AQScoresObject[["rtAQScore"]] <-
          self$`rtAQScore`
      }
      if (!is.null(self$`isotopePatternAQScore`)) {
        AQScoresObject[["isotopePatternAQScore"]] <-
          self$`isotopePatternAQScore`
      }
      if (!is.null(self$`msmsAQScore`)) {
        AQScoresObject[["msmsAQScore"]] <-
          self$`msmsAQScore`
      }
      if (!is.null(self$`ccsAQScore`)) {
        AQScoresObject[["ccsAQScore"]] <-
          self$`ccsAQScore`
      }
      if (!is.null(self$`mzDeviation`)) {
        AQScoresObject[["mzDeviation"]] <-
          self$`mzDeviation`
      }
      if (!is.null(self$`rtDeviation`)) {
        AQScoresObject[["rtDeviation"]] <-
          self$`rtDeviation`
      }
      if (!is.null(self$`isotopePatternScore`)) {
        AQScoresObject[["isotopePatternScore"]] <-
          self$`isotopePatternScore`
      }
      if (!is.null(self$`msmsScore`)) {
        AQScoresObject[["msmsScore"]] <-
          self$`msmsScore`
      }
      if (!is.null(self$`ccsDeviation`)) {
        AQScoresObject[["ccsDeviation"]] <-
          self$`ccsDeviation`
      }
      if (!is.null(self$`annotationModifiers`)) {
        AQScoresObject[["annotationModifiers"]] <-
          self$`annotationModifiers`
      }
      return(AQScoresObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of AQScores
    #'
    #' @param input_json the JSON input
    #' @return the instance of AQScores
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`mzAQScore`)) {
        self$`mzAQScore` <- this_object$`mzAQScore`
      }
      if (!is.null(this_object$`rtAQScore`)) {
        self$`rtAQScore` <- this_object$`rtAQScore`
      }
      if (!is.null(this_object$`isotopePatternAQScore`)) {
        self$`isotopePatternAQScore` <- this_object$`isotopePatternAQScore`
      }
      if (!is.null(this_object$`msmsAQScore`)) {
        self$`msmsAQScore` <- this_object$`msmsAQScore`
      }
      if (!is.null(this_object$`ccsAQScore`)) {
        self$`ccsAQScore` <- this_object$`ccsAQScore`
      }
      if (!is.null(this_object$`mzDeviation`)) {
        self$`mzDeviation` <- this_object$`mzDeviation`
      }
      if (!is.null(this_object$`rtDeviation`)) {
        self$`rtDeviation` <- this_object$`rtDeviation`
      }
      if (!is.null(this_object$`isotopePatternScore`)) {
        self$`isotopePatternScore` <- this_object$`isotopePatternScore`
      }
      if (!is.null(this_object$`msmsScore`)) {
        self$`msmsScore` <- this_object$`msmsScore`
      }
      if (!is.null(this_object$`ccsDeviation`)) {
        self$`ccsDeviation` <- this_object$`ccsDeviation`
      }
      if (!is.null(this_object$`annotationModifiers`)) {
        self$`annotationModifiers` <- ApiClient$new()$deserializeObj(this_object$`annotationModifiers`, "array[character]", loadNamespace("metaRboscape"))
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return AQScores in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of AQScores
    #'
    #' @param input_json the JSON input
    #' @return the instance of AQScores
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`mzAQScore` <- this_object$`mzAQScore`
      self$`rtAQScore` <- this_object$`rtAQScore`
      self$`isotopePatternAQScore` <- this_object$`isotopePatternAQScore`
      self$`msmsAQScore` <- this_object$`msmsAQScore`
      self$`ccsAQScore` <- this_object$`ccsAQScore`
      self$`mzDeviation` <- this_object$`mzDeviation`
      self$`rtDeviation` <- this_object$`rtDeviation`
      self$`isotopePatternScore` <- this_object$`isotopePatternScore`
      self$`msmsScore` <- this_object$`msmsScore`
      self$`ccsDeviation` <- this_object$`ccsDeviation`
      self$`annotationModifiers` <- ApiClient$new()$deserializeObj(this_object$`annotationModifiers`, "array[character]", loadNamespace("metaRboscape"))
      self
    },

    #' @description
    #' Validate JSON input with respect to AQScores and throw an exception if invalid
    #'
    #' @param input the JSON input
    validateJSON = function(input) {
      input_json <- jsonlite::fromJSON(input)
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of AQScores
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
# AQScores$unlock()
#
## Below is an example to define the print function
# AQScores$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# AQScores$lock()

