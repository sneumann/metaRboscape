#' Create a new SampleVolume
#'
#' @description
#' SampleVolume Class
#'
#' @docType class
#' @title SampleVolume
#' @description SampleVolume Class
#' @format An \code{R6Class} generator object
#' @field volume  numeric [optional]
#' @field unit  character [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
SampleVolume <- R6::R6Class(
  "SampleVolume",
  public = list(
    `volume` = NULL,
    `unit` = NULL,

    #' @description
    #' Initialize a new SampleVolume class.
    #'
    #' @param volume volume
    #' @param unit unit
    #' @param ... Other optional arguments.
    initialize = function(`volume` = NULL, `unit` = NULL, ...) {
      if (!is.null(`volume`)) {
        if (!(is.numeric(`volume`) && length(`volume`) == 1)) {
          stop(paste("Error! Invalid data for `volume`. Must be a number:", `volume`))
        }
        self$`volume` <- `volume`
      }
      if (!is.null(`unit`)) {
        if (!(is.character(`unit`) && length(`unit`) == 1)) {
          stop(paste("Error! Invalid data for `unit`. Must be a string:", `unit`))
        }
        self$`unit` <- `unit`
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
    #' @return SampleVolume as a base R list.
    #' @examples
    #' # convert array of SampleVolume (x) to a data frame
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
    #' Convert SampleVolume to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      SampleVolumeObject <- list()
      if (!is.null(self$`volume`)) {
        SampleVolumeObject[["volume"]] <-
          self$`volume`
      }
      if (!is.null(self$`unit`)) {
        SampleVolumeObject[["unit"]] <-
          self$`unit`
      }
      return(SampleVolumeObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of SampleVolume
    #'
    #' @param input_json the JSON input
    #' @return the instance of SampleVolume
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`volume`)) {
        self$`volume` <- this_object$`volume`
      }
      if (!is.null(this_object$`unit`)) {
        self$`unit` <- this_object$`unit`
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return SampleVolume in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of SampleVolume
    #'
    #' @param input_json the JSON input
    #' @return the instance of SampleVolume
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`volume` <- this_object$`volume`
      self$`unit` <- this_object$`unit`
      self
    },

    #' @description
    #' Validate JSON input with respect to SampleVolume and throw an exception if invalid
    #'
    #' @param input the JSON input
    validateJSON = function(input) {
      input_json <- jsonlite::fromJSON(input)
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of SampleVolume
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
# SampleVolume$unlock()
#
## Below is an example to define the print function
# SampleVolume$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# SampleVolume$lock()

