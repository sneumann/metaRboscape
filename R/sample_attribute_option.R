#' Create a new SampleAttributeOption
#'
#' @description
#' SampleAttributeOption Class
#'
#' @docType class
#' @title SampleAttributeOption
#' @description SampleAttributeOption Class
#' @format An \code{R6Class} generator object
#' @field name  character [optional]
#' @field color  \link{Color} [optional]
#' @field symbol  character [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
SampleAttributeOption <- R6::R6Class(
  "SampleAttributeOption",
  public = list(
    `name` = NULL,
    `color` = NULL,
    `symbol` = NULL,

    #' @description
    #' Initialize a new SampleAttributeOption class.
    #'
    #' @param name name
    #' @param color color
    #' @param symbol symbol
    #' @param ... Other optional arguments.
    initialize = function(`name` = NULL, `color` = NULL, `symbol` = NULL, ...) {
      if (!is.null(`name`)) {
        if (!(is.character(`name`) && length(`name`) == 1)) {
          stop(paste("Error! Invalid data for `name`. Must be a string:", `name`))
        }
        self$`name` <- `name`
      }
      if (!is.null(`color`)) {
        stopifnot(R6::is.R6(`color`))
        self$`color` <- `color`
      }
      if (!is.null(`symbol`)) {
        if (!(`symbol` %in% c("CIRCLE", "TRIANGLE", "CROSS", "PLUS", "RHOMBUS", "TRIANGLE_DOWN", "QUADRAT"))) {
          stop(paste("Error! \"", `symbol`, "\" cannot be assigned to `symbol`. Must be \"CIRCLE\", \"TRIANGLE\", \"CROSS\", \"PLUS\", \"RHOMBUS\", \"TRIANGLE_DOWN\", \"QUADRAT\".", sep = ""))
        }
        if (!(is.character(`symbol`) && length(`symbol`) == 1)) {
          stop(paste("Error! Invalid data for `symbol`. Must be a string:", `symbol`))
        }
        self$`symbol` <- `symbol`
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
    #' @return SampleAttributeOption as a base R list.
    #' @examples
    #' # convert array of SampleAttributeOption (x) to a data frame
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
    #' Convert SampleAttributeOption to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      SampleAttributeOptionObject <- list()
      if (!is.null(self$`name`)) {
        SampleAttributeOptionObject[["name"]] <-
          self$`name`
      }
      if (!is.null(self$`color`)) {
        SampleAttributeOptionObject[["color"]] <-
          self$`color`$toSimpleType()
      }
      if (!is.null(self$`symbol`)) {
        SampleAttributeOptionObject[["symbol"]] <-
          self$`symbol`
      }
      return(SampleAttributeOptionObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of SampleAttributeOption
    #'
    #' @param input_json the JSON input
    #' @return the instance of SampleAttributeOption
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`name`)) {
        self$`name` <- this_object$`name`
      }
      if (!is.null(this_object$`color`)) {
        `color_object` <- Color$new()
        `color_object`$fromJSON(jsonlite::toJSON(this_object$`color`, auto_unbox = TRUE, digits = NA))
        self$`color` <- `color_object`
      }
      if (!is.null(this_object$`symbol`)) {
        if (!is.null(this_object$`symbol`) && !(this_object$`symbol` %in% c("CIRCLE", "TRIANGLE", "CROSS", "PLUS", "RHOMBUS", "TRIANGLE_DOWN", "QUADRAT"))) {
          stop(paste("Error! \"", this_object$`symbol`, "\" cannot be assigned to `symbol`. Must be \"CIRCLE\", \"TRIANGLE\", \"CROSS\", \"PLUS\", \"RHOMBUS\", \"TRIANGLE_DOWN\", \"QUADRAT\".", sep = ""))
        }
        self$`symbol` <- this_object$`symbol`
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return SampleAttributeOption in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of SampleAttributeOption
    #'
    #' @param input_json the JSON input
    #' @return the instance of SampleAttributeOption
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`name` <- this_object$`name`
      self$`color` <- Color$new()$fromJSON(jsonlite::toJSON(this_object$`color`, auto_unbox = TRUE, digits = NA))
      if (!is.null(this_object$`symbol`) && !(this_object$`symbol` %in% c("CIRCLE", "TRIANGLE", "CROSS", "PLUS", "RHOMBUS", "TRIANGLE_DOWN", "QUADRAT"))) {
        stop(paste("Error! \"", this_object$`symbol`, "\" cannot be assigned to `symbol`. Must be \"CIRCLE\", \"TRIANGLE\", \"CROSS\", \"PLUS\", \"RHOMBUS\", \"TRIANGLE_DOWN\", \"QUADRAT\".", sep = ""))
      }
      self$`symbol` <- this_object$`symbol`
      self
    },

    #' @description
    #' Validate JSON input with respect to SampleAttributeOption and throw an exception if invalid
    #'
    #' @param input the JSON input
    validateJSON = function(input) {
      input_json <- jsonlite::fromJSON(input)
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of SampleAttributeOption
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
# SampleAttributeOption$unlock()
#
## Below is an example to define the print function
# SampleAttributeOption$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# SampleAttributeOption$lock()

