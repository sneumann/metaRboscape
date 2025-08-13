#' Create a new TaskInfo
#'
#' @description
#' TaskInfo Class
#'
#' @docType class
#' @title TaskInfo
#' @description TaskInfo Class
#' @format An \code{R6Class} generator object
#' @field taskId  character [optional]
#' @field name  character [optional]
#' @field status  character [optional]
#' @field progressValue  numeric [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
TaskInfo <- R6::R6Class(
  "TaskInfo",
  public = list(
    `taskId` = NULL,
    `name` = NULL,
    `status` = NULL,
    `progressValue` = NULL,

    #' @description
    #' Initialize a new TaskInfo class.
    #'
    #' @param taskId taskId
    #' @param name name
    #' @param status status
    #' @param progressValue progressValue
    #' @param ... Other optional arguments.
    initialize = function(`taskId` = NULL, `name` = NULL, `status` = NULL, `progressValue` = NULL, ...) {
      if (!is.null(`taskId`)) {
        if (!(is.character(`taskId`) && length(`taskId`) == 1)) {
          stop(paste("Error! Invalid data for `taskId`. Must be a string:", `taskId`))
        }
        self$`taskId` <- `taskId`
      }
      if (!is.null(`name`)) {
        if (!(is.character(`name`) && length(`name`) == 1)) {
          stop(paste("Error! Invalid data for `name`. Must be a string:", `name`))
        }
        self$`name` <- `name`
      }
      if (!is.null(`status`)) {
        if (!(is.character(`status`) && length(`status`) == 1)) {
          stop(paste("Error! Invalid data for `status`. Must be a string:", `status`))
        }
        self$`status` <- `status`
      }
      if (!is.null(`progressValue`)) {
        if (!(is.numeric(`progressValue`) && length(`progressValue`) == 1)) {
          stop(paste("Error! Invalid data for `progressValue`. Must be a number:", `progressValue`))
        }
        self$`progressValue` <- `progressValue`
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
    #' @return TaskInfo as a base R list.
    #' @examples
    #' # convert array of TaskInfo (x) to a data frame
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
    #' Convert TaskInfo to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      TaskInfoObject <- list()
      if (!is.null(self$`taskId`)) {
        TaskInfoObject[["taskId"]] <-
          self$`taskId`
      }
      if (!is.null(self$`name`)) {
        TaskInfoObject[["name"]] <-
          self$`name`
      }
      if (!is.null(self$`status`)) {
        TaskInfoObject[["status"]] <-
          self$`status`
      }
      if (!is.null(self$`progressValue`)) {
        TaskInfoObject[["progressValue"]] <-
          self$`progressValue`
      }
      return(TaskInfoObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of TaskInfo
    #'
    #' @param input_json the JSON input
    #' @return the instance of TaskInfo
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`taskId`)) {
        self$`taskId` <- this_object$`taskId`
      }
      if (!is.null(this_object$`name`)) {
        self$`name` <- this_object$`name`
      }
      if (!is.null(this_object$`status`)) {
        self$`status` <- this_object$`status`
      }
      if (!is.null(this_object$`progressValue`)) {
        self$`progressValue` <- this_object$`progressValue`
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return TaskInfo in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of TaskInfo
    #'
    #' @param input_json the JSON input
    #' @return the instance of TaskInfo
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`taskId` <- this_object$`taskId`
      self$`name` <- this_object$`name`
      self$`status` <- this_object$`status`
      self$`progressValue` <- this_object$`progressValue`
      self
    },

    #' @description
    #' Validate JSON input with respect to TaskInfo and throw an exception if invalid
    #'
    #' @param input the JSON input
    validateJSON = function(input) {
      input_json <- jsonlite::fromJSON(input)
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of TaskInfo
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
# TaskInfo$unlock()
#
## Below is an example to define the print function
# TaskInfo$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# TaskInfo$lock()

