#' Create a new Color
#'
#' @description
#' Color Class
#'
#' @docType class
#' @title Color
#' @description Color Class
#' @format An \code{R6Class} generator object
#' @field hex  character [optional]
#' @field name  character [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
Color <- R6::R6Class(
  "Color",
  public = list(
    `hex` = NULL,
    `name` = NULL,

    #' @description
    #' Initialize a new Color class.
    #'
    #' @param hex hex
    #' @param name name
    #' @param ... Other optional arguments.
    initialize = function(`hex` = NULL, `name` = NULL, ...) {
      if (!is.null(`hex`)) {
        if (!(is.character(`hex`) && length(`hex`) == 1)) {
          stop(paste("Error! Invalid data for `hex`. Must be a string:", `hex`))
        }
        self$`hex` <- `hex`
      }
      if (!is.null(`name`)) {
        if (!(is.character(`name`) && length(`name`) == 1)) {
          stop(paste("Error! Invalid data for `name`. Must be a string:", `name`))
        }
        self$`name` <- `name`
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
    #' @return Color as a base R list.
    #' @examples
    #' # convert array of Color (x) to a data frame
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
    #' Convert Color to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      ColorObject <- list()
      if (!is.null(self$`hex`)) {
        ColorObject[["hex"]] <-
          self$`hex`
      }
      if (!is.null(self$`name`)) {
        ColorObject[["name"]] <-
          self$`name`
      }
      return(ColorObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of Color
    #'
    #' @param input_json the JSON input
    #' @return the instance of Color
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`hex`)) {
        self$`hex` <- this_object$`hex`
      }
      if (!is.null(this_object$`name`)) {
        self$`name` <- this_object$`name`
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return Color in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of Color
    #'
    #' @param input_json the JSON input
    #' @return the instance of Color
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`hex` <- this_object$`hex`
      self$`name` <- this_object$`name`
      self
    },

    #' @description
    #' Validate JSON input with respect to Color and throw an exception if invalid
    #'
    #' @param input the JSON input
    validateJSON = function(input) {
      input_json <- jsonlite::fromJSON(input)
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of Color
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
# Color$unlock()
#
## Below is an example to define the print function
# Color$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# Color$lock()

