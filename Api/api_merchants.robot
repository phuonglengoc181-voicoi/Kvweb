*** Settings ***
Library           Collections
Library           JSONLibrary
Library           RequestsLibrary
Library           String
Library           StringFormat
Library           BuiltIn

*** Keywords ***
API get merchant info
    ${headers}     Create Dictionary    Authorization=${bearer_token}    Accept=application/json, text/plain, */*
    Create Session    API     ${api_gateway_url}     headers=${headers}    verify=True
    ${response}=     Get Request    API    /v2/merchants/${platform}/onboarding/branch/info
    log    ${response.text}
    Should Be Equal As Strings    ${response.status_code}    200
    [Return]      ${response}

Get merchant id
    ${response}    API get merchant info
    ${merchant_id}    get value from json    ${response.json()}     $..merchant_id
    [Return]    ${merchant_id}[0]

Get branch id theme
    ${response}    API get merchant info
    ${branch_id_theme}    get value from json    ${response.json()}     $.branch.id
    [Return]       ${branch_id_theme}[0]

Get ref_id của merchant
    ${response}     API get merchant info
    ${ref_id}    get value from json    ${response.json()}      $.merchant.ref_id
    ${ref_id}    set variable    ${ref_id}[0]
    [Return]    ${ref_id}

API get thông tin gói của merchant
    ${ref_id}    Get ref_id của merchant
    ${headers}     Create Dictionary    Accept=application/json
    Create Session    API     ${api_gateway_url}     headers=${headers}    verify=True
    ${response}=     Get Request    API    /v2/merchants/${ref_id}/package
    log    ${response.text}
    Should Be Equal As Strings    ${response.status_code}    200
    [Return]      ${response}

API get thông tin gói của merchant (Theme)
    ${ref_id}    Get ref_id của merchant
    ${headers}     Create Dictionary    Accept=application/json
    Create Session    API     ${api_gateway_url}     headers=${headers}    verify=True
    ${response}=     Get Request    API    /v2/merchants/package/by-ref-id/${ref_id}
    log    ${response.text}
    Should Be Equal As Strings    ${response.status_code}    200
    [Return]      ${response}

API get thông tin gói của merchant (Admin)
    ${headers}     Create Dictionary        Authorization=${bearer_token}    Accept=application/json
    Create Session    API     ${api_gateway_url}     headers=${headers}    verify=True
    ${response}=     Get Request    API    /v2/merchants/package/state
    log    ${response.text}
    Should Be Equal As Strings    ${response.status_code}    200
    [Return]      ${response}

API get all branch by merchant KVWeb
    ${headers}     Create Dictionary        Authorization=${bearer_token}    Accept=application/json, text/plain, */*
    Create Session    API     ${api_gateway_url}     headers=${headers}    verify=True
    ${response}=     Get Request    API    /v2/merchants/branch/retail/get-by-merchant
    log    ${response.text}
    Should Be Equal As Strings    ${response.status_code}    200
    [Return]      ${response}