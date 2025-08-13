#' Create a new WorkflowTaskInfo
#'
#' @description
#' WorkflowTaskInfo Class
#'
#' @docType class
#' @title WorkflowTaskInfo
#' @description WorkflowTaskInfo Class
#' @format An \code{R6Class} generator object
#' @field workflowTaskId  character [optional]
#' @field status  character [optional]
#' @field taskInfos  list(\link{TaskInfo}) [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
WorkflowTaskInfo <- R6::R6Class(
  "WorkflowTaskInfo",
  public = list(
    `workflowTaskId` = NULL,
    `status` = NULL,
    `taskInfos` = NULL,

    #' @description
    #' Initialize a new WorkflowTaskInfo class.
    #'
    #' @param workflowTaskId workflowTaskId
    #' @param status status
    #' @param taskInfos taskInfos
    #' @param ... Other optional arguments.
    initialize = function(`workflowTaskId` = NULL, `status` = NULL, `taskInfos` = NULL, ...) {
      if (!is.null(`workflowTaskId`)) {
        if (!(is.character(`workflowTaskId`) && length(`workflowTaskId`) == 1)) {
          stop(paste("Error! Invalid data for `workflowTaskId`. Must be a string:", `workflowTaskId`))
        }
        self$`workflowTaskId` <- `workflowTaskId`
      }
      if (!is.null(`status`)) {
        if (!(is.character(`status`) && length(`status`) == 1)) {
          stop(paste("Error! Invalid data for `status`. Must be a string:", `status`))
        }
        self$`status` <- `status`
      }
      if (!is.null(`taskInfos`)) {
        stopifnot(is.vector(`taskInfos`), length(`taskInfos`) != 0)
        sapply(`taskInfos`, function(x) stopifnot(R6::is.R6(x)))
        self$`taskInfos` <- `taskInfos`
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
    #' @return WorkflowTaskInfo as a base R list.
    #' @examples
    #' # convert array of WorkflowTaskInfo (x) to a data frame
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
    #' Convert WorkflowTaskInfo to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      WorkflowTaskInfoObject <- list()
      if (!is.null(self$`workflowTaskId`)) {
        WorkflowTaskInfoObject[["workflowTaskId"]] <-
          self$`workflowTaskId`
      }
      if (!is.null(self$`status`)) {
        WorkflowTaskInfoObject[["status"]] <-
          self$`status`
      }
      if (!is.null(self$`taskInfos`)) {
        WorkflowTaskInfoObject[["taskInfos"]] <-
          lapply(self$`taskInfos`, function(x) x$toSimpleType())
      }
      return(WorkflowTaskInfoObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of WorkflowTaskInfo
    #'
    #' @param input_json the JSON input
    #' @return the instance of WorkflowTaskInfo
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`workflowTaskId`)) {
        self$`workflowTaskId` <- this_object$`workflowTaskId`
      }
      if (!is.null(this_object$`status`)) {
        self$`status` <- this_object$`status`
      }
      if (!is.null(this_object$`taskInfos`)) {
        self$`taskInfos` <- ApiClient$new()$deserializeObj(this_object$`taskInfos`, "array[TaskInfo]", loadNamespace("metaRboscape"))
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return WorkflowTaskInfo in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of WorkflowTaskInfo
    #'
    #' @param input_json the JSON input
    #' @return the instance of WorkflowTaskInfo
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`workflowTaskId` <- this_object$`workflowTaskId`
      self$`status` <- this_object$`status`
      self$`taskInfos` <- ApiClient$new()$deserializeObj(this_object$`taskInfos`, "array[TaskInfo]", loadNamespace("metaRboscape"))
      self
    },

    #' @description
    #' Validate JSON input with respect to WorkflowTaskInfo and throw an exception if invalid
    #'
    #' @param input the JSON input
    validateJSON = function(input) {
      input_json <- jsonlite::fromJSON(input)
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of WorkflowTaskInfo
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
# WorkflowTaskInfo$unlock()
#
## Below is an example to define the print function
# WorkflowTaskInfo$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# WorkflowTaskInfo$lock()

