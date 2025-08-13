# FeaturetableApi

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**AddFlagToFeature**](FeaturetableApi.md#AddFlagToFeature) | **POST** /featuretable/feature/{featureId}/flag/create | Add Flag to Feature
[**CreateAnnotation**](FeaturetableApi.md#CreateAnnotation) | **POST** /featuretable/feature/{featureId}/annotation/create | Create a custom annotation for a specific feature
[**CreateFeatureTable**](FeaturetableApi.md#CreateFeatureTable) | **POST** /featuretable/create | Create a new Feature Table based on a project file
[**CreateLipidSpeciesAnnotationsWithMethod**](FeaturetableApi.md#CreateLipidSpeciesAnnotationsWithMethod) | **POST** /featuretable/annotation/create/lipidspecies/{annotationMethodUuid} | Create Lipid Species Annotations with Method
[**CreateSmartFormulaAnnotationsWithMethod**](FeaturetableApi.md#CreateSmartFormulaAnnotationsWithMethod) | **POST** /featuretable/annotation/create/smartformula/{annotationMethodUuid} | Create SmartFormula Annotations with Method
[**CreateTargetListAnnotationsWithMethod**](FeaturetableApi.md#CreateTargetListAnnotationsWithMethod) | **POST** /featuretable/annotation/create/targetlist/{annotationMethodUuid} | Create Target List Annotations with Method
[**DeleteAnnotation**](FeaturetableApi.md#DeleteAnnotation) | **POST** /featuretable/feature/{featureId}/annotation/delete/{annotationId} | Delete a specific annotation for a specific feature
[**GenerateNewEicsAndEims**](FeaturetableApi.md#GenerateNewEicsAndEims) | **POST** /featuretable/{featureTableId}/eicsandeims/create | Generate new EICs and EIMs for a specific Feature Table
[**RemoveFlagFromFeature**](FeaturetableApi.md#RemoveFlagFromFeature) | **POST** /featuretable/feature/{featureId}/flag/remove | Remove Flag from Feature
[**RetrieveAnnotationConfigurationById**](FeaturetableApi.md#RetrieveAnnotationConfigurationById) | **GET** /featuretable/annotation/configuration/{configurationId} | Retrieve Annotation Configuration by ID
[**RetrieveAnnotationMethodsByToolId**](FeaturetableApi.md#RetrieveAnnotationMethodsByToolId) | **GET** /featuretable/annotation/methods/{toolId} | Retrieve Annotation Methods by Tool ID
[**RetrieveEicsForFeature**](FeaturetableApi.md#RetrieveEicsForFeature) | **GET** /featuretable/feature/{featureId}/eics | Retrieve EICs for a specific feature
[**RetrieveEimsForFeature**](FeaturetableApi.md#RetrieveEimsForFeature) | **GET** /featuretable/feature/{featureId}/eims | Retrieve EIMs for a specific feature
[**RetrieveFeature**](FeaturetableApi.md#RetrieveFeature) | **GET** /featuretable/feature/{featureId} | Retrieve a specific Feature based on its ID
[**RetrieveFeatureIonMsSpectra**](FeaturetableApi.md#RetrieveFeatureIonMsSpectra) | **GET** /featuretable/feature/{featureId}/ms | Retrieve Feature Ion MS Spectra
[**RetrieveFeatureMsMsSpectra**](FeaturetableApi.md#RetrieveFeatureMsMsSpectra) | **GET** /featuretable/feature/{featureId}/msms | Retrieve Feature MS/MS Spectra
[**RetrieveFeatureMsMsSpectraDeiso**](FeaturetableApi.md#RetrieveFeatureMsMsSpectraDeiso) | **GET** /featuretable/feature/{featureId}/msmsdeiso | Retrieve Feature MS/MS Deisotoped Spectra
[**RetrieveFeatureMsSpectraDetails**](FeaturetableApi.md#RetrieveFeatureMsSpectraDetails) | **GET** /featuretable/feature/{featureId}/ms/details | Retrieve Feature MS Spectra Details
[**RetrieveFeatureTable**](FeaturetableApi.md#RetrieveFeatureTable) | **GET** /featuretable/{featureTableId} | Fetches a specific Feature Table based on its ID
[**RetrieveIntensityMatrix**](FeaturetableApi.md#RetrieveIntensityMatrix) | **GET** /featuretable/intensitymatrix/{featureTableId} | Retrieve a intensity matrix of a Feature Table based on its ID
[**SaveNewAnnotationConfiguration**](FeaturetableApi.md#SaveNewAnnotationConfiguration) | **POST** /featuretable/{featureTableId}/annotation/configuration/save | Save a new Annotation Configuration for a specific Feature Table


# **AddFlagToFeature**
> AddFlagToFeature(feature_id, flag)

Add Flag to Feature

This operation adds a flag to a specific feature identified by the 'featureId' path parameter.

### Example
```R
library(metaRboscape)

# Add Flag to Feature
#
# prepare function argument(s)
var_feature_id <- "feature_id_example" # character | The unique identifier of the feature to which the flag is to be added.
var_flag <- "flag_example" # character | The flag to be added to the feature.

api_instance <- FeaturetableApi$new()
api_instance$AddFlagToFeature(var_feature_id, var_flag)
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **feature_id** | **character**| The unique identifier of the feature to which the flag is to be added. | 
 **flag** | Enum [RED, BLUE, GREEN, ORANGE, PURPLE, YELLOW] | The flag to be added to the feature. | 

### Return type

void (empty response body)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **204** | Successful operation, the flag is added to the feature. |  -  |
| **500** | An internal server error occurred. Returns an &#39;ErrorResponse&#39; object with details about the error. |  -  |

# **CreateAnnotation**
> CreateAnnotation(feature_id, annotation_candidate)

Create a custom annotation for a specific feature

With this operation, an annotation from any custom annotation outside of MetaboScape can be created for a Feature with a given 'featureId'. The 'candidate' parameter specifies the annotation candidate to be created. The annotation tool will be defined as \"External\" in MetaboScape.

### Example
```R
library(metaRboscape)

# Create a custom annotation for a specific feature
#
# prepare function argument(s)
var_feature_id <- "feature_id_example" # character | The unique identifier of the feature for which the annotation is to be created.
var_annotation_candidate <- AnnotationCandidate$new("name_example", "annotationConfigurationId_example", "molecularFormula_example", Structure$new("SMILES", "representation_example"), 123, 123, 123) # AnnotationCandidate | The annotation candidate to be created.

api_instance <- FeaturetableApi$new()
api_instance$CreateAnnotation(var_feature_id, var_annotation_candidate)
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **feature_id** | **character**| The unique identifier of the feature for which the annotation is to be created. | 
 **annotation_candidate** | [**AnnotationCandidate**](AnnotationCandidate.md)| The annotation candidate to be created. | 

### Return type

void (empty response body)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **201** | Successful operation, the annotation is created. |  -  |
| **500** | An internal server error occurred. Returns an &#39;ErrorResponse&#39; object with details about the error. |  -  |

# **CreateFeatureTable**
> ProjectTaskSummary CreateFeatureTable(body)

Create a new Feature Table based on a project file

This operation creates a new Feature Table based on the details provided in the 'projectFile' parameter. The returned data is in JSON format.

### Example
```R
library(metaRboscape)

# Create a new Feature Table based on a project file
#
# prepare function argument(s)
var_body <- "body_example" # character | The YAML file that references a project and experiment, and defines the structure of one Feature Table. The Project ID and Experiment ID are mandatory to create a Feature Table!

api_instance <- FeaturetableApi$new()
# to save the result into a file, simply add the optional `data_file` parameter, e.g.
# result <- api_instance$CreateFeatureTable(var_bodydata_file = "result.txt")
result <- api_instance$CreateFeatureTable(var_body)
dput(result)
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **body** | **character**| The YAML file that references a project and experiment, and defines the structure of one Feature Table. The Project ID and Experiment ID are mandatory to create a Feature Table! | 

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
| **202** | Successful operation, returns a &#39;ProjectTaskSummary&#39; object with details about the created Feature Table. |  -  |
| **500** | An internal server error occurred. Returns an &#39;ErrorResponse&#39; object with details about the error. |  -  |

# **CreateLipidSpeciesAnnotationsWithMethod**
> array[AnnotationDetails] CreateLipidSpeciesAnnotationsWithMethod(annotation_method_uuid, annotation_configuration)

Create Lipid Species Annotations with Method

This operation creates Lipid Species Annotations using a specific method identified by the 'annotationMethodUuid' path parameter.

### Example
```R
library(metaRboscape)

# Create Lipid Species Annotations with Method
#
# prepare function argument(s)
var_annotation_method_uuid <- "annotation_method_uuid_example" # character | The unique identifier of the method for which the Lipid Species Annotations are to be created.
var_annotation_configuration <- AnnotationConfiguration$new(c("ionsForReassignment_example"), c(MainIonDetails$new("featureId_example", "mainIonNotation_example", 123, "mayReassignPrimaryIon_example", 123, 123, MsSpectrum$new(c(Signal$new(123, 123, 123)), "analysisId_example", 123, 123, 123), MsMsSpectrum$new(c(Signal$new(123, 123, 123))), MsMsSpectrum$new(c(Signal$new(123, 123, 123)))))) # AnnotationConfiguration | The configuration for the annotations.

api_instance <- FeaturetableApi$new()
# to save the result into a file, simply add the optional `data_file` parameter, e.g.
# result <- api_instance$CreateLipidSpeciesAnnotationsWithMethod(var_annotation_method_uuid, var_annotation_configurationdata_file = "result.txt")
result <- api_instance$CreateLipidSpeciesAnnotationsWithMethod(var_annotation_method_uuid, var_annotation_configuration)
dput(result)
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **annotation_method_uuid** | **character**| The unique identifier of the method for which the Lipid Species Annotations are to be created. | 
 **annotation_configuration** | [**AnnotationConfiguration**](AnnotationConfiguration.md)| The configuration for the annotations. | 

### Return type

[**array[AnnotationDetails]**](AnnotationDetails.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Successful operation, the Lipid Species Annotations are created. |  -  |
| **500** | An internal server error occurred. Returns an &#39;ErrorResponse&#39; object with details about the error. |  -  |

# **CreateSmartFormulaAnnotationsWithMethod**
> array[AnnotationDetails] CreateSmartFormulaAnnotationsWithMethod(annotation_method_uuid, main_ion_details)

Create SmartFormula Annotations with Method

This operation creates SmartFormula Annotations using a specific method identified by the 'annotationMethodUuid' path parameter.

### Example
```R
library(metaRboscape)

# Create SmartFormula Annotations with Method
#
# prepare function argument(s)
var_annotation_method_uuid <- "annotation_method_uuid_example" # character | The unique identifier of the method for which the SmartFormula Annotations are to be created.
var_main_ion_details <- c(MainIonDetails$new("featureId_example", "mainIonNotation_example", 123, "mayReassignPrimaryIon_example", 123, 123, MsSpectrum$new(c(Signal$new(123, 123, 123)), "analysisId_example", 123, 123, 123), MsMsSpectrum$new(c(Signal$new(123, 123, 123))), MsMsSpectrum$new(c(Signal$new(123, 123, 123))))) # array[MainIonDetails] | The main ion details for the annotations.

api_instance <- FeaturetableApi$new()
# to save the result into a file, simply add the optional `data_file` parameter, e.g.
# result <- api_instance$CreateSmartFormulaAnnotationsWithMethod(var_annotation_method_uuid, var_main_ion_detailsdata_file = "result.txt")
result <- api_instance$CreateSmartFormulaAnnotationsWithMethod(var_annotation_method_uuid, var_main_ion_details)
dput(result)
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **annotation_method_uuid** | **character**| The unique identifier of the method for which the SmartFormula Annotations are to be created. | 
 **main_ion_details** | list( [**MainIonDetails**](MainIonDetails.md) )| The main ion details for the annotations. | 

### Return type

[**array[AnnotationDetails]**](AnnotationDetails.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Successful operation, the SmartFormula Annotations are created. |  -  |
| **500** | An internal server error occurred. Returns an &#39;ErrorResponse&#39; object with details about the error. |  -  |

# **CreateTargetListAnnotationsWithMethod**
> array[AnnotationDetails] CreateTargetListAnnotationsWithMethod(annotation_method_uuid, annotation_configuration)

Create Target List Annotations with Method

This operation creates Target List Annotations using a specific method identified by the 'annotationMethodUuid' path parameter.

### Example
```R
library(metaRboscape)

# Create Target List Annotations with Method
#
# prepare function argument(s)
var_annotation_method_uuid <- "annotation_method_uuid_example" # character | The unique identifier of the method for which the Target List Annotations are to be created.
var_annotation_configuration <- AnnotationConfiguration$new(c("ionsForReassignment_example"), c(MainIonDetails$new("featureId_example", "mainIonNotation_example", 123, "mayReassignPrimaryIon_example", 123, 123, MsSpectrum$new(c(Signal$new(123, 123, 123)), "analysisId_example", 123, 123, 123), MsMsSpectrum$new(c(Signal$new(123, 123, 123))), MsMsSpectrum$new(c(Signal$new(123, 123, 123)))))) # AnnotationConfiguration | The configuration for the annotations.

api_instance <- FeaturetableApi$new()
# to save the result into a file, simply add the optional `data_file` parameter, e.g.
# result <- api_instance$CreateTargetListAnnotationsWithMethod(var_annotation_method_uuid, var_annotation_configurationdata_file = "result.txt")
result <- api_instance$CreateTargetListAnnotationsWithMethod(var_annotation_method_uuid, var_annotation_configuration)
dput(result)
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **annotation_method_uuid** | **character**| The unique identifier of the method for which the Target List Annotations are to be created. | 
 **annotation_configuration** | [**AnnotationConfiguration**](AnnotationConfiguration.md)| The configuration for the annotations. | 

### Return type

[**array[AnnotationDetails]**](AnnotationDetails.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Successful operation, the Target List Annotations are created. |  -  |
| **500** | An internal server error occurred. Returns an &#39;ErrorResponse&#39; object with details about the error. |  -  |

# **DeleteAnnotation**
> DeleteAnnotation(feature_id, annotation_id)

Delete a specific annotation for a specific feature

This operation deletes a specific annotation for a specific feature identified by the 'featureId' path parameter. The parameter 'annotationId' determines the annotation to be deleted. Not all annotations for the feature are deleted.

### Example
```R
library(metaRboscape)

# Delete a specific annotation for a specific feature
#
# prepare function argument(s)
var_feature_id <- "feature_id_example" # character | The unique identifier of the feature for which the annotation is to be deleted.
var_annotation_id <- "annotation_id_example" # character | The unique identifier of the annotation to be deleted.

api_instance <- FeaturetableApi$new()
api_instance$DeleteAnnotation(var_feature_id, var_annotation_id)
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **feature_id** | **character**| The unique identifier of the feature for which the annotation is to be deleted. | 
 **annotation_id** | **character**| The unique identifier of the annotation to be deleted. | 

### Return type

void (empty response body)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **204** | Successful operation, the annotation is deleted. |  -  |
| **500** | An internal server error occurred. Returns an &#39;ErrorResponse&#39; object with details about the error. |  -  |

# **GenerateNewEicsAndEims**
> GenerateNewEicsAndEims(feature_table_id, request_body)

Generate new EICs and EIMs for a specific Feature Table

This operation generates new Extracted Ion Chromatograms (EICs) and Extracted Ion Mobilograms (EIMs) for a specific Feature Table identified by the 'featureTableId' path parameter. The 'featureIds' parameter specifies the features for which the EICs and EIMs are to be generated.

### Example
```R
library(metaRboscape)

# Generate new EICs and EIMs for a specific Feature Table
#
# prepare function argument(s)
var_feature_table_id <- "feature_table_id_example" # character | The unique identifier of the Feature Table for which the EICs and EIMs are to be generated.
var_request_body <- c("property_example") # array[character] | The identifiers of the features for which the EICs and EIMs are to be generated.

api_instance <- FeaturetableApi$new()
api_instance$GenerateNewEicsAndEims(var_feature_table_id, var_request_body)
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **feature_table_id** | **character**| The unique identifier of the Feature Table for which the EICs and EIMs are to be generated. | 
 **request_body** | list( **character** )| The identifiers of the features for which the EICs and EIMs are to be generated. | 

### Return type

void (empty response body)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **201** | Successful operation, the new EICs and EIMs are generated. |  -  |
| **500** | An internal server error occurred. Returns an &#39;ErrorResponse&#39; object with details about the error. |  -  |

# **RemoveFlagFromFeature**
> RemoveFlagFromFeature(feature_id, flag)

Remove Flag from Feature

This operation removes a flag from a specific feature identified by the 'featureId' path parameter.

### Example
```R
library(metaRboscape)

# Remove Flag from Feature
#
# prepare function argument(s)
var_feature_id <- "feature_id_example" # character | The unique identifier of the feature from which the flag is to be removed.
var_flag <- "flag_example" # character | The flag to be removed from the feature.

api_instance <- FeaturetableApi$new()
api_instance$RemoveFlagFromFeature(var_feature_id, var_flag)
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **feature_id** | **character**| The unique identifier of the feature from which the flag is to be removed. | 
 **flag** | Enum [RED, BLUE, GREEN, ORANGE, PURPLE, YELLOW] | The flag to be removed from the feature. | 

### Return type

void (empty response body)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **204** | Successful operation, the flag is removed from the feature. |  -  |
| **500** | An internal server error occurred. Returns an &#39;ErrorResponse&#39; object with details about the error. |  -  |

# **RetrieveAnnotationConfigurationById**
> AnnotationToolConfiguration RetrieveAnnotationConfigurationById(configuration_id)

Retrieve Annotation Configuration by ID

This operation retrieves an Annotation Configuration identified by the 'configurationId' path parameter.

### Example
```R
library(metaRboscape)

# Retrieve Annotation Configuration by ID
#
# prepare function argument(s)
var_configuration_id <- "configuration_id_example" # character | The unique identifier of the Annotation Configuration to be retrieved.

api_instance <- FeaturetableApi$new()
# to save the result into a file, simply add the optional `data_file` parameter, e.g.
# result <- api_instance$RetrieveAnnotationConfigurationById(var_configuration_iddata_file = "result.txt")
result <- api_instance$RetrieveAnnotationConfigurationById(var_configuration_id)
dput(result)
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **configuration_id** | **character**| The unique identifier of the Annotation Configuration to be retrieved. | 

### Return type

[**AnnotationToolConfiguration**](AnnotationToolConfiguration.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Successful operation, the Annotation Configuration is retrieved. |  -  |
| **500** | An internal server error occurred. Returns an &#39;ErrorResponse&#39; object with details about the error. |  -  |

# **RetrieveAnnotationMethodsByToolId**
> array[AnnotationMethod] RetrieveAnnotationMethodsByToolId(tool_id)

Retrieve Annotation Methods by Tool ID

This operation retrieves Annotation Methods for a specific tool identified by the 'toolId' path parameter ('TL' for Target List, 'LS' for Lipid Species, 'SL' for Spectral Library, 'SF' for SmartFormula).

### Example
```R
library(metaRboscape)

# Retrieve Annotation Methods by Tool ID
#
# prepare function argument(s)
var_tool_id <- "tool_id_example" # character | The unique identifier of the tool for which the Annotation Methods are to be retrieved. ('TL' for Target List, 'LS' for Lipid Species, 'SL' for Spectral Library, 'SF' for SmartFormula)

api_instance <- FeaturetableApi$new()
# to save the result into a file, simply add the optional `data_file` parameter, e.g.
# result <- api_instance$RetrieveAnnotationMethodsByToolId(var_tool_iddata_file = "result.txt")
result <- api_instance$RetrieveAnnotationMethodsByToolId(var_tool_id)
dput(result)
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **tool_id** | **character**| The unique identifier of the tool for which the Annotation Methods are to be retrieved. (&#39;TL&#39; for Target List, &#39;LS&#39; for Lipid Species, &#39;SL&#39; for Spectral Library, &#39;SF&#39; for SmartFormula) | 

### Return type

[**array[AnnotationMethod]**](AnnotationMethod.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Successful operation, the Annotation Methods for the specified tool are retrieved. |  -  |
| **400** | Bad Request, the provided &#39;toolId&#39; is not recognized or invalid. Returns an &#39;ErrorResponse&#39; object with details about the error. |  -  |
| **500** | An internal server error occurred. Returns an &#39;ErrorResponse&#39; object with details about the error. |  -  |

# **RetrieveEicsForFeature**
> array[FeatureEics] RetrieveEicsForFeature(feature_id)

Retrieve EICs for a specific feature

This operation retrieves Extracted Ion Chromatograms (EICs) for a specific feature identified by the 'featureId' path parameter.

### Example
```R
library(metaRboscape)

# Retrieve EICs for a specific feature
#
# prepare function argument(s)
var_feature_id <- "feature_id_example" # character | The unique identifier of the feature for which the EICs are to be retrieved.

api_instance <- FeaturetableApi$new()
# to save the result into a file, simply add the optional `data_file` parameter, e.g.
# result <- api_instance$RetrieveEicsForFeature(var_feature_iddata_file = "result.txt")
result <- api_instance$RetrieveEicsForFeature(var_feature_id)
dput(result)
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **feature_id** | **character**| The unique identifier of the feature for which the EICs are to be retrieved. | 

### Return type

[**array[FeatureEics]**](FeatureEics.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Successful operation, the EICs for the specified feature are retrieved. |  -  |
| **500** | An internal server error occurred. Returns an &#39;ErrorResponse&#39; object with details about the error. |  -  |

# **RetrieveEimsForFeature**
> array[FeatureEims] RetrieveEimsForFeature(feature_id)

Retrieve EIMs for a specific feature

This operation retrieves Extracted Ion Mobilograms (EIMs) for a specific feature identified by the 'featureId' path parameter.

### Example
```R
library(metaRboscape)

# Retrieve EIMs for a specific feature
#
# prepare function argument(s)
var_feature_id <- "feature_id_example" # character | The unique identifier of the feature for which the EIMs are to be retrieved.

api_instance <- FeaturetableApi$new()
# to save the result into a file, simply add the optional `data_file` parameter, e.g.
# result <- api_instance$RetrieveEimsForFeature(var_feature_iddata_file = "result.txt")
result <- api_instance$RetrieveEimsForFeature(var_feature_id)
dput(result)
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **feature_id** | **character**| The unique identifier of the feature for which the EIMs are to be retrieved. | 

### Return type

[**array[FeatureEims]**](FeatureEims.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Successful operation, the EIMs for the specified feature are retrieved. |  -  |
| **500** | An internal server error occurred. Returns an &#39;ErrorResponse&#39; object with details about the error. |  -  |

# **RetrieveFeature**
> Feature RetrieveFeature(feature_id)

Retrieve a specific Feature based on its ID

This operation retrieves a specific Feature identified by the 'featureId' path parameter. The returned data is in JSON format.

### Example
```R
library(metaRboscape)

# Retrieve a specific Feature based on its ID
#
# prepare function argument(s)
var_feature_id <- "feature_id_example" # character | The unique identifier of the Feature to be retrieved.

api_instance <- FeaturetableApi$new()
# to save the result into a file, simply add the optional `data_file` parameter, e.g.
# result <- api_instance$RetrieveFeature(var_feature_iddata_file = "result.txt")
result <- api_instance$RetrieveFeature(var_feature_id)
dput(result)
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **feature_id** | **character**| The unique identifier of the Feature to be retrieved. | 

### Return type

[**Feature**](Feature.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Successful operation, returns the Feature of the specified ID. |  -  |
| **500** | An internal server error occurred. Returns an &#39;ErrorResponse&#39; object with details about the error. |  -  |

# **RetrieveFeatureIonMsSpectra**
> array[FeatureIonMsSpectrumInfo] RetrieveFeatureIonMsSpectra(feature_id)

Retrieve Feature Ion MS Spectra

This operation retrieves a consensus MS Spectrum for every ion of a Feature identified by the 'featureId' path parameter.

### Example
```R
library(metaRboscape)

# Retrieve Feature Ion MS Spectra
#
# prepare function argument(s)
var_feature_id <- "feature_id_example" # character | The unique identifier of the feature for which the Feature Ion MS Spectra are to be retrieved.

api_instance <- FeaturetableApi$new()
# to save the result into a file, simply add the optional `data_file` parameter, e.g.
# result <- api_instance$RetrieveFeatureIonMsSpectra(var_feature_iddata_file = "result.txt")
result <- api_instance$RetrieveFeatureIonMsSpectra(var_feature_id)
dput(result)
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **feature_id** | **character**| The unique identifier of the feature for which the Feature Ion MS Spectra are to be retrieved. | 

### Return type

[**array[FeatureIonMsSpectrumInfo]**](FeatureIonMsSpectrumInfo.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Successful operation, the Feature Ion MS Spectra are retrieved. |  -  |
| **500** | An internal server error occurred. Returns an &#39;ErrorResponse&#39; object with details about the error. |  -  |

# **RetrieveFeatureMsMsSpectra**
> array[FeatureIonMsMsSpectrumInfo] RetrieveFeatureMsMsSpectra(feature_id)

Retrieve Feature MS/MS Spectra

This operation retrieves an MS/MS spectrum (if available) for every ion of a specific feature identified by the 'featureId' path parameter.

### Example
```R
library(metaRboscape)

# Retrieve Feature MS/MS Spectra
#
# prepare function argument(s)
var_feature_id <- "feature_id_example" # character | The unique identifier of the feature for which the Feature MS/MS Spectra are to be retrieved.

api_instance <- FeaturetableApi$new()
# to save the result into a file, simply add the optional `data_file` parameter, e.g.
# result <- api_instance$RetrieveFeatureMsMsSpectra(var_feature_iddata_file = "result.txt")
result <- api_instance$RetrieveFeatureMsMsSpectra(var_feature_id)
dput(result)
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **feature_id** | **character**| The unique identifier of the feature for which the Feature MS/MS Spectra are to be retrieved. | 

### Return type

[**array[FeatureIonMsMsSpectrumInfo]**](FeatureIonMsMsSpectrumInfo.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Successful operation, the Feature MS/MS Spectra are retrieved. |  -  |
| **500** | An internal server error occurred. Returns an &#39;ErrorResponse&#39; object with details about the error. |  -  |

# **RetrieveFeatureMsMsSpectraDeiso**
> array[FeatureIonMsMsSpectrumInfo] RetrieveFeatureMsMsSpectraDeiso(feature_id)

Retrieve Feature MS/MS Deisotoped Spectra

This operation retrieves a deisotoped MS/MS spectrum (if available) for every ion of a specific feature identified by the 'featureId' path parameter.

### Example
```R
library(metaRboscape)

# Retrieve Feature MS/MS Deisotoped Spectra
#
# prepare function argument(s)
var_feature_id <- "feature_id_example" # character | The unique identifier of the feature for which the Feature MS/MS Deisotoped Spectra are to be retrieved.

api_instance <- FeaturetableApi$new()
# to save the result into a file, simply add the optional `data_file` parameter, e.g.
# result <- api_instance$RetrieveFeatureMsMsSpectraDeiso(var_feature_iddata_file = "result.txt")
result <- api_instance$RetrieveFeatureMsMsSpectraDeiso(var_feature_id)
dput(result)
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **feature_id** | **character**| The unique identifier of the feature for which the Feature MS/MS Deisotoped Spectra are to be retrieved. | 

### Return type

[**array[FeatureIonMsMsSpectrumInfo]**](FeatureIonMsMsSpectrumInfo.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Successful operation, the Feature MS/MS Deisotoped Spectra are retrieved. |  -  |
| **500** | An internal server error occurred. Returns an &#39;ErrorResponse&#39; object with details about the error. |  -  |

# **RetrieveFeatureMsSpectraDetails**
> array[FeatureIonMsSpectrumInfo] RetrieveFeatureMsSpectraDetails(feature_id)

Retrieve Feature MS Spectra Details

This operation retrieves MS Spectra for every analysis of a specific Feature identified by the 'featureId' parameter.

### Example
```R
library(metaRboscape)

# Retrieve Feature MS Spectra Details
#
# prepare function argument(s)
var_feature_id <- "feature_id_example" # character | The unique identifier of the feature for which the Feature MS Spectra Details are to be retrieved.

api_instance <- FeaturetableApi$new()
# to save the result into a file, simply add the optional `data_file` parameter, e.g.
# result <- api_instance$RetrieveFeatureMsSpectraDetails(var_feature_iddata_file = "result.txt")
result <- api_instance$RetrieveFeatureMsSpectraDetails(var_feature_id)
dput(result)
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **feature_id** | **character**| The unique identifier of the feature for which the Feature MS Spectra Details are to be retrieved. | 

### Return type

[**array[FeatureIonMsSpectrumInfo]**](FeatureIonMsSpectrumInfo.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Successful operation, the Feature MS Spectra Details are retrieved. |  -  |
| **500** | An internal server error occurred. Returns an &#39;ErrorResponse&#39; object with details about the error. |  -  |

# **RetrieveFeatureTable**
> array[Feature] RetrieveFeatureTable(feature_table_id)

Fetches a specific Feature Table based on its ID

This operation fetches a specific Feature Table identified by the 'featureTableId' path parameter. The returned data is in JSON format and contains an array of 'Feature' objects.

### Example
```R
library(metaRboscape)

# Fetches a specific Feature Table based on its ID
#
# prepare function argument(s)
var_feature_table_id <- "feature_table_id_example" # character | The unique identifier of the Feature Table to be retrieved.

api_instance <- FeaturetableApi$new()
# to save the result into a file, simply add the optional `data_file` parameter, e.g.
# result <- api_instance$RetrieveFeatureTable(var_feature_table_iddata_file = "result.txt")
result <- api_instance$RetrieveFeatureTable(var_feature_table_id)
dput(result)
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **feature_table_id** | **character**| The unique identifier of the Feature Table to be retrieved. | 

### Return type

[**array[Feature]**](Feature.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Successful operation, returns an array of &#39;Feature&#39; objects belonging to the specified Feature Table. |  -  |
| **500** | An internal server error occurred. Returns an &#39;ErrorResponse&#39; object with details about the error. |  -  |

# **RetrieveIntensityMatrix**
> FeatureMatrix RetrieveIntensityMatrix(feature_table_id)

Retrieve a intensity matrix of a Feature Table based on its ID

Retrieve the intensity matrix of a Feature Table (i.e. a 2D array of intensities with dimensions based on the indices of Features and Analyses) identified by the 'featureTableId' path parameter. The returned data is in JSON format.

### Example
```R
library(metaRboscape)

# Retrieve a intensity matrix of a Feature Table based on its ID
#
# prepare function argument(s)
var_feature_table_id <- "feature_table_id_example" # character | The unique identifier of the Feature Table whose intensity matrix is to be retrieved.

api_instance <- FeaturetableApi$new()
# to save the result into a file, simply add the optional `data_file` parameter, e.g.
# result <- api_instance$RetrieveIntensityMatrix(var_feature_table_iddata_file = "result.txt")
result <- api_instance$RetrieveIntensityMatrix(var_feature_table_id)
dput(result)
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **feature_table_id** | **character**| The unique identifier of the Feature Table whose intensity matrix is to be retrieved. | 

### Return type

[**FeatureMatrix**](FeatureMatrix.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Successful operation, returns the intensity matrix of the specified Feature Table. |  -  |
| **500** | An internal server error occurred. Returns an &#39;ErrorResponse&#39; object with details about the error. |  -  |

# **SaveNewAnnotationConfiguration**
> character SaveNewAnnotationConfiguration(feature_table_id, annotation_tool_configuration)

Save a new Annotation Configuration for a specific Feature Table

This operation saves a new Annotation Configuration for a specific Feature Table identified by the 'featureTableId' path parameter. The 'config' parameter specifies the Annotation Configuration to be saved.

### Example
```R
library(metaRboscape)

# Save a new Annotation Configuration for a specific Feature Table
#
# prepare function argument(s)
var_feature_table_id <- "feature_table_id_example" # character | The unique identifier of the Feature Table for which the Annotation Configuration is to be saved.
var_annotation_tool_configuration <- AnnotationToolConfiguration$new("id_example", "name_example", ScoringConfiguration$new(123, 123, "DA", 123, 123, 123, 123, 123, 123, 123, 123)) # AnnotationToolConfiguration | The Annotation Configuration to be saved.

api_instance <- FeaturetableApi$new()
# to save the result into a file, simply add the optional `data_file` parameter, e.g.
# result <- api_instance$SaveNewAnnotationConfiguration(var_feature_table_id, var_annotation_tool_configurationdata_file = "result.txt")
result <- api_instance$SaveNewAnnotationConfiguration(var_feature_table_id, var_annotation_tool_configuration)
dput(result)
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **feature_table_id** | **character**| The unique identifier of the Feature Table for which the Annotation Configuration is to be saved. | 
 **annotation_tool_configuration** | [**AnnotationToolConfiguration**](AnnotationToolConfiguration.md)| The Annotation Configuration to be saved. | 

### Return type

**character**

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Successful operation, the new Annotation Configuration is saved and the Annotation Configuration UUID provided. |  -  |
| **500** | An internal server error occurred. Returns an &#39;ErrorResponse&#39; object with details about the error. |  -  |

