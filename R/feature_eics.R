#' Create a new FeatureEics
#'
#' @description
#' FeatureEics Class
#'
#' @docType class
#' @title FeatureEics
#' @description FeatureEics Class
#' @format An \code{R6Class} generator object
#' @field featureIon  \link{FeatureIon} [optional]
#' @field eics  list(\link{Chromatogram}) [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
FeatureEics <- R6::R6Class(
  "FeatureEics",
  public = list(
    `featureIon` = NULL,
    `eics` = NULL,

    #' @description
    #' Initialize a new FeatureEics class.
    #'
    #' @param featureIon featureIon
    #' @param eics eics
    #' @param ... Other optional arguments.
    initialize = function(`featureIon` = NULL, `eics` = NULL, ...) {
      if (!is.null(`featureIon`)) {
        stopifnot(R6::is.R6(`featureIon`))
        self$`featureIon` <- `featureIon`
      }
      if (!is.null(`eics`)) {
        stopifnot(is.vector(`eics`), length(`eics`) != 0)
        sapply(`eics`, function(x) stopifnot(R6::is.R6(x)))
        self$`eics` <- `eics`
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
    #' @return FeatureEics as a base R list.
    #' @examples
    #' # convert array of FeatureEics (x) to a data frame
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
    #' Convert FeatureEics to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      FeatureEicsObject <- list()
      if (!is.null(self$`featureIon`)) {
        FeatureEicsObject[["featureIon"]] <-
          self$`featureIon`$toSimpleType()
      }
      if (!is.null(self$`eics`)) {
        FeatureEicsObject[["eics"]] <-
          lapply(self$`eics`, function(x) x$toSimpleType())
      }
      return(FeatureEicsObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of FeatureEics
    #'
    #' @param input_json the JSON input
    #' @return the instance of FeatureEics
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`featureIon`)) {
        `featureion_object` <- FeatureIon$new()
        `featureion_object`$fromJSON(jsonlite::toJSON(this_object$`featureIon`, auto_unbox = TRUE, digits = NA))
        self$`featureIon` <- `featureion_object`
      }
      if (!is.null(this_object$`eics`)) {
        self$`eics` <- ApiClient$new()$deserializeObj(this_object$`eics`, "array[Chromatogram]", loadNamespace("metaRboscape"))
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return FeatureEics in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of FeatureEics
    #'
    #' @param input_json the JSON input
    #' @return the instance of FeatureEics
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`featureIon` <- FeatureIon$new()$fromJSON(jsonlite::toJSON(this_object$`featureIon`, auto_unbox = TRUE, digits = NA))
      self$`eics` <- ApiClient$new()$deserializeObj(this_object$`eics`, "array[Chromatogram]", loadNamespace("metaRboscape"))
      self
    },

    #' @description
    #' Validate JSON input with respect to FeatureEics and throw an exception if invalid
    #'
    #' @param input the JSON input
    validateJSON = function(input) {
      input_json <- jsonlite::fromJSON(input)
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of FeatureEics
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
# FeatureEics$unlock()
#
## Below is an example to define the print function
# FeatureEics$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# FeatureEics$lock()

