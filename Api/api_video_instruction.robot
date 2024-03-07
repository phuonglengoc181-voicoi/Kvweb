*** Settings ***
Library           Collections
Library           JSONLibrary
Library           RequestsLibrary
Library           String
Library           StringFormat
Library           BuiltIn

*** Keywords ***
API lấy danh sách video hướng dẫn theo chủ đề
    [Documentation]    ${categoryCode} là param tương ứng với các left menu trong admin merchant
    [Arguments]    ${categoryCode}=product
    ${headers}     Create Dictionary        Authorization=${bearer_token}    Accept=application/json
    Create Session    API     ${api_gateway_kvw}     headers=${headers}    verify=True
    ${response}=     Get Request    API    /v2/merchants/video-instruction/category/${categoryCode}
    log    ${response.text}
    Should Be Equal As Strings    ${response.status_code}    200
    [Return]      ${response}

API get video ID
    [Documentation]    ${categoryCode} là param tương ứng với các left menu trong admin merchant
    [Arguments]    ${categoryCode}=product
    ${response}    API lấy danh sách video hướng dẫn theo chủ đề    ${categoryCode}
    ${video_id}    get value from json      ${response.json()}    $.data.._id
    ${video_id}    set variable    ${video_id}[0]
    [Return]    ${video_id}

API get thông tin chi tiết một video hướng dẫn
    [Documentation]    ${categoryCode} là param tương ứng với các left menu trong admin merchant
    [Arguments]    ${categoryCode}=product
    ${video_id}    API get video ID    ${categoryCode}
    ${headers}     Create Dictionary        Authorization=${bearer_token}    Accept=application/json
    Create Session    API     ${api_gateway_kvw}     headers=${headers}    verify=True
    ${response}=     Get Request    API    /v2/merchants/video-instruction/${video_id}
    log    ${response.text}
    Should Be Equal As Strings    ${response.status_code}    200
    [Return]      ${response}

