*** Settings ***
Library           Collections
Library           JSONLibrary
Library           RequestsLibrary
Library           String
Library           StringFormat
Library           BuiltIn

*** Keywords ***
API search product Kvweb
    [Documentation]    truyền vào key search màn danh sách hàng hóa
    [Arguments]    ${product}
    ${headers}     Create Dictionary        content-type=application/json
    ${body}    set variable    {"filters":{},"perPage":5,"page":1,"searchTerm":"${product}"}
    Create Session    API     ${api_gateway_kvw}     headers=${headers}    verify=True
    ${response}     Post Request    API    /v2/merchants/retail/products     data=${body}
    log    ${response.text}
    Should Be Equal As Strings    ${response.status_code}    201
    [Return]      ${response}