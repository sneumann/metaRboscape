#' Create a new Feature
#'
#' @description
#' Feature Class
#'
#' @docType class
#' @title Feature
#' @description Feature Class
#' @format An \code{R6Class} generator object
#' @field id  character [optional]
#' @field rtInSeconds  numeric [optional]
#' @field mass  numeric [optional]
#' @field featureIons  list(\link{FeatureIon}) [optional]
#' @field primaryAnnotation  \link{Annotation} [optional]
#' @field allAnnotations  list(\link{Annotation}) [optional]
#' @field userFlags  list(character) [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
Feature <- R6::R6Class(
  "Feature",
  public = list(
    `id` = NULL,
    `rtInSeconds` = NULL,
    `mass` = NULL,
    `featureIons` = NULL,
    `primaryAnnotation` = NULL,
    `allAnnotations` = NULL,
    `userFlags` = NULL,

    #' @description
    #' Initialize a new Feature class.
    #'
    #' @param id id
    #' @param rtInSeconds rtInSeconds
    #' @param mass mass
    #' @param featureIons featureIons
    #' @param primaryAnnotation primaryAnnotation
    #' @param allAnnotations allAnnotations
    #' @param userFlags userFlags
    #' @param ... Other optional arguments.
    initialize = function(`id` = NULL, `rtInSeconds` = NULL, `mass` = NULL, `featureIons` = NULL, `primaryAnnotation` = NULL, `allAnnotations` = NULL, `userFlags` = NULL, ...) {
      if (!is.null(`id`)) {
        if (!(is.character(`id`) && length(`id`) == 1)) {
          stop(paste("Error! Invalid data for `id`. Must be a string:", `id`))
        }
        self$`id` <- `id`
      }
      if (!is.null(`rtInSeconds`)) {
        if (!(is.numeric(`rtInSeconds`) && length(`rtInSeconds`) == 1)) {
          stop(paste("Error! Invalid data for `rtInSeconds`. Must be a number:", `rtInSeconds`))
        }
        self$`rtInSeconds` <- `rtInSeconds`
      }
      if (!is.null(`mass`)) {
        if (!(is.numeric(`mass`) && length(`mass`) == 1)) {
          stop(paste("Error! Invalid data for `mass`. Must be a number:", `mass`))
        }
        self$`mass` <- `mass`
      }
      if (!is.null(`featureIons`)) {
        stopifnot(is.vector(`featureIons`), length(`featureIons`) != 0)
        sapply(`featureIons`, function(x) stopifnot(R6::is.R6(x)))
        self$`featureIons` <- `featureIons`
      }
      if (!is.null(`primaryAnnotation`)) {
        stopifnot(R6::is.R6(`primaryAnnotation`))
        self$`primaryAnnotation` <- `primaryAnnotation`
      }
      if (!is.null(`allAnnotations`)) {
        stopifnot(is.vector(`allAnnotations`), length(`allAnnotations`) != 0)
        sapply(`allAnnotations`, function(x) stopifnot(R6::is.R6(x)))
        self$`allAnnotations` <- `allAnnotations`
      }
      if (!is.null(`userFlags`)) {
        stopifnot(is.vector(`userFlags`), length(`userFlags`) != 0)
        sapply(`userFlags`, function(x) stopifnot(is.character(x)))
        self$`userFlags` <- `userFlags`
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
    #' @return Feature as a base R list.
    #' @examples
    #' # convert array of Feature (x) to a data frame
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
    #' Convert Feature to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      FeatureObject <- list()
      if (!is.null(self$`id`)) {
        FeatureObject[["id"]] <-
          self$`id`
      }
      if (!is.null(self$`rtInSeconds`)) {
        FeatureObject[["rtInSeconds"]] <-
          self$`rtInSeconds`
      }
      if (!is.null(self$`mass`)) {
        FeatureObject[["mass"]] <-
          self$`mass`
      }
      if (!is.null(self$`featureIons`)) {
        FeatureObject[["featureIons"]] <-
          lapply(self$`featureIons`, function(x) x$toSimpleType())
      }
      if (!is.null(self$`primaryAnnotation`)) {
        FeatureObject[["primaryAnnotation"]] <-
          self$`primaryAnnotation`$toSimpleType()
      }
      if (!is.null(self$`allAnnotations`)) {
        FeatureObject[["allAnnotations"]] <-
          lapply(self$`allAnnotations`, function(x) x$toSimpleType())
      }
      if (!is.null(self$`userFlags`)) {
        FeatureObject[["userFlags"]] <-
          self$`userFlags`
      }
      return(FeatureObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of Feature
    #'
    #' @param input_json the JSON input
    #' @return the instance of Feature
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`id`)) {
        self$`id` <- this_object$`id`
      }
      if (!is.null(this_object$`rtInSeconds`)) {
        self$`rtInSeconds` <- this_object$`rtInSeconds`
      }
      if (!is.null(this_object$`mass`)) {
        self$`mass` <- this_object$`mass`
      }
      if (!is.null(this_object$`featureIons`)) {
        self$`featureIons` <- ApiClient$new()$deserializeObj(this_object$`featureIons`, "array[FeatureIon]", loadNamespace("metaRboscape"))
      }
      if (!is.null(this_object$`primaryAnnotation`)) {
        `primaryannotation_object` <- Annotation$new()
        `primaryannotation_object`$fromJSON(jsonlite::toJSON(this_object$`primaryAnnotation`, auto_unbox = TRUE, digits = NA))
        self$`primaryAnnotation` <- `primaryannotation_object`
      }
      if (!is.null(this_object$`allAnnotations`)) {
        self$`allAnnotations` <- ApiClient$new()$deserializeObj(this_object$`allAnnotations`, "array[Annotation]", loadNamespace("metaRboscape"))
      }
      if (!is.null(this_object$`userFlags`)) {
        self$`userFlags` <- ApiClient$new()$deserializeObj(this_object$`userFlags`, "array[character]", loadNamespace("metaRboscape"))
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return Feature in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of Feature
    #'
    #' @param input_json the JSON input
    #' @return the instance of Feature
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`id` <- this_object$`id`
      self$`rtInSeconds` <- this_object$`rtInSeconds`
      self$`mass` <- this_object$`mass`
      self$`featureIons` <- ApiClient$new()$deserializeObj(this_object$`featureIons`, "array[FeatureIon]", loadNamespace("metaRboscape"))
      self$`primaryAnnotation` <- Annotation$new()$fromJSON(jsonlite::toJSON(this_object$`primaryAnnotation`, auto_unbox = TRUE, digits = NA))
      self$`allAnnotations` <- ApiClient$new()$deserializeObj(this_object$`allAnnotations`, "array[Annotation]", loadNamespace("metaRboscape"))
      self$`userFlags` <- ApiClient$new()$deserializeObj(this_object$`userFlags`, "array[character]", loadNamespace("metaRboscape"))
      self
    },

    #' @description
    #' Validate JSON input with respect to Feature and throw an exception if invalid
    #'
    #' @param input the JSON input
    validateJSON = function(input) {
      input_json <- jsonlite::fromJSON(input)
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of Feature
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
# Feature$unlock()
#
## Below is an example to define the print function
# Feature$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# Feature$lock()

