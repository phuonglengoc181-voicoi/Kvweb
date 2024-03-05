*** Settings ***
Library           Collections
Library           JSONLibrary
Library           RequestsLibrary
Library           String
Library           StringFormat
Library           BuiltIn
Resource          ../../Resources/Environment_Data/Env_Product/${env}.robot
Resource          api_thiet_lap_gia_fnb.robot

*** Variables ***

*** Keywords ***
API lấy product list
    ${headers1}=    Create Dictionary    Content-Type=application/json      Authorization=${bearertoken}
    ${body}    set variable
    Create Session    ali    ${api_gateway_kvw}    headers=${headers1}       timeout=${timeout}     max_retries=${max_retries}
    ${resp}=    Get Request    ali   /v2/merchants/fnb/products       headers=${headers1}
    Log    ${resp.text}
    Log    ${resp.json()}
    Should Be Equal As Strings    ${resp.status_code}    200
    [Return]    ${resp}

