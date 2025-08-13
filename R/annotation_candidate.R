#' Create a new AnnotationCandidate
#'
#' @description
#' AnnotationCandidate Class
#'
#' @docType class
#' @title AnnotationCandidate
#' @description AnnotationCandidate Class
#' @format An \code{R6Class} generator object
#' @field name  character
#' @field annotationConfigurationId  character
#' @field molecularFormula  character
#' @field structure  \link{Structure} [optional]
#' @field rtDevInSeconds  numeric [optional]
#' @field msMsScore  numeric [optional]
#' @field ccsDevInPerc  numeric [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
AnnotationCandidate <- R6::R6Class(
  "AnnotationCandidate",
  public = list(
    `name` = NULL,
    `annotationConfigurationId` = NULL,
    `molecularFormula` = NULL,
    `structure` = NULL,
    `rtDevInSeconds` = NULL,
    `msMsScore` = NULL,
    `ccsDevInPerc` = NULL,

    #' @description
    #' Initialize a new AnnotationCandidate class.
    #'
    #' @param name name
    #' @param annotationConfigurationId annotationConfigurationId
    #' @param molecularFormula molecularFormula
    #' @param structure structure
    #' @param rtDevInSeconds rtDevInSeconds
    #' @param msMsScore msMsScore
    #' @param ccsDevInPerc ccsDevInPerc
    #' @param ... Other optional arguments.
    initialize = function(`name`, `annotationConfigurationId`, `molecularFormula`, `structure` = NULL, `rtDevInSeconds` = NULL, `msMsScore` = NULL, `ccsDevInPerc` = NULL, ...) {
      if (!missing(`name`)) {
        if (!(is.character(`name`) && length(`name`) == 1)) {
          stop(paste("Error! Invalid data for `name`. Must be a string:", `name`))
        }
        self$`name` <- `name`
      }
      if (!missing(`annotationConfigurationId`)) {
        if (!(is.character(`annotationConfigurationId`) && length(`annotationConfigurationId`) == 1)) {
          stop(paste("Error! Invalid data for `annotationConfigurationId`. Must be a string:", `annotationConfigurationId`))
        }
        self$`annotationConfigurationId` <- `annotationConfigurationId`
      }
      if (!missing(`molecularFormula`)) {
        if (!(is.character(`molecularFormula`) && length(`molecularFormula`) == 1)) {
          stop(paste("Error! Invalid data for `molecularFormula`. Must be a string:", `molecularFormula`))
        }
        self$`molecularFormula` <- `molecularFormula`
      }
      if (!is.null(`structure`)) {
        stopifnot(R6::is.R6(`structure`))
        self$`structure` <- `structure`
      }
      if (!is.null(`rtDevInSeconds`)) {
        if (!(is.numeric(`rtDevInSeconds`) && length(`rtDevInSeconds`) == 1)) {
          stop(paste("Error! Invalid data for `rtDevInSeconds`. Must be a number:", `rtDevInSeconds`))
        }
        self$`rtDevInSeconds` <- `rtDevInSeconds`
      }
      if (!is.null(`msMsScore`)) {
        if (!(is.numeric(`msMsScore`) && length(`msMsScore`) == 1)) {
          stop(paste("Error! Invalid data for `msMsScore`. Must be a number:", `msMsScore`))
        }
        self$`msMsScore` <- `msMsScore`
      }
      if (!is.null(`ccsDevInPerc`)) {
        if (!(is.numeric(`ccsDevInPerc`) && length(`ccsDevInPerc`) == 1)) {
          stop(paste("Error! Invalid data for `ccsDevInPerc`. Must be a number:", `ccsDevInPerc`))
        }
        self$`ccsDevInPerc` <- `ccsDevInPerc`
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
    #' @return AnnotationCandidate as a base R list.
    #' @examples
    #' # convert array of AnnotationCandidate (x) to a data frame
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
    #' Convert AnnotationCandidate to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      AnnotationCandidateObject <- list()
      if (!is.null(self$`name`)) {
        AnnotationCandidateObject[["name"]] <-
          self$`name`
      }
      if (!is.null(self$`annotationConfigurationId`)) {
        AnnotationCandidateObject[["annotationConfigurationId"]] <-
          self$`annotationConfigurationId`
      }
      if (!is.null(self$`molecularFormula`)) {
        AnnotationCandidateObject[["molecularFormula"]] <-
          self$`molecularFormula`
      }
      if (!is.null(self$`structure`)) {
        AnnotationCandidateObject[["structure"]] <-
          self$`structure`$toSimpleType()
      }
      if (!is.null(self$`rtDevInSeconds`)) {
        AnnotationCandidateObject[["rtDevInSeconds"]] <-
          self$`rtDevInSeconds`
      }
      if (!is.null(self$`msMsScore`)) {
        AnnotationCandidateObject[["msMsScore"]] <-
          self$`msMsScore`
      }
      if (!is.null(self$`ccsDevInPerc`)) {
        AnnotationCandidateObject[["ccsDevInPerc"]] <-
          self$`ccsDevInPerc`
      }
      return(AnnotationCandidateObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of AnnotationCandidate
    #'
    #' @param input_json the JSON input
    #' @return the instance of AnnotationCandidate
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`name`)) {
        self$`name` <- this_object$`name`
      }
      if (!is.null(this_object$`annotationConfigurationId`)) {
        self$`annotationConfigurationId` <- this_object$`annotationConfigurationId`
      }
      if (!is.null(this_object$`molecularFormula`)) {
        self$`molecularFormula` <- this_object$`molecularFormula`
      }
      if (!is.null(this_object$`structure`)) {
        `structure_object` <- Structure$new()
        `structure_object`$fromJSON(jsonlite::toJSON(this_object$`structure`, auto_unbox = TRUE, digits = NA))
        self$`structure` <- `structure_object`
      }
      if (!is.null(this_object$`rtDevInSeconds`)) {
        self$`rtDevInSeconds` <- this_object$`rtDevInSeconds`
      }
      if (!is.null(this_object$`msMsScore`)) {
        self$`msMsScore` <- this_object$`msMsScore`
      }
      if (!is.null(this_object$`ccsDevInPerc`)) {
        self$`ccsDevInPerc` <- this_object$`ccsDevInPerc`
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return AnnotationCandidate in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of AnnotationCandidate
    #'
    #' @param input_json the JSON input
    #' @return the instance of AnnotationCandidate
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`name` <- this_object$`name`
      self$`annotationConfigurationId` <- this_object$`annotationConfigurationId`
      self$`molecularFormula` <- this_object$`molecularFormula`
      self$`structure` <- Structure$new()$fromJSON(jsonlite::toJSON(this_object$`structure`, auto_unbox = TRUE, digits = NA))
      self$`rtDevInSeconds` <- this_object$`rtDevInSeconds`
      self$`msMsScore` <- this_object$`msMsScore`
      self$`ccsDevInPerc` <- this_object$`ccsDevInPerc`
      self
    },

    #' @description
    #' Validate JSON input with respect to AnnotationCandidate and throw an exception if invalid
    #'
    #' @param input the JSON input
    validateJSON = function(input) {
      input_json <- jsonlite::fromJSON(input)
      # check the required field `name`
      if (!is.null(input_json$`name`)) {
        if (!(is.character(input_json$`name`) && length(input_json$`name`) == 1)) {
          stop(paste("Error! Invalid data for `name`. Must be a string:", input_json$`name`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for AnnotationCandidate: the required field `name` is missing."))
      }
      # check the required field `annotationConfigurationId`
      if (!is.null(input_json$`annotationConfigurationId`)) {
        if (!(is.character(input_json$`annotationConfigurationId`) && length(input_json$`annotationConfigurationId`) == 1)) {
          stop(paste("Error! Invalid data for `annotationConfigurationId`. Must be a string:", input_json$`annotationConfigurationId`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for AnnotationCandidate: the required field `annotationConfigurationId` is missing."))
      }
      # check the required field `molecularFormula`
      if (!is.null(input_json$`molecularFormula`)) {
        if (!(is.character(input_json$`molecularFormula`) && length(input_json$`molecularFormula`) == 1)) {
          stop(paste("Error! Invalid data for `molecularFormula`. Must be a string:", input_json$`molecularFormula`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for AnnotationCandidate: the required field `molecularFormula` is missing."))
      }
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of AnnotationCandidate
    toString = function() {
      self$toJSONString()
    },

    #' @description
    #' Return true if the values in all fields are valid.
    #'
    #' @return true if the values in all fields are valid.
    isValid = function() {
      # check if the required `name` is null
      if (is.null(self$`name`)) {
        return(FALSE)
      }

      # check if the required `annotationConfigurationId` is null
      if (is.null(self$`annotationConfigurationId`)) {
        return(FALSE)
      }

      # check if the required `molecularFormula` is null
      if (is.null(self$`molecularFormula`)) {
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
      # check if the required `name` is null
      if (is.null(self$`name`)) {
        invalid_fields["name"] <- "Non-nullable required field `name` cannot be null."
      }

      # check if the required `annotationConfigurationId` is null
      if (is.null(self$`annotationConfigurationId`)) {
        invalid_fields["annotationConfigurationId"] <- "Non-nullable required field `annotationConfigurationId` cannot be null."
      }

      # check if the required `molecularFormula` is null
      if (is.null(self$`molecularFormula`)) {
        invalid_fields["molecularFormula"] <- "Non-nullable required field `molecularFormula` cannot be null."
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
# AnnotationCandidate$unlock()
#
## Below is an example to define the print function
# AnnotationCandidate$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# AnnotationCandidate$lock()

