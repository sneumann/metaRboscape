#' Create a new Sample
#'
#' @description
#' Sample Class
#'
#' @docType class
#' @title Sample
#' @description Sample Class
#' @format An \code{R6Class} generator object
#' @field id  character [optional]
#' @field name  character [optional]
#' @field type  character [optional]
#' @field volume  \link{SampleVolume} [optional]
#' @field attributes  list(\link{SampleAttribute}) [optional]
#' @field analysis  list(\link{Analysis}) [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
Sample <- R6::R6Class(
  "Sample",
  public = list(
    `id` = NULL,
    `name` = NULL,
    `type` = NULL,
    `volume` = NULL,
    `attributes` = NULL,
    `analysis` = NULL,

    #' @description
    #' Initialize a new Sample class.
    #'
    #' @param id id
    #' @param name name
    #' @param type type
    #' @param volume volume
    #' @param attributes attributes
    #' @param analysis analysis
    #' @param ... Other optional arguments.
    initialize = function(`id` = NULL, `name` = NULL, `type` = NULL, `volume` = NULL, `attributes` = NULL, `analysis` = NULL, ...) {
      if (!is.null(`id`)) {
        if (!(is.character(`id`) && length(`id`) == 1)) {
          stop(paste("Error! Invalid data for `id`. Must be a string:", `id`))
        }
        self$`id` <- `id`
      }
      if (!is.null(`name`)) {
        if (!(is.character(`name`) && length(`name`) == 1)) {
          stop(paste("Error! Invalid data for `name`. Must be a string:", `name`))
        }
        self$`name` <- `name`
      }
      if (!is.null(`type`)) {
        if (!(is.character(`type`) && length(`type`) == 1)) {
          stop(paste("Error! Invalid data for `type`. Must be a string:", `type`))
        }
        self$`type` <- `type`
      }
      if (!is.null(`volume`)) {
        stopifnot(R6::is.R6(`volume`))
        self$`volume` <- `volume`
      }
      if (!is.null(`attributes`)) {
        stopifnot(is.vector(`attributes`), length(`attributes`) != 0)
        sapply(`attributes`, function(x) stopifnot(R6::is.R6(x)))
        self$`attributes` <- `attributes`
      }
      if (!is.null(`analysis`)) {
        stopifnot(is.vector(`analysis`), length(`analysis`) != 0)
        sapply(`analysis`, function(x) stopifnot(R6::is.R6(x)))
        self$`analysis` <- `analysis`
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
    #' @return Sample as a base R list.
    #' @examples
    #' # convert array of Sample (x) to a data frame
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
    #' Convert Sample to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      SampleObject <- list()
      if (!is.null(self$`id`)) {
        SampleObject[["id"]] <-
          self$`id`
      }
      if (!is.null(self$`name`)) {
        SampleObject[["name"]] <-
          self$`name`
      }
      if (!is.null(self$`type`)) {
        SampleObject[["type"]] <-
          self$`type`
      }
      if (!is.null(self$`volume`)) {
        SampleObject[["volume"]] <-
          self$`volume`$toSimpleType()
      }
      if (!is.null(self$`attributes`)) {
        SampleObject[["attributes"]] <-
          lapply(self$`attributes`, function(x) x$toSimpleType())
      }
      if (!is.null(self$`analysis`)) {
        SampleObject[["analysis"]] <-
          lapply(self$`analysis`, function(x) x$toSimpleType())
      }
      return(SampleObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of Sample
    #'
    #' @param input_json the JSON input
    #' @return the instance of Sample
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`id`)) {
        self$`id` <- this_object$`id`
      }
      if (!is.null(this_object$`name`)) {
        self$`name` <- this_object$`name`
      }
      if (!is.null(this_object$`type`)) {
        self$`type` <- this_object$`type`
      }
      if (!is.null(this_object$`volume`)) {
        `volume_object` <- SampleVolume$new()
        `volume_object`$fromJSON(jsonlite::toJSON(this_object$`volume`, auto_unbox = TRUE, digits = NA))
        self$`volume` <- `volume_object`
      }
      if (!is.null(this_object$`attributes`)) {
        self$`attributes` <- ApiClient$new()$deserializeObj(this_object$`attributes`, "array[SampleAttribute]", loadNamespace("metaRboscape"))
      }
      if (!is.null(this_object$`analysis`)) {
        self$`analysis` <- ApiClient$new()$deserializeObj(this_object$`analysis`, "array[Analysis]", loadNamespace("metaRboscape"))
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return Sample in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of Sample
    #'
    #' @param input_json the JSON input
    #' @return the instance of Sample
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`id` <- this_object$`id`
      self$`name` <- this_object$`name`
      self$`type` <- this_object$`type`
      self$`volume` <- SampleVolume$new()$fromJSON(jsonlite::toJSON(this_object$`volume`, auto_unbox = TRUE, digits = NA))
      self$`attributes` <- ApiClient$new()$deserializeObj(this_object$`attributes`, "array[SampleAttribute]", loadNamespace("metaRboscape"))
      self$`analysis` <- ApiClient$new()$deserializeObj(this_object$`analysis`, "array[Analysis]", loadNamespace("metaRboscape"))
      self
    },

    #' @description
    #' Validate JSON input with respect to Sample and throw an exception if invalid
    #'
    #' @param input the JSON input
    validateJSON = function(input) {
      input_json <- jsonlite::fromJSON(input)
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of Sample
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
# Sample$unlock()
#
## Below is an example to define the print function
# Sample$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# Sample$lock()

