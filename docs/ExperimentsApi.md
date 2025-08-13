# ExperimentsApi

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**CreateExperiment**](ExperimentsApi.md#CreateExperiment) | **POST** /experiments/create | Create a new experiment


# **CreateExperiment**
> ProjectTaskSummary CreateExperiment(body)

Create a new experiment

This operation initiates the creation of an experiment by processing the provided project YAML. This YAML should define the project id and details about the experiment and feature table to be created.

### Example
```R
library(metaRboscape)

# Create a new experiment
#
# prepare function argument(s)
var_body <- "body_example" # character | The YAML file that references a project, and defines the structure of one experiment and one Feature Table. The Project ID is mandatory to create an experiment!

api_instance <- ExperimentsApi$new()
# to save the result into a file, simply add the optional `data_file` parameter, e.g.
# result <- api_instance$CreateExperiment(var_bodydata_file = "result.txt")
result <- api_instance$CreateExperiment(var_body)
dput(result)
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **body** | **character**| The YAML file that references a project, and defines the structure of one experiment and one Feature Table. The Project ID is mandatory to create an experiment! | 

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
| **202** | Data processing task succesfully initiated. The response will include details (names and identifiers) about the created project, associated experiments, feature tables, and the ID of the started task. |  -  |
| **500** | Internal server error. This can be due to invalid YAML structure, server misconfiguration, or other unexpected issues. |  -  |

