*** Settings ***
Library           Collections
Library           JSONLibrary
Library           RequestsLibrary
Library           String
Library           StringFormat
Library           BuiltIn
Resource          ../../Resources/Environment_Data/Env_Product/${env}.robot

*** Variables ***

*** Keywords ***
Get thông tin cửa hàng trên theme FnB
    ${headers1}=    Create Dictionary    Content-Type=application/json
    Create Session    ali    ${api_gateway_kvw}    headers=${headers1}       timeout=${timeout}     max_retries=${max_retries}
    ${resp}=    Post Request    ali    /v1/fnb/consumer/theme/storefront/${merchant_id}/${branch_id_theme}/_all
    Log    ${resp.text}
    Log    ${resp.json()}
    Should Be Equal As Strings    ${resp.status_code}    200
    [Return]    ${resp}