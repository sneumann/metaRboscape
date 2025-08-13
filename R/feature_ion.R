#' Create a new FeatureIon
#'
#' @description
#' FeatureIon Class
#'
#' @docType class
#' @title FeatureIon
#' @description FeatureIon Class
#' @format An \code{R6Class} generator object
#' @field ionNotation  character [optional]
#' @field mz  numeric [optional]
#' @field ccs  numeric [optional]
#' @field id  character [optional]
#' @field mainIon  character [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
FeatureIon <- R6::R6Class(
  "FeatureIon",
  public = list(
    `ionNotation` = NULL,
    `mz` = NULL,
    `ccs` = NULL,
    `id` = NULL,
    `mainIon` = NULL,

    #' @description
    #' Initialize a new FeatureIon class.
    #'
    #' @param ionNotation ionNotation
    #' @param mz mz
    #' @param ccs ccs
    #' @param id id
    #' @param mainIon mainIon
    #' @param ... Other optional arguments.
    initialize = function(`ionNotation` = NULL, `mz` = NULL, `ccs` = NULL, `id` = NULL, `mainIon` = NULL, ...) {
      if (!is.null(`ionNotation`)) {
        if (!(is.character(`ionNotation`) && length(`ionNotation`) == 1)) {
          stop(paste("Error! Invalid data for `ionNotation`. Must be a string:", `ionNotation`))
        }
        self$`ionNotation` <- `ionNotation`
      }
      if (!is.null(`mz`)) {
        if (!(is.numeric(`mz`) && length(`mz`) == 1)) {
          stop(paste("Error! Invalid data for `mz`. Must be a number:", `mz`))
        }
        self$`mz` <- `mz`
      }
      if (!is.null(`ccs`)) {
        if (!(is.numeric(`ccs`) && length(`ccs`) == 1)) {
          stop(paste("Error! Invalid data for `ccs`. Must be a number:", `ccs`))
        }
        self$`ccs` <- `ccs`
      }
      if (!is.null(`id`)) {
        if (!(is.character(`id`) && length(`id`) == 1)) {
          stop(paste("Error! Invalid data for `id`. Must be a string:", `id`))
        }
        self$`id` <- `id`
      }
      if (!is.null(`mainIon`)) {
        if (!(is.logical(`mainIon`) && length(`mainIon`) == 1)) {
          stop(paste("Error! Invalid data for `mainIon`. Must be a boolean:", `mainIon`))
        }
        self$`mainIon` <- `mainIon`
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
    #' @return FeatureIon as a base R list.
    #' @examples
    #' # convert array of FeatureIon (x) to a data frame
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
    #' Convert FeatureIon to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      FeatureIonObject <- list()
      if (!is.null(self$`ionNotation`)) {
        FeatureIonObject[["ionNotation"]] <-
          self$`ionNotation`
      }
      if (!is.null(self$`mz`)) {
        FeatureIonObject[["mz"]] <-
          self$`mz`
      }
      if (!is.null(self$`ccs`)) {
        FeatureIonObject[["ccs"]] <-
          self$`ccs`
      }
      if (!is.null(self$`id`)) {
        FeatureIonObject[["id"]] <-
          self$`id`
      }
      if (!is.null(self$`mainIon`)) {
        FeatureIonObject[["mainIon"]] <-
          self$`mainIon`
      }
      return(FeatureIonObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of FeatureIon
    #'
    #' @param input_json the JSON input
    #' @return the instance of FeatureIon
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`ionNotation`)) {
        self$`ionNotation` <- this_object$`ionNotation`
      }
      if (!is.null(this_object$`mz`)) {
        self$`mz` <- this_object$`mz`
      }
      if (!is.null(this_object$`ccs`)) {
        self$`ccs` <- this_object$`ccs`
      }
      if (!is.null(this_object$`id`)) {
        self$`id` <- this_object$`id`
      }
      if (!is.null(this_object$`mainIon`)) {
        self$`mainIon` <- this_object$`mainIon`
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return FeatureIon in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of FeatureIon
    #'
    #' @param input_json the JSON input
    #' @return the instance of FeatureIon
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`ionNotation` <- this_object$`ionNotation`
      self$`mz` <- this_object$`mz`
      self$`ccs` <- this_object$`ccs`
      self$`id` <- this_object$`id`
      self$`mainIon` <- this_object$`mainIon`
      self
    },

    #' @description
    #' Validate JSON input with respect to FeatureIon and throw an exception if invalid
    #'
    #' @param input the JSON input
    validateJSON = function(input) {
      input_json <- jsonlite::fromJSON(input)
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of FeatureIon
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
# FeatureIon$unlock()
#
## Below is an example to define the print function
# FeatureIon$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# FeatureIon$lock()

