#' Create a new SampleAttributeType
#'
#' @description
#' SampleAttributeType Class
#'
#' @docType class
#' @title SampleAttributeType
#' @description SampleAttributeType Class
#' @format An \code{R6Class} generator object
#' @field name  character [optional]
#' @field detailedAttributeOptions  list(\link{SampleAttributeOption}) [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
SampleAttributeType <- R6::R6Class(
  "SampleAttributeType",
  public = list(
    `name` = NULL,
    `detailedAttributeOptions` = NULL,

    #' @description
    #' Initialize a new SampleAttributeType class.
    #'
    #' @param name name
    #' @param detailedAttributeOptions detailedAttributeOptions
    #' @param ... Other optional arguments.
    initialize = function(`name` = NULL, `detailedAttributeOptions` = NULL, ...) {
      if (!is.null(`name`)) {
        if (!(is.character(`name`) && length(`name`) == 1)) {
          stop(paste("Error! Invalid data for `name`. Must be a string:", `name`))
        }
        self$`name` <- `name`
      }
      if (!is.null(`detailedAttributeOptions`)) {
        stopifnot(is.vector(`detailedAttributeOptions`), length(`detailedAttributeOptions`) != 0)
        sapply(`detailedAttributeOptions`, function(x) stopifnot(R6::is.R6(x)))
        self$`detailedAttributeOptions` <- `detailedAttributeOptions`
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
    #' @return SampleAttributeType as a base R list.
    #' @examples
    #' # convert array of SampleAttributeType (x) to a data frame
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
    #' Convert SampleAttributeType to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      SampleAttributeTypeObject <- list()
      if (!is.null(self$`name`)) {
        SampleAttributeTypeObject[["name"]] <-
          self$`name`
      }
      if (!is.null(self$`detailedAttributeOptions`)) {
        SampleAttributeTypeObject[["detailedAttributeOptions"]] <-
          lapply(self$`detailedAttributeOptions`, function(x) x$toSimpleType())
      }
      return(SampleAttributeTypeObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of SampleAttributeType
    #'
    #' @param input_json the JSON input
    #' @return the instance of SampleAttributeType
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`name`)) {
        self$`name` <- this_object$`name`
      }
      if (!is.null(this_object$`detailedAttributeOptions`)) {
        self$`detailedAttributeOptions` <- ApiClient$new()$deserializeObj(this_object$`detailedAttributeOptions`, "array[SampleAttributeOption]", loadNamespace("metaRboscape"))
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return SampleAttributeType in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of SampleAttributeType
    #'
    #' @param input_json the JSON input
    #' @return the instance of SampleAttributeType
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`name` <- this_object$`name`
      self$`detailedAttributeOptions` <- ApiClient$new()$deserializeObj(this_object$`detailedAttributeOptions`, "array[SampleAttributeOption]", loadNamespace("metaRboscape"))
      self
    },

    #' @description
    #' Validate JSON input with respect to SampleAttributeType and throw an exception if invalid
    #'
    #' @param input the JSON input
    validateJSON = function(input) {
      input_json <- jsonlite::fromJSON(input)
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of SampleAttributeType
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
# SampleAttributeType$unlock()
#
## Below is an example to define the print function
# SampleAttributeType$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# SampleAttributeType$lock()

