*** Settings ***
Library           Collections
Library           JSONLibrary
Library           RequestsLibrary
Library           String
Library           StringFormat
Library           BuiltIn

*** Keywords ***
API get danh sách theme
    ${headers}     Create Dictionary        Authorization=${bearer_token}    Accept=application/json
    Create Session    API     ${api_gateway_kvw}     headers=${headers}    verify=True
    ${response}=     Get Request    API    /v2/merchants/landing-page/theme/list
    log    ${response.text}
    Should Be Equal As Strings    ${response.status_code}    200
    [Return]      ${response}

API get thông tin chi tiết theme
    [Arguments]    ${ten_theme}
    ${response}    API get danh sách theme
    ${id_theme}    get value from json    ${response.json()}    $.themes.fashion[?(@.name=='Thời trang D-Concept')].id
    ${headers}     Create Dictionary        Authorization=${bearer_token}    Accept=application/json
    Create Session    API     ${api_gateway_kvw}     headers=${headers}    verify=True
    ${response}=     Get Request    API    /v2/merchants/landing-page/theme/${id_theme}[0]
    log    ${response.text}
    Should Be Equal As Strings    ${response.status_code}    200
    [Return]      ${response}

