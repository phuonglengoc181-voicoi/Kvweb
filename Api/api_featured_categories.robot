*** Settings ***
Library           Collections
Library           JSONLibrary
Library           RequestsLibrary
Library           String
Library           StringFormat
Library           BuiltIn

*** Keywords ***
API get danh sách tất cả các danh mục nổi bật
    ${headers}     Create Dictionary        Authorization=${bearer_token}    Accept=application/json
    Create Session    API     ${api_gateway_url}     headers=${headers}    verify=True
    ${response}=     Get Request    API    /v2/merchants/package/state
    log    ${response.text}
    Should Be Equal As Strings    ${response.status_code}    200
    [Return]      ${response}
