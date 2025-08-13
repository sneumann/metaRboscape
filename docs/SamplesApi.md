# SamplesApi

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**ListAllSamples**](SamplesApi.md#ListAllSamples) | **GET** /samples/{featureTableId}/list | List All Samples


# **ListAllSamples**
> array[Sample] ListAllSamples(feature_table_id)

List All Samples

This operation retrieves a list of all samples for a specific feature table identified by the 'featureTableId' path parameter.

### Example
```R
library(metaRboscape)

# List All Samples
#
# prepare function argument(s)
var_feature_table_id <- "feature_table_id_example" # character | The unique identifier of the feature table for which the samples are to be retrieved.

api_instance <- SamplesApi$new()
# to save the result into a file, simply add the optional `data_file` parameter, e.g.
# result <- api_instance$ListAllSamples(var_feature_table_iddata_file = "result.txt")
result <- api_instance$ListAllSamples(var_feature_table_id)
dput(result)
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **feature_table_id** | **character**| The unique identifier of the feature table for which the samples are to be retrieved. | 

### Return type

[**array[Sample]**](Sample.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Successful operation, the list of all samples is retrieved. |  -  |
| **500** | An internal server error occurred. Returns an &#39;ErrorResponse&#39; object with details about the error. |  -  |

