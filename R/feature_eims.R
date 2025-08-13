#' Create a new FeatureEims
#'
#' @description
#' FeatureEims Class
#'
#' @docType class
#' @title FeatureEims
#' @description FeatureEims Class
#' @format An \code{R6Class} generator object
#' @field featureIon  \link{FeatureIon} [optional]
#' @field eims  list(\link{Mobilogram}) [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
FeatureEims <- R6::R6Class(
  "FeatureEims",
  public = list(
    `featureIon` = NULL,
    `eims` = NULL,

    #' @description
    #' Initialize a new FeatureEims class.
    #'
    #' @param featureIon featureIon
    #' @param eims eims
    #' @param ... Other optional arguments.
    initialize = function(`featureIon` = NULL, `eims` = NULL, ...) {
      if (!is.null(`featureIon`)) {
        stopifnot(R6::is.R6(`featureIon`))
        self$`featureIon` <- `featureIon`
      }
      if (!is.null(`eims`)) {
        stopifnot(is.vector(`eims`), length(`eims`) != 0)
        sapply(`eims`, function(x) stopifnot(R6::is.R6(x)))
        self$`eims` <- `eims`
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
    #' @return FeatureEims as a base R list.
    #' @examples
    #' # convert array of FeatureEims (x) to a data frame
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
    #' Convert FeatureEims to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      FeatureEimsObject <- list()
      if (!is.null(self$`featureIon`)) {
        FeatureEimsObject[["featureIon"]] <-
          self$`featureIon`$toSimpleType()
      }
      if (!is.null(self$`eims`)) {
        FeatureEimsObject[["eims"]] <-
          lapply(self$`eims`, function(x) x$toSimpleType())
      }
      return(FeatureEimsObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of FeatureEims
    #'
    #' @param input_json the JSON input
    #' @return the instance of FeatureEims
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`featureIon`)) {
        `featureion_object` <- FeatureIon$new()
        `featureion_object`$fromJSON(jsonlite::toJSON(this_object$`featureIon`, auto_unbox = TRUE, digits = NA))
        self$`featureIon` <- `featureion_object`
      }
      if (!is.null(this_object$`eims`)) {
        self$`eims` <- ApiClient$new()$deserializeObj(this_object$`eims`, "array[Mobilogram]", loadNamespace("metaRboscape"))
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return FeatureEims in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of FeatureEims
    #'
    #' @param input_json the JSON input
    #' @return the instance of FeatureEims
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`featureIon` <- FeatureIon$new()$fromJSON(jsonlite::toJSON(this_object$`featureIon`, auto_unbox = TRUE, digits = NA))
      self$`eims` <- ApiClient$new()$deserializeObj(this_object$`eims`, "array[Mobilogram]", loadNamespace("metaRboscape"))
      self
    },

    #' @description
    #' Validate JSON input with respect to FeatureEims and throw an exception if invalid
    #'
    #' @param input the JSON input
    validateJSON = function(input) {
      input_json <- jsonlite::fromJSON(input)
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of FeatureEims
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
# FeatureEims$unlock()
#
## Below is an example to define the print function
# FeatureEims$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# FeatureEims$lock()

