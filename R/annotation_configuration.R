#' Create a new AnnotationConfiguration
#'
#' @description
#' AnnotationConfiguration Class
#'
#' @docType class
#' @title AnnotationConfiguration
#' @description AnnotationConfiguration Class
#' @format An \code{R6Class} generator object
#' @field ionsForReassignment  list(character) [optional]
#' @field mainIonInfos  list(\link{MainIonDetails}) [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
AnnotationConfiguration <- R6::R6Class(
  "AnnotationConfiguration",
  public = list(
    `ionsForReassignment` = NULL,
    `mainIonInfos` = NULL,

    #' @description
    #' Initialize a new AnnotationConfiguration class.
    #'
    #' @param ionsForReassignment ionsForReassignment
    #' @param mainIonInfos mainIonInfos
    #' @param ... Other optional arguments.
    initialize = function(`ionsForReassignment` = NULL, `mainIonInfos` = NULL, ...) {
      if (!is.null(`ionsForReassignment`)) {
        stopifnot(is.vector(`ionsForReassignment`), length(`ionsForReassignment`) != 0)
        sapply(`ionsForReassignment`, function(x) stopifnot(is.character(x)))
        self$`ionsForReassignment` <- `ionsForReassignment`
      }
      if (!is.null(`mainIonInfos`)) {
        stopifnot(is.vector(`mainIonInfos`), length(`mainIonInfos`) != 0)
        sapply(`mainIonInfos`, function(x) stopifnot(R6::is.R6(x)))
        self$`mainIonInfos` <- `mainIonInfos`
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
    #' @return AnnotationConfiguration as a base R list.
    #' @examples
    #' # convert array of AnnotationConfiguration (x) to a data frame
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
    #' Convert AnnotationConfiguration to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      AnnotationConfigurationObject <- list()
      if (!is.null(self$`ionsForReassignment`)) {
        AnnotationConfigurationObject[["ionsForReassignment"]] <-
          self$`ionsForReassignment`
      }
      if (!is.null(self$`mainIonInfos`)) {
        AnnotationConfigurationObject[["mainIonInfos"]] <-
          lapply(self$`mainIonInfos`, function(x) x$toSimpleType())
      }
      return(AnnotationConfigurationObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of AnnotationConfiguration
    #'
    #' @param input_json the JSON input
    #' @return the instance of AnnotationConfiguration
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`ionsForReassignment`)) {
        self$`ionsForReassignment` <- ApiClient$new()$deserializeObj(this_object$`ionsForReassignment`, "array[character]", loadNamespace("metaRboscape"))
      }
      if (!is.null(this_object$`mainIonInfos`)) {
        self$`mainIonInfos` <- ApiClient$new()$deserializeObj(this_object$`mainIonInfos`, "array[MainIonDetails]", loadNamespace("metaRboscape"))
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return AnnotationConfiguration in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of AnnotationConfiguration
    #'
    #' @param input_json the JSON input
    #' @return the instance of AnnotationConfiguration
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`ionsForReassignment` <- ApiClient$new()$deserializeObj(this_object$`ionsForReassignment`, "array[character]", loadNamespace("metaRboscape"))
      self$`mainIonInfos` <- ApiClient$new()$deserializeObj(this_object$`mainIonInfos`, "array[MainIonDetails]", loadNamespace("metaRboscape"))
      self
    },

    #' @description
    #' Validate JSON input with respect to AnnotationConfiguration and throw an exception if invalid
    #'
    #' @param input the JSON input
    validateJSON = function(input) {
      input_json <- jsonlite::fromJSON(input)
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of AnnotationConfiguration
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
# AnnotationConfiguration$unlock()
#
## Below is an example to define the print function
# AnnotationConfiguration$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# AnnotationConfiguration$lock()

