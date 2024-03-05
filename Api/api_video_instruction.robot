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


