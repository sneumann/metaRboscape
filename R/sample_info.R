#' Create a new SampleInfo
#'
#' @description
#' SampleInfo Class
#'
#' @docType class
#' @title SampleInfo
#' @description SampleInfo Class
#' @format An \code{R6Class} generator object
#' @field sampleId  character [optional]
#' @field name  character [optional]
#' @field sampleType  character [optional]
#' @field creationDate  integer [optional]
#' @field attributes  list(\link{SampleAttribute}) [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
SampleInfo <- R6::R6Class(
  "SampleInfo",
  public = list(
    `sampleId` = NULL,
    `name` = NULL,
    `sampleType` = NULL,
    `creationDate` = NULL,
    `attributes` = NULL,

    #' @description
    #' Initialize a new SampleInfo class.
    #'
    #' @param sampleId sampleId
    #' @param name name
    #' @param sampleType sampleType
    #' @param creationDate creationDate
    #' @param attributes attributes
    #' @param ... Other optional arguments.
    initialize = function(`sampleId` = NULL, `name` = NULL, `sampleType` = NULL, `creationDate` = NULL, `attributes` = NULL, ...) {
      if (!is.null(`sampleId`)) {
        if (!(is.character(`sampleId`) && length(`sampleId`) == 1)) {
          stop(paste("Error! Invalid data for `sampleId`. Must be a string:", `sampleId`))
        }
        self$`sampleId` <- `sampleId`
      }
      if (!is.null(`name`)) {
        if (!(is.character(`name`) && length(`name`) == 1)) {
          stop(paste("Error! Invalid data for `name`. Must be a string:", `name`))
        }
        self$`name` <- `name`
      }
      if (!is.null(`sampleType`)) {
        if (!(is.character(`sampleType`) && length(`sampleType`) == 1)) {
          stop(paste("Error! Invalid data for `sampleType`. Must be a string:", `sampleType`))
        }
        self$`sampleType` <- `sampleType`
      }
      if (!is.null(`creationDate`)) {
        if (!(is.numeric(`creationDate`) && length(`creationDate`) == 1)) {
          stop(paste("Error! Invalid data for `creationDate`. Must be an integer:", `creationDate`))
        }
        self$`creationDate` <- `creationDate`
      }
      if (!is.null(`attributes`)) {
        stopifnot(is.vector(`attributes`), length(`attributes`) != 0)
        sapply(`attributes`, function(x) stopifnot(R6::is.R6(x)))
        self$`attributes` <- `attributes`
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
    #' @return SampleInfo as a base R list.
    #' @examples
    #' # convert array of SampleInfo (x) to a data frame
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
    #' Convert SampleInfo to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      SampleInfoObject <- list()
      if (!is.null(self$`sampleId`)) {
        SampleInfoObject[["sampleId"]] <-
          self$`sampleId`
      }
      if (!is.null(self$`name`)) {
        SampleInfoObject[["name"]] <-
          self$`name`
      }
      if (!is.null(self$`sampleType`)) {
        SampleInfoObject[["sampleType"]] <-
          self$`sampleType`
      }
      if (!is.null(self$`creationDate`)) {
        SampleInfoObject[["creationDate"]] <-
          self$`creationDate`
      }
      if (!is.null(self$`attributes`)) {
        SampleInfoObject[["attributes"]] <-
          lapply(self$`attributes`, function(x) x$toSimpleType())
      }
      return(SampleInfoObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of SampleInfo
    #'
    #' @param input_json the JSON input
    #' @return the instance of SampleInfo
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`sampleId`)) {
        self$`sampleId` <- this_object$`sampleId`
      }
      if (!is.null(this_object$`name`)) {
        self$`name` <- this_object$`name`
      }
      if (!is.null(this_object$`sampleType`)) {
        self$`sampleType` <- this_object$`sampleType`
      }
      if (!is.null(this_object$`creationDate`)) {
        self$`creationDate` <- this_object$`creationDate`
      }
      if (!is.null(this_object$`attributes`)) {
        self$`attributes` <- ApiClient$new()$deserializeObj(this_object$`attributes`, "array[SampleAttribute]", loadNamespace("metaRboscape"))
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return SampleInfo in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of SampleInfo
    #'
    #' @param input_json the JSON input
    #' @return the instance of SampleInfo
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`sampleId` <- this_object$`sampleId`
      self$`name` <- this_object$`name`
      self$`sampleType` <- this_object$`sampleType`
      self$`creationDate` <- this_object$`creationDate`
      self$`attributes` <- ApiClient$new()$deserializeObj(this_object$`attributes`, "array[SampleAttribute]", loadNamespace("metaRboscape"))
      self
    },

    #' @description
    #' Validate JSON input with respect to SampleInfo and throw an exception if invalid
    #'
    #' @param input the JSON input
    validateJSON = function(input) {
      input_json <- jsonlite::fromJSON(input)
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of SampleInfo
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
# SampleInfo$unlock()
#
## Below is an example to define the print function
# SampleInfo$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# SampleInfo$lock()

