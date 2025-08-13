# ProjectsApi

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**CreateProject**](ProjectsApi.md#CreateProject) | **POST** /projects/create | Create a new project
[**GetTaskStatus**](ProjectsApi.md#GetTaskStatus) | **GET** /projects/taskstatus | Get Task Status
[**ListAllProjects**](ProjectsApi.md#ListAllProjects) | **GET** /projects/list | List All Projects
[**RetrieveProject**](ProjectsApi.md#RetrieveProject) | **GET** /projects/{projectId} | Retrieve Project
[**RetrieveProjectInfo**](ProjectsApi.md#RetrieveProjectInfo) | **GET** /projects/info/{projectId} | Retrieve Project Info


# **CreateProject**
> ProjectTaskSummary CreateProject(body)

Create a new project

This operation initiates the creation of a project by processing the provided project YAML. This YAML should define the project's structure, including details about experiments and feature tables.

### Example
```R
library(metaRboscape)

# Create a new project
#
# prepare function argument(s)
var_body <- "body_example" # character | The YAML file that defines the structure and details of the project, including one experiment and one Feature Table.

api_instance <- ProjectsApi$new()
# to save the result into a file, simply add the optional `data_file` parameter, e.g.
# result <- api_instance$CreateProject(var_bodydata_file = "result.txt")
result <- api_instance$CreateProject(var_body)
dput(result)
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **body** | **character**| The YAML file that defines the structure and details of the project, including one experiment and one Feature Table. | 

### Return type

[**ProjectTaskSummary**](ProjectTaskSummary.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: text/plain
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **202** | Project successfully initiated. The response will include details (names and identifiers) about the created project, associated experiments, feature tables, and the ID of the started task. |  -  |
| **500** | Internal server error. This can be due to invalid YAML structure, server misconfiguration, or other unexpected issues. |  -  |

# **GetTaskStatus**
> WorkflowTaskInfo GetTaskStatus(workflow_task_id)

Get Task Status

This endpoint provides the current status of a project task. Clients are advised to poll this endpoint every minute until the task status reaches 'done', 'canceled' or 'failed'.

### Example
```R
library(metaRboscape)

# Get Task Status
#
# prepare function argument(s)
var_workflow_task_id <- "workflow_task_id_example" # character | ID of the project task to retrieve its status.

api_instance <- ProjectsApi$new()
# to save the result into a file, simply add the optional `data_file` parameter, e.g.
# result <- api_instance$GetTaskStatus(var_workflow_task_iddata_file = "result.txt")
result <- api_instance$GetTaskStatus(var_workflow_task_id)
dput(result)
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **workflow_task_id** | **character**| ID of the project task to retrieve its status. | 

### Return type

[**WorkflowTaskInfo**](WorkflowTaskInfo.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **202** | The task is still in processing. The response includes the name and ID of the ongoing task. |  -  |
| **200** | The task has completed, either successfully or with errors. The response includes the name and ID of the completed task. |  -  |
| **500** | An internal server error occurred. |  -  |

# **ListAllProjects**
> array[Project] ListAllProjects()

List All Projects

This operation retrieves a list of all projects.

### Example
```R
library(metaRboscape)

# List All Projects
#

api_instance <- ProjectsApi$new()
# to save the result into a file, simply add the optional `data_file` parameter, e.g.
# result <- api_instance$ListAllProjects(data_file = "result.txt")
result <- api_instance$ListAllProjects()
dput(result)
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**array[Project]**](Project.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Successful operation, the list of all projects is retrieved. |  -  |
| **500** | An internal server error occurred. Returns an &#39;ErrorResponse&#39; object with details about the error. |  -  |

# **RetrieveProject**
> Project RetrieveProject(project_id)

Retrieve Project

This operation retrieves a project identified by the 'projectId' path parameter.

### Example
```R
library(metaRboscape)

# Retrieve Project
#
# prepare function argument(s)
var_project_id <- "project_id_example" # character | The unique identifier of the project to be retrieved.

api_instance <- ProjectsApi$new()
# to save the result into a file, simply add the optional `data_file` parameter, e.g.
# result <- api_instance$RetrieveProject(var_project_iddata_file = "result.txt")
result <- api_instance$RetrieveProject(var_project_id)
dput(result)
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **project_id** | **character**| The unique identifier of the project to be retrieved. | 

### Return type

[**Project**](Project.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Successful operation, the project is retrieved. |  -  |
| **500** | An internal server error occurred. Returns an &#39;ErrorResponse&#39; object with details about the error. |  -  |

# **RetrieveProjectInfo**
> ProjectInfo RetrieveProjectInfo(project_id)

Retrieve Project Info

This operation retrieves information about a project identified by the 'projectId' path parameter.

### Example
```R
library(metaRboscape)

# Retrieve Project Info
#
# prepare function argument(s)
var_project_id <- "project_id_example" # character | The unique identifier of the project for which the information is to be retrieved.

api_instance <- ProjectsApi$new()
# to save the result into a file, simply add the optional `data_file` parameter, e.g.
# result <- api_instance$RetrieveProjectInfo(var_project_iddata_file = "result.txt")
result <- api_instance$RetrieveProjectInfo(var_project_id)
dput(result)
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **project_id** | **character**| The unique identifier of the project for which the information is to be retrieved. | 

### Return type

[**ProjectInfo**](ProjectInfo.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Successful operation, the project information is retrieved. |  -  |
| **500** | An internal server error occurred. Returns an &#39;ErrorResponse&#39; object with details about the error. |  -  |

