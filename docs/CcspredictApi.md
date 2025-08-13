# CcspredictApi

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**ListCcsPredictModels**](CcspredictApi.md#ListCcsPredictModels) | **GET** /ccspredict/models | Returns a list of all available CCS Prediction models
[**PredictCcs**](CcspredictApi.md#PredictCcs) | **POST** /ccspredict/models/{modelId} | Predict CCS value for a given structure


# **ListCcsPredictModels**
> array[ModelMetaInfo] ListCcsPredictModels()

Returns a list of all available CCS Prediction models

### Example
```R
library(metaRboscape)

# Returns a list of all available CCS Prediction models
#

api_instance <- CcspredictApi$new()
# to save the result into a file, simply add the optional `data_file` parameter, e.g.
# result <- api_instance$ListCcsPredictModels(data_file = "result.txt")
result <- api_instance$ListCcsPredictModels()
dput(result)
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**array[ModelMetaInfo]**](ModelMetaInfo.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Request accepted. |  -  |
| **500** | An internal server error occured. |  -  |

# **PredictCcs**
> array[CCSPredictResult] PredictCcs(model_id, structure = var.structure)

Predict CCS value for a given structure

This endpoint predicts a CCS (Collision Cross Section) value for a given structure. It uses the CCS-Predict model specified by the 'modelId' path parameter. The model is retrieved from the Model Meta Information, which can be obtained through the '/ccspredict/models' endpoint. Please copy the structure type identifiers from the Model Meta Information.

### Example
```R
library(metaRboscape)

# Predict CCS value for a given structure
#
# prepare function argument(s)
var_model_id <- "model_id_example" # character | 
var_structure <- Structure$new("SMILES", "representation_example") # Structure |  (Optional)

api_instance <- CcspredictApi$new()
# to save the result into a file, simply add the optional `data_file` parameter, e.g.
# result <- api_instance$PredictCcs(var_model_id, structure = var_structuredata_file = "result.txt")
result <- api_instance$PredictCcs(var_model_id, structure = var_structure)
dput(result)
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **model_id** | **character**|  | 
 **structure** | [**Structure**](Structure.md)|  | [optional] 

### Return type

[**array[CCSPredictResult]**](CCSPredictResult.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Request accepted |  -  |
| **500** | An internal server error occured. |  -  |

