#' Create a new Structure
#'
#' @description
#' Structure Class
#'
#' @docType class
#' @title Structure
#' @description Structure Class
#' @format An \code{R6Class} generator object
#' @field type  character
#' @field representation  character
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
Structure <- R6::R6Class(
  "Structure",
  public = list(
    `type` = NULL,
    `representation` = NULL,

    #' @description
    #' Initialize a new Structure class.
    #'
    #' @param type type
    #' @param representation representation
    #' @param ... Other optional arguments.
    initialize = function(`type`, `representation`, ...) {
      if (!missing(`type`)) {
        if (!(`type` %in% c("SMILES", "INCHI", "MOL"))) {
          stop(paste("Error! \"", `type`, "\" cannot be assigned to `type`. Must be \"SMILES\", \"INCHI\", \"MOL\".", sep = ""))
        }
        if (!(is.character(`type`) && length(`type`) == 1)) {
          stop(paste("Error! Invalid data for `type`. Must be a string:", `type`))
        }
        self$`type` <- `type`
      }
      if (!missing(`representation`)) {
        if (!(is.character(`representation`) && length(`representation`) == 1)) {
          stop(paste("Error! Invalid data for `representation`. Must be a string:", `representation`))
        }
        self$`representation` <- `representation`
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
    #' @return Structure as a base R list.
    #' @examples
    #' # convert array of Structure (x) to a data frame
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
    #' Convert Structure to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      StructureObject <- list()
      if (!is.null(self$`type`)) {
        StructureObject[["type"]] <-
          self$`type`
      }
      if (!is.null(self$`representation`)) {
        StructureObject[["representation"]] <-
          self$`representation`
      }
      return(StructureObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of Structure
    #'
    #' @param input_json the JSON input
    #' @return the instance of Structure
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`type`)) {
        if (!is.null(this_object$`type`) && !(this_object$`type` %in% c("SMILES", "INCHI", "MOL"))) {
          stop(paste("Error! \"", this_object$`type`, "\" cannot be assigned to `type`. Must be \"SMILES\", \"INCHI\", \"MOL\".", sep = ""))
        }
        self$`type` <- this_object$`type`
      }
      if (!is.null(this_object$`representation`)) {
        self$`representation` <- this_object$`representation`
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return Structure in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of Structure
    #'
    #' @param input_json the JSON input
    #' @return the instance of Structure
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`type`) && !(this_object$`type` %in% c("SMILES", "INCHI", "MOL"))) {
        stop(paste("Error! \"", this_object$`type`, "\" cannot be assigned to `type`. Must be \"SMILES\", \"INCHI\", \"MOL\".", sep = ""))
      }
      self$`type` <- this_object$`type`
      self$`representation` <- this_object$`representation`
      self
    },

    #' @description
    #' Validate JSON input with respect to Structure and throw an exception if invalid
    #'
    #' @param input the JSON input
    validateJSON = function(input) {
      input_json <- jsonlite::fromJSON(input)
      # check the required field `type`
      if (!is.null(input_json$`type`)) {
        if (!(is.character(input_json$`type`) && length(input_json$`type`) == 1)) {
          stop(paste("Error! Invalid data for `type`. Must be a string:", input_json$`type`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for Structure: the required field `type` is missing."))
      }
      # check the required field `representation`
      if (!is.null(input_json$`representation`)) {
        if (!(is.character(input_json$`representation`) && length(input_json$`representation`) == 1)) {
          stop(paste("Error! Invalid data for `representation`. Must be a string:", input_json$`representation`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for Structure: the required field `representation` is missing."))
      }
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of Structure
    toString = function() {
      self$toJSONString()
    },

    #' @description
    #' Return true if the values in all fields are valid.
    #'
    #' @return true if the values in all fields are valid.
    isValid = function() {
      # check if the required `type` is null
      if (is.null(self$`type`)) {
        return(FALSE)
      }

      # check if the required `representation` is null
      if (is.null(self$`representation`)) {
        return(FALSE)
      }

      TRUE
    },

    #' @description
    #' Return a list of invalid fields (if any).
    #'
    #' @return A list of invalid fields (if any).
    getInvalidFields = function() {
      invalid_fields <- list()
      # check if the required `type` is null
      if (is.null(self$`type`)) {
        invalid_fields["type"] <- "Non-nullable required field `type` cannot be null."
      }

      # check if the required `representation` is null
      if (is.null(self$`representation`)) {
        invalid_fields["representation"] <- "Non-nullable required field `representation` cannot be null."
      }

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
# Structure$unlock()
#
## Below is an example to define the print function
# Structure$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# Structure$lock()

