*** Settings ***
Library           Collections
Library           JSONLibrary
Library           RequestsLibrary
Library           String
Library           StringFormat
Library           BuiltIn

*** Keywords ***
API reset merchant data
    [Documentation]    Khi chưa onboard website thì ko có data merchant nên gọi api này sẽ lỗi 400
    [Arguments]    ${merchant_name}     ${platform}
    ${headers}     Create Dictionary        content-type=application/json
    ${body}    set variable    { "merchantName": "${merchant_name}", "platform": "${platform}" }
    Create Session    API     ${api_gateway_kvw}     headers=${headers}    verify=True
    ${response}     Post Request    API    /v2/merchants/migration/reset-merchant-data     data=${body}
    log    ${response.text}
    Should Be Equal As Strings    ${response.status_code}    201
    [Return]      ${response}







