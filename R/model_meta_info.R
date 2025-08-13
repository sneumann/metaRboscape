#' Create a new ModelMetaInfo
#'
#' @description
#' ModelMetaInfo Class
#'
#' @docType class
#' @title ModelMetaInfo
#' @description ModelMetaInfo Class
#' @format An \code{R6Class} generator object
#' @field id  character [optional]
#' @field name  character [optional]
#' @field versionNumber  character [optional]
#' @field availableIonNotations  list(character) [optional]
#' @field availableStructureTypes  list(character) [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
ModelMetaInfo <- R6::R6Class(
  "ModelMetaInfo",
  public = list(
    `id` = NULL,
    `name` = NULL,
    `versionNumber` = NULL,
    `availableIonNotations` = NULL,
    `availableStructureTypes` = NULL,

    #' @description
    #' Initialize a new ModelMetaInfo class.
    #'
    #' @param id id
    #' @param name name
    #' @param versionNumber versionNumber
    #' @param availableIonNotations availableIonNotations
    #' @param availableStructureTypes availableStructureTypes
    #' @param ... Other optional arguments.
    initialize = function(`id` = NULL, `name` = NULL, `versionNumber` = NULL, `availableIonNotations` = NULL, `availableStructureTypes` = NULL, ...) {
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
      if (!is.null(`versionNumber`)) {
        if (!(is.character(`versionNumber`) && length(`versionNumber`) == 1)) {
          stop(paste("Error! Invalid data for `versionNumber`. Must be a string:", `versionNumber`))
        }
        self$`versionNumber` <- `versionNumber`
      }
      if (!is.null(`availableIonNotations`)) {
        stopifnot(is.vector(`availableIonNotations`), length(`availableIonNotations`) != 0)
        sapply(`availableIonNotations`, function(x) stopifnot(is.character(x)))
        self$`availableIonNotations` <- `availableIonNotations`
      }
      if (!is.null(`availableStructureTypes`)) {
        stopifnot(is.vector(`availableStructureTypes`), length(`availableStructureTypes`) != 0)
        sapply(`availableStructureTypes`, function(x) stopifnot(is.character(x)))
        self$`availableStructureTypes` <- `availableStructureTypes`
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
    #' @return ModelMetaInfo as a base R list.
    #' @examples
    #' # convert array of ModelMetaInfo (x) to a data frame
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
    #' Convert ModelMetaInfo to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      ModelMetaInfoObject <- list()
      if (!is.null(self$`id`)) {
        ModelMetaInfoObject[["id"]] <-
          self$`id`
      }
      if (!is.null(self$`name`)) {
        ModelMetaInfoObject[["name"]] <-
          self$`name`
      }
      if (!is.null(self$`versionNumber`)) {
        ModelMetaInfoObject[["versionNumber"]] <-
          self$`versionNumber`
      }
      if (!is.null(self$`availableIonNotations`)) {
        ModelMetaInfoObject[["availableIonNotations"]] <-
          self$`availableIonNotations`
      }
      if (!is.null(self$`availableStructureTypes`)) {
        ModelMetaInfoObject[["availableStructureTypes"]] <-
          self$`availableStructureTypes`
      }
      return(ModelMetaInfoObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of ModelMetaInfo
    #'
    #' @param input_json the JSON input
    #' @return the instance of ModelMetaInfo
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`id`)) {
        self$`id` <- this_object$`id`
      }
      if (!is.null(this_object$`name`)) {
        self$`name` <- this_object$`name`
      }
      if (!is.null(this_object$`versionNumber`)) {
        self$`versionNumber` <- this_object$`versionNumber`
      }
      if (!is.null(this_object$`availableIonNotations`)) {
        self$`availableIonNotations` <- ApiClient$new()$deserializeObj(this_object$`availableIonNotations`, "array[character]", loadNamespace("metaRboscape"))
      }
      if (!is.null(this_object$`availableStructureTypes`)) {
        self$`availableStructureTypes` <- ApiClient$new()$deserializeObj(this_object$`availableStructureTypes`, "array[character]", loadNamespace("metaRboscape"))
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return ModelMetaInfo in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of ModelMetaInfo
    #'
    #' @param input_json the JSON input
    #' @return the instance of ModelMetaInfo
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`id` <- this_object$`id`
      self$`name` <- this_object$`name`
      self$`versionNumber` <- this_object$`versionNumber`
      self$`availableIonNotations` <- ApiClient$new()$deserializeObj(this_object$`availableIonNotations`, "array[character]", loadNamespace("metaRboscape"))
      self$`availableStructureTypes` <- ApiClient$new()$deserializeObj(this_object$`availableStructureTypes`, "array[character]", loadNamespace("metaRboscape"))
      self
    },

    #' @description
    #' Validate JSON input with respect to ModelMetaInfo and throw an exception if invalid
    #'
    #' @param input the JSON input
    validateJSON = function(input) {
      input_json <- jsonlite::fromJSON(input)
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of ModelMetaInfo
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
# ModelMetaInfo$unlock()
#
## Below is an example to define the print function
# ModelMetaInfo$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# ModelMetaInfo$lock()

