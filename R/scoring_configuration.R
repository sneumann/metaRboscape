#' Create a new ScoringConfiguration
#'
#' @description
#' ScoringConfiguration Class
#'
#' @docType class
#' @title ScoringConfiguration
#' @description ScoringConfiguration Class
#' @format An \code{R6Class} generator object
#' @field mzWide  numeric
#' @field mzNarrow  numeric
#' @field mzUnit  character
#' @field rtInSecondsNarrow  numeric [optional]
#' @field rtInSecondsWide  numeric [optional]
#' @field msMsWide  numeric [optional]
#' @field msMsNarrow  numeric [optional]
#' @field ccsWide  numeric [optional]
#' @field ccsNarrow  numeric [optional]
#' @field msigmaNarrow  numeric [optional]
#' @field msigmaWide  numeric [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
ScoringConfiguration <- R6::R6Class(
  "ScoringConfiguration",
  public = list(
    `mzWide` = NULL,
    `mzNarrow` = NULL,
    `mzUnit` = NULL,
    `rtInSecondsNarrow` = NULL,
    `rtInSecondsWide` = NULL,
    `msMsWide` = NULL,
    `msMsNarrow` = NULL,
    `ccsWide` = NULL,
    `ccsNarrow` = NULL,
    `msigmaNarrow` = NULL,
    `msigmaWide` = NULL,

    #' @description
    #' Initialize a new ScoringConfiguration class.
    #'
    #' @param mzWide mzWide
    #' @param mzNarrow mzNarrow
    #' @param mzUnit mzUnit
    #' @param rtInSecondsNarrow rtInSecondsNarrow
    #' @param rtInSecondsWide rtInSecondsWide
    #' @param msMsWide msMsWide
    #' @param msMsNarrow msMsNarrow
    #' @param ccsWide ccsWide
    #' @param ccsNarrow ccsNarrow
    #' @param msigmaNarrow msigmaNarrow
    #' @param msigmaWide msigmaWide
    #' @param ... Other optional arguments.
    initialize = function(`mzWide`, `mzNarrow`, `mzUnit`, `rtInSecondsNarrow` = NULL, `rtInSecondsWide` = NULL, `msMsWide` = NULL, `msMsNarrow` = NULL, `ccsWide` = NULL, `ccsNarrow` = NULL, `msigmaNarrow` = NULL, `msigmaWide` = NULL, ...) {
      if (!missing(`mzWide`)) {
        if (!(is.numeric(`mzWide`) && length(`mzWide`) == 1)) {
          stop(paste("Error! Invalid data for `mzWide`. Must be a number:", `mzWide`))
        }
        self$`mzWide` <- `mzWide`
      }
      if (!missing(`mzNarrow`)) {
        if (!(is.numeric(`mzNarrow`) && length(`mzNarrow`) == 1)) {
          stop(paste("Error! Invalid data for `mzNarrow`. Must be a number:", `mzNarrow`))
        }
        self$`mzNarrow` <- `mzNarrow`
      }
      if (!missing(`mzUnit`)) {
        if (!(`mzUnit` %in% c("DA", "MDA", "PPM"))) {
          stop(paste("Error! \"", `mzUnit`, "\" cannot be assigned to `mzUnit`. Must be \"DA\", \"MDA\", \"PPM\".", sep = ""))
        }
        if (!(is.character(`mzUnit`) && length(`mzUnit`) == 1)) {
          stop(paste("Error! Invalid data for `mzUnit`. Must be a string:", `mzUnit`))
        }
        self$`mzUnit` <- `mzUnit`
      }
      if (!is.null(`rtInSecondsNarrow`)) {
        if (!(is.numeric(`rtInSecondsNarrow`) && length(`rtInSecondsNarrow`) == 1)) {
          stop(paste("Error! Invalid data for `rtInSecondsNarrow`. Must be a number:", `rtInSecondsNarrow`))
        }
        self$`rtInSecondsNarrow` <- `rtInSecondsNarrow`
      }
      if (!is.null(`rtInSecondsWide`)) {
        if (!(is.numeric(`rtInSecondsWide`) && length(`rtInSecondsWide`) == 1)) {
          stop(paste("Error! Invalid data for `rtInSecondsWide`. Must be a number:", `rtInSecondsWide`))
        }
        self$`rtInSecondsWide` <- `rtInSecondsWide`
      }
      if (!is.null(`msMsWide`)) {
        if (!(is.numeric(`msMsWide`) && length(`msMsWide`) == 1)) {
          stop(paste("Error! Invalid data for `msMsWide`. Must be a number:", `msMsWide`))
        }
        self$`msMsWide` <- `msMsWide`
      }
      if (!is.null(`msMsNarrow`)) {
        if (!(is.numeric(`msMsNarrow`) && length(`msMsNarrow`) == 1)) {
          stop(paste("Error! Invalid data for `msMsNarrow`. Must be a number:", `msMsNarrow`))
        }
        self$`msMsNarrow` <- `msMsNarrow`
      }
      if (!is.null(`ccsWide`)) {
        if (!(is.numeric(`ccsWide`) && length(`ccsWide`) == 1)) {
          stop(paste("Error! Invalid data for `ccsWide`. Must be a number:", `ccsWide`))
        }
        self$`ccsWide` <- `ccsWide`
      }
      if (!is.null(`ccsNarrow`)) {
        if (!(is.numeric(`ccsNarrow`) && length(`ccsNarrow`) == 1)) {
          stop(paste("Error! Invalid data for `ccsNarrow`. Must be a number:", `ccsNarrow`))
        }
        self$`ccsNarrow` <- `ccsNarrow`
      }
      if (!is.null(`msigmaNarrow`)) {
        if (!(is.numeric(`msigmaNarrow`) && length(`msigmaNarrow`) == 1)) {
          stop(paste("Error! Invalid data for `msigmaNarrow`. Must be a number:", `msigmaNarrow`))
        }
        self$`msigmaNarrow` <- `msigmaNarrow`
      }
      if (!is.null(`msigmaWide`)) {
        if (!(is.numeric(`msigmaWide`) && length(`msigmaWide`) == 1)) {
          stop(paste("Error! Invalid data for `msigmaWide`. Must be a number:", `msigmaWide`))
        }
        self$`msigmaWide` <- `msigmaWide`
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
    #' @return ScoringConfiguration as a base R list.
    #' @examples
    #' # convert array of ScoringConfiguration (x) to a data frame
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
    #' Convert ScoringConfiguration to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      ScoringConfigurationObject <- list()
      if (!is.null(self$`mzWide`)) {
        ScoringConfigurationObject[["mzWide"]] <-
          self$`mzWide`
      }
      if (!is.null(self$`mzNarrow`)) {
        ScoringConfigurationObject[["mzNarrow"]] <-
          self$`mzNarrow`
      }
      if (!is.null(self$`mzUnit`)) {
        ScoringConfigurationObject[["mzUnit"]] <-
          self$`mzUnit`
      }
      if (!is.null(self$`rtInSecondsNarrow`)) {
        ScoringConfigurationObject[["rtInSecondsNarrow"]] <-
          self$`rtInSecondsNarrow`
      }
      if (!is.null(self$`rtInSecondsWide`)) {
        ScoringConfigurationObject[["rtInSecondsWide"]] <-
          self$`rtInSecondsWide`
      }
      if (!is.null(self$`msMsWide`)) {
        ScoringConfigurationObject[["msMsWide"]] <-
          self$`msMsWide`
      }
      if (!is.null(self$`msMsNarrow`)) {
        ScoringConfigurationObject[["msMsNarrow"]] <-
          self$`msMsNarrow`
      }
      if (!is.null(self$`ccsWide`)) {
        ScoringConfigurationObject[["ccsWide"]] <-
          self$`ccsWide`
      }
      if (!is.null(self$`ccsNarrow`)) {
        ScoringConfigurationObject[["ccsNarrow"]] <-
          self$`ccsNarrow`
      }
      if (!is.null(self$`msigmaNarrow`)) {
        ScoringConfigurationObject[["msigmaNarrow"]] <-
          self$`msigmaNarrow`
      }
      if (!is.null(self$`msigmaWide`)) {
        ScoringConfigurationObject[["msigmaWide"]] <-
          self$`msigmaWide`
      }
      return(ScoringConfigurationObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of ScoringConfiguration
    #'
    #' @param input_json the JSON input
    #' @return the instance of ScoringConfiguration
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`mzWide`)) {
        self$`mzWide` <- this_object$`mzWide`
      }
      if (!is.null(this_object$`mzNarrow`)) {
        self$`mzNarrow` <- this_object$`mzNarrow`
      }
      if (!is.null(this_object$`mzUnit`)) {
        if (!is.null(this_object$`mzUnit`) && !(this_object$`mzUnit` %in% c("DA", "MDA", "PPM"))) {
          stop(paste("Error! \"", this_object$`mzUnit`, "\" cannot be assigned to `mzUnit`. Must be \"DA\", \"MDA\", \"PPM\".", sep = ""))
        }
        self$`mzUnit` <- this_object$`mzUnit`
      }
      if (!is.null(this_object$`rtInSecondsNarrow`)) {
        self$`rtInSecondsNarrow` <- this_object$`rtInSecondsNarrow`
      }
      if (!is.null(this_object$`rtInSecondsWide`)) {
        self$`rtInSecondsWide` <- this_object$`rtInSecondsWide`
      }
      if (!is.null(this_object$`msMsWide`)) {
        self$`msMsWide` <- this_object$`msMsWide`
      }
      if (!is.null(this_object$`msMsNarrow`)) {
        self$`msMsNarrow` <- this_object$`msMsNarrow`
      }
      if (!is.null(this_object$`ccsWide`)) {
        self$`ccsWide` <- this_object$`ccsWide`
      }
      if (!is.null(this_object$`ccsNarrow`)) {
        self$`ccsNarrow` <- this_object$`ccsNarrow`
      }
      if (!is.null(this_object$`msigmaNarrow`)) {
        self$`msigmaNarrow` <- this_object$`msigmaNarrow`
      }
      if (!is.null(this_object$`msigmaWide`)) {
        self$`msigmaWide` <- this_object$`msigmaWide`
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return ScoringConfiguration in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of ScoringConfiguration
    #'
    #' @param input_json the JSON input
    #' @return the instance of ScoringConfiguration
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`mzWide` <- this_object$`mzWide`
      self$`mzNarrow` <- this_object$`mzNarrow`
      if (!is.null(this_object$`mzUnit`) && !(this_object$`mzUnit` %in% c("DA", "MDA", "PPM"))) {
        stop(paste("Error! \"", this_object$`mzUnit`, "\" cannot be assigned to `mzUnit`. Must be \"DA\", \"MDA\", \"PPM\".", sep = ""))
      }
      self$`mzUnit` <- this_object$`mzUnit`
      self$`rtInSecondsNarrow` <- this_object$`rtInSecondsNarrow`
      self$`rtInSecondsWide` <- this_object$`rtInSecondsWide`
      self$`msMsWide` <- this_object$`msMsWide`
      self$`msMsNarrow` <- this_object$`msMsNarrow`
      self$`ccsWide` <- this_object$`ccsWide`
      self$`ccsNarrow` <- this_object$`ccsNarrow`
      self$`msigmaNarrow` <- this_object$`msigmaNarrow`
      self$`msigmaWide` <- this_object$`msigmaWide`
      self
    },

    #' @description
    #' Validate JSON input with respect to ScoringConfiguration and throw an exception if invalid
    #'
    #' @param input the JSON input
    validateJSON = function(input) {
      input_json <- jsonlite::fromJSON(input)
      # check the required field `mzWide`
      if (!is.null(input_json$`mzWide`)) {
        if (!(is.numeric(input_json$`mzWide`) && length(input_json$`mzWide`) == 1)) {
          stop(paste("Error! Invalid data for `mzWide`. Must be a number:", input_json$`mzWide`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for ScoringConfiguration: the required field `mzWide` is missing."))
      }
      # check the required field `mzNarrow`
      if (!is.null(input_json$`mzNarrow`)) {
        if (!(is.numeric(input_json$`mzNarrow`) && length(input_json$`mzNarrow`) == 1)) {
          stop(paste("Error! Invalid data for `mzNarrow`. Must be a number:", input_json$`mzNarrow`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for ScoringConfiguration: the required field `mzNarrow` is missing."))
      }
      # check the required field `mzUnit`
      if (!is.null(input_json$`mzUnit`)) {
        if (!(is.character(input_json$`mzUnit`) && length(input_json$`mzUnit`) == 1)) {
          stop(paste("Error! Invalid data for `mzUnit`. Must be a string:", input_json$`mzUnit`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for ScoringConfiguration: the required field `mzUnit` is missing."))
      }
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of ScoringConfiguration
    toString = function() {
      self$toJSONString()
    },

    #' @description
    #' Return true if the values in all fields are valid.
    #'
    #' @return true if the values in all fields are valid.
    isValid = function() {
      # check if the required `mzWide` is null
      if (is.null(self$`mzWide`)) {
        return(FALSE)
      }

      # check if the required `mzNarrow` is null
      if (is.null(self$`mzNarrow`)) {
        return(FALSE)
      }

      # check if the required `mzUnit` is null
      if (is.null(self$`mzUnit`)) {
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
      # check if the required `mzWide` is null
      if (is.null(self$`mzWide`)) {
        invalid_fields["mzWide"] <- "Non-nullable required field `mzWide` cannot be null."
      }

      # check if the required `mzNarrow` is null
      if (is.null(self$`mzNarrow`)) {
        invalid_fields["mzNarrow"] <- "Non-nullable required field `mzNarrow` cannot be null."
      }

      # check if the required `mzUnit` is null
      if (is.null(self$`mzUnit`)) {
        invalid_fields["mzUnit"] <- "Non-nullable required field `mzUnit` cannot be null."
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
# ScoringConfiguration$unlock()
#
## Below is an example to define the print function
# ScoringConfiguration$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# ScoringConfiguration$lock()

