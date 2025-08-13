#' Create a new ProjectTaskSummary
#'
#' @description
#' ProjectTaskSummary Class
#'
#' @docType class
#' @title ProjectTaskSummary
#' @description ProjectTaskSummary Class
#' @format An \code{R6Class} generator object
#' @field project  \link{Project} [optional]
#' @field workflowTaskId  character [optional]
#' @field taskId  character [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
ProjectTaskSummary <- R6::R6Class(
  "ProjectTaskSummary",
  public = list(
    `project` = NULL,
    `workflowTaskId` = NULL,
    `taskId` = NULL,

    #' @description
    #' Initialize a new ProjectTaskSummary class.
    #'
    #' @param project project
    #' @param workflowTaskId workflowTaskId
    #' @param taskId taskId
    #' @param ... Other optional arguments.
    initialize = function(`project` = NULL, `workflowTaskId` = NULL, `taskId` = NULL, ...) {
      if (!is.null(`project`)) {
        stopifnot(R6::is.R6(`project`))
        self$`project` <- `project`
      }
      if (!is.null(`workflowTaskId`)) {
        if (!(is.character(`workflowTaskId`) && length(`workflowTaskId`) == 1)) {
          stop(paste("Error! Invalid data for `workflowTaskId`. Must be a string:", `workflowTaskId`))
        }
        self$`workflowTaskId` <- `workflowTaskId`
      }
      if (!is.null(`taskId`)) {
        if (!(is.character(`taskId`) && length(`taskId`) == 1)) {
          stop(paste("Error! Invalid data for `taskId`. Must be a string:", `taskId`))
        }
        self$`taskId` <- `taskId`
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
    #' @return ProjectTaskSummary as a base R list.
    #' @examples
    #' # convert array of ProjectTaskSummary (x) to a data frame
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
    #' Convert ProjectTaskSummary to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      ProjectTaskSummaryObject <- list()
      if (!is.null(self$`project`)) {
        ProjectTaskSummaryObject[["project"]] <-
          self$`project`$toSimpleType()
      }
      if (!is.null(self$`workflowTaskId`)) {
        ProjectTaskSummaryObject[["workflowTaskId"]] <-
          self$`workflowTaskId`
      }
      if (!is.null(self$`taskId`)) {
        ProjectTaskSummaryObject[["taskId"]] <-
          self$`taskId`
      }
      return(ProjectTaskSummaryObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of ProjectTaskSummary
    #'
    #' @param input_json the JSON input
    #' @return the instance of ProjectTaskSummary
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`project`)) {
        `project_object` <- Project$new()
        `project_object`$fromJSON(jsonlite::toJSON(this_object$`project`, auto_unbox = TRUE, digits = NA))
        self$`project` <- `project_object`
      }
      if (!is.null(this_object$`workflowTaskId`)) {
        self$`workflowTaskId` <- this_object$`workflowTaskId`
      }
      if (!is.null(this_object$`taskId`)) {
        self$`taskId` <- this_object$`taskId`
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return ProjectTaskSummary in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of ProjectTaskSummary
    #'
    #' @param input_json the JSON input
    #' @return the instance of ProjectTaskSummary
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`project` <- Project$new()$fromJSON(jsonlite::toJSON(this_object$`project`, auto_unbox = TRUE, digits = NA))
      self$`workflowTaskId` <- this_object$`workflowTaskId`
      self$`taskId` <- this_object$`taskId`
      self
    },

    #' @description
    #' Validate JSON input with respect to ProjectTaskSummary and throw an exception if invalid
    #'
    #' @param input the JSON input
    validateJSON = function(input) {
      input_json <- jsonlite::fromJSON(input)
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of ProjectTaskSummary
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
# ProjectTaskSummary$unlock()
#
## Below is an example to define the print function
# ProjectTaskSummary$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# ProjectTaskSummary$lock()

