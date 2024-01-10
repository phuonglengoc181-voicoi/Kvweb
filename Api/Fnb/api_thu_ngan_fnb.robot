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
API get thông tin đơn hàng theo thời gian đặt hàng
    [Documentation]    ${order_time} định dạng ví dụ như 15:48, get trong giao diện chi tiết đơn hàng
    [Arguments]    ${order_time}
    ${headers1}=    Create Dictionary    Content-Type=application/json      Authorization=${bearertoken}     Retailer=${RETAILER_NAME}    Branchid=${BRANCH_ID}
    Create Session    ali    ${API_PARTNER_FNB}    headers=${headers1}       timeout=${timeout}     max_retries=${max_retries}
    ${resp}=    Get Request    ali   /my-kiot/fetch-orders?lastimeSync=${order_time}&partnerType=3        headers=${headers1}
    Log    ${resp.text}
    Log    ${resp.json()}
    Should Be Equal As Strings    ${resp.status_code}    200
    [Return]    ${resp}