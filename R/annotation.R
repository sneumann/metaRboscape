#' Create a new Annotation
#'
#' @description
#' Annotation Class
#'
#' @docType class
#' @title Annotation
#' @description Annotation Class
#' @format An \code{R6Class} generator object
#' @field id  character [optional]
#' @field name  character [optional]
#' @field formula  character [optional]
#' @field aqScores  \link{AQScores} [optional]
#' @field tool  character [optional]
#' @field structureInchi  character [optional]
#' @field structureSmiles  character [optional]
#' @field databaseIdentifiers  list(\link{DatabaseIdentifier}) [optional]
#' @field annotatedMsMsFragmentDetails  list(\link{AnnotatedMsMsFragmentDetails}) [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
Annotation <- R6::R6Class(
  "Annotation",
  public = list(
    `id` = NULL,
    `name` = NULL,
    `formula` = NULL,
    `aqScores` = NULL,
    `tool` = NULL,
    `structureInchi` = NULL,
    `structureSmiles` = NULL,
    `databaseIdentifiers` = NULL,
    `annotatedMsMsFragmentDetails` = NULL,

    #' @description
    #' Initialize a new Annotation class.
    #'
    #' @param id id
    #' @param name name
    #' @param formula formula
    #' @param aqScores aqScores
    #' @param tool tool
    #' @param structureInchi structureInchi
    #' @param structureSmiles structureSmiles
    #' @param databaseIdentifiers databaseIdentifiers
    #' @param annotatedMsMsFragmentDetails annotatedMsMsFragmentDetails
    #' @param ... Other optional arguments.
    initialize = function(`id` = NULL, `name` = NULL, `formula` = NULL, `aqScores` = NULL, `tool` = NULL, `structureInchi` = NULL, `structureSmiles` = NULL, `databaseIdentifiers` = NULL, `annotatedMsMsFragmentDetails` = NULL, ...) {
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
      if (!is.null(`formula`)) {
        if (!(is.character(`formula`) && length(`formula`) == 1)) {
          stop(paste("Error! Invalid data for `formula`. Must be a string:", `formula`))
        }
        self$`formula` <- `formula`
      }
      if (!is.null(`aqScores`)) {
        stopifnot(R6::is.R6(`aqScores`))
        self$`aqScores` <- `aqScores`
      }
      if (!is.null(`tool`)) {
        if (!(is.character(`tool`) && length(`tool`) == 1)) {
          stop(paste("Error! Invalid data for `tool`. Must be a string:", `tool`))
        }
        self$`tool` <- `tool`
      }
      if (!is.null(`structureInchi`)) {
        if (!(is.character(`structureInchi`) && length(`structureInchi`) == 1)) {
          stop(paste("Error! Invalid data for `structureInchi`. Must be a string:", `structureInchi`))
        }
        self$`structureInchi` <- `structureInchi`
      }
      if (!is.null(`structureSmiles`)) {
        if (!(is.character(`structureSmiles`) && length(`structureSmiles`) == 1)) {
          stop(paste("Error! Invalid data for `structureSmiles`. Must be a string:", `structureSmiles`))
        }
        self$`structureSmiles` <- `structureSmiles`
      }
      if (!is.null(`databaseIdentifiers`)) {
        stopifnot(is.vector(`databaseIdentifiers`), length(`databaseIdentifiers`) != 0)
        sapply(`databaseIdentifiers`, function(x) stopifnot(R6::is.R6(x)))
        self$`databaseIdentifiers` <- `databaseIdentifiers`
      }
      if (!is.null(`annotatedMsMsFragmentDetails`)) {
        stopifnot(is.vector(`annotatedMsMsFragmentDetails`), length(`annotatedMsMsFragmentDetails`) != 0)
        sapply(`annotatedMsMsFragmentDetails`, function(x) stopifnot(R6::is.R6(x)))
        self$`annotatedMsMsFragmentDetails` <- `annotatedMsMsFragmentDetails`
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
    #' @return Annotation as a base R list.
    #' @examples
    #' # convert array of Annotation (x) to a data frame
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
    #' Convert Annotation to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      AnnotationObject <- list()
      if (!is.null(self$`id`)) {
        AnnotationObject[["id"]] <-
          self$`id`
      }
      if (!is.null(self$`name`)) {
        AnnotationObject[["name"]] <-
          self$`name`
      }
      if (!is.null(self$`formula`)) {
        AnnotationObject[["formula"]] <-
          self$`formula`
      }
      if (!is.null(self$`aqScores`)) {
        AnnotationObject[["aqScores"]] <-
          self$`aqScores`$toSimpleType()
      }
      if (!is.null(self$`tool`)) {
        AnnotationObject[["tool"]] <-
          self$`tool`
      }
      if (!is.null(self$`structureInchi`)) {
        AnnotationObject[["structureInchi"]] <-
          self$`structureInchi`
      }
      if (!is.null(self$`structureSmiles`)) {
        AnnotationObject[["structureSmiles"]] <-
          self$`structureSmiles`
      }
      if (!is.null(self$`databaseIdentifiers`)) {
        AnnotationObject[["databaseIdentifiers"]] <-
          lapply(self$`databaseIdentifiers`, function(x) x$toSimpleType())
      }
      if (!is.null(self$`annotatedMsMsFragmentDetails`)) {
        AnnotationObject[["annotatedMsMsFragmentDetails"]] <-
          lapply(self$`annotatedMsMsFragmentDetails`, function(x) x$toSimpleType())
      }
      return(AnnotationObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of Annotation
    #'
    #' @param input_json the JSON input
    #' @return the instance of Annotation
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`id`)) {
        self$`id` <- this_object$`id`
      }
      if (!is.null(this_object$`name`)) {
        self$`name` <- this_object$`name`
      }
      if (!is.null(this_object$`formula`)) {
        self$`formula` <- this_object$`formula`
      }
      if (!is.null(this_object$`aqScores`)) {
        `aqscores_object` <- AQScores$new()
        `aqscores_object`$fromJSON(jsonlite::toJSON(this_object$`aqScores`, auto_unbox = TRUE, digits = NA))
        self$`aqScores` <- `aqscores_object`
      }
      if (!is.null(this_object$`tool`)) {
        self$`tool` <- this_object$`tool`
      }
      if (!is.null(this_object$`structureInchi`)) {
        self$`structureInchi` <- this_object$`structureInchi`
      }
      if (!is.null(this_object$`structureSmiles`)) {
        self$`structureSmiles` <- this_object$`structureSmiles`
      }
      if (!is.null(this_object$`databaseIdentifiers`)) {
        self$`databaseIdentifiers` <- ApiClient$new()$deserializeObj(this_object$`databaseIdentifiers`, "array[DatabaseIdentifier]", loadNamespace("metaRboscape"))
      }
      if (!is.null(this_object$`annotatedMsMsFragmentDetails`)) {
        self$`annotatedMsMsFragmentDetails` <- ApiClient$new()$deserializeObj(this_object$`annotatedMsMsFragmentDetails`, "array[AnnotatedMsMsFragmentDetails]", loadNamespace("metaRboscape"))
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return Annotation in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of Annotation
    #'
    #' @param input_json the JSON input
    #' @return the instance of Annotation
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`id` <- this_object$`id`
      self$`name` <- this_object$`name`
      self$`formula` <- this_object$`formula`
      self$`aqScores` <- AQScores$new()$fromJSON(jsonlite::toJSON(this_object$`aqScores`, auto_unbox = TRUE, digits = NA))
      self$`tool` <- this_object$`tool`
      self$`structureInchi` <- this_object$`structureInchi`
      self$`structureSmiles` <- this_object$`structureSmiles`
      self$`databaseIdentifiers` <- ApiClient$new()$deserializeObj(this_object$`databaseIdentifiers`, "array[DatabaseIdentifier]", loadNamespace("metaRboscape"))
      self$`annotatedMsMsFragmentDetails` <- ApiClient$new()$deserializeObj(this_object$`annotatedMsMsFragmentDetails`, "array[AnnotatedMsMsFragmentDetails]", loadNamespace("metaRboscape"))
      self
    },

    #' @description
    #' Validate JSON input with respect to Annotation and throw an exception if invalid
    #'
    #' @param input the JSON input
    validateJSON = function(input) {
      input_json <- jsonlite::fromJSON(input)
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of Annotation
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
# Annotation$unlock()
#
## Below is an example to define the print function
# Annotation$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# Annotation$lock()

