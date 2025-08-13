#' Create a new AnnotationDetails
#'
#' @description
#' AnnotationDetails Class
#'
#' @docType class
#' @title AnnotationDetails
#' @description AnnotationDetails Class
#' @format An \code{R6Class} generator object
#' @field annotation  \link{Annotation} [optional]
#' @field mainIonNotation  character [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
AnnotationDetails <- R6::R6Class(
  "AnnotationDetails",
  public = list(
    `annotation` = NULL,
    `mainIonNotation` = NULL,

    #' @description
    #' Initialize a new AnnotationDetails class.
    #'
    #' @param annotation annotation
    #' @param mainIonNotation mainIonNotation
    #' @param ... Other optional arguments.
    initialize = function(`annotation` = NULL, `mainIonNotation` = NULL, ...) {
      if (!is.null(`annotation`)) {
        stopifnot(R6::is.R6(`annotation`))
        self$`annotation` <- `annotation`
      }
      if (!is.null(`mainIonNotation`)) {
        if (!(is.character(`mainIonNotation`) && length(`mainIonNotation`) == 1)) {
          stop(paste("Error! Invalid data for `mainIonNotation`. Must be a string:", `mainIonNotation`))
        }
        self$`mainIonNotation` <- `mainIonNotation`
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
    #' @return AnnotationDetails as a base R list.
    #' @examples
    #' # convert array of AnnotationDetails (x) to a data frame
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
    #' Convert AnnotationDetails to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      AnnotationDetailsObject <- list()
      if (!is.null(self$`annotation`)) {
        AnnotationDetailsObject[["annotation"]] <-
          self$`annotation`$toSimpleType()
      }
      if (!is.null(self$`mainIonNotation`)) {
        AnnotationDetailsObject[["mainIonNotation"]] <-
          self$`mainIonNotation`
      }
      return(AnnotationDetailsObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of AnnotationDetails
    #'
    #' @param input_json the JSON input
    #' @return the instance of AnnotationDetails
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`annotation`)) {
        `annotation_object` <- Annotation$new()
        `annotation_object`$fromJSON(jsonlite::toJSON(this_object$`annotation`, auto_unbox = TRUE, digits = NA))
        self$`annotation` <- `annotation_object`
      }
      if (!is.null(this_object$`mainIonNotation`)) {
        self$`mainIonNotation` <- this_object$`mainIonNotation`
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return AnnotationDetails in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of AnnotationDetails
    #'
    #' @param input_json the JSON input
    #' @return the instance of AnnotationDetails
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`annotation` <- Annotation$new()$fromJSON(jsonlite::toJSON(this_object$`annotation`, auto_unbox = TRUE, digits = NA))
      self$`mainIonNotation` <- this_object$`mainIonNotation`
      self
    },

    #' @description
    #' Validate JSON input with respect to AnnotationDetails and throw an exception if invalid
    #'
    #' @param input the JSON input
    validateJSON = function(input) {
      input_json <- jsonlite::fromJSON(input)
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of AnnotationDetails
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
# AnnotationDetails$unlock()
#
## Below is an example to define the print function
# AnnotationDetails$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# AnnotationDetails$lock()

