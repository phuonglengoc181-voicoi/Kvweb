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
API get danh sách tables của merchant
    ${headers1}=    Create Dictionary    Content-Type=application/json      Authorization=${bearertoken}
    Create Session    ali    ${api_gateway_kvw}    headers=${headers1}       timeout=${timeout}     max_retries=${max_retries}
    ${resp}=    Get Request    ali   /v2/merchants/tables       headers=${headers1}
    Log    ${resp.text}
    Log    ${resp.json()}
    Should Be Equal As Strings    ${resp.status_code}    200
    [Return]    ${resp}

API lấy QR code của một bàn
    [Arguments]    ${ten_ban}
    ${resp}    API get danh sách tables của merchant
    ${location_id}    get value from json    ${resp.json()}     $..data[?(@.name=='${ten_ban}')]._id
    ${location_id}    set variable    ${location_id}[0]
    ${headers1}=    Create Dictionary    Content-Type=application/json      Authorization=${bearertoken}
    Create Session    ali    ${api_gateway_kvw}    headers=${headers1}       timeout=${timeout}     max_retries=${max_retries}
    ${resp}=    Get Request    ali   /v2/merchants/tables/get-qrcode/${location_id}       headers=${headers1}
    Log    ${resp.text}
    Log    ${resp.json()}
    Should Be Equal As Strings    ${resp.status_code}    200
    [Return]    ${resp}

API tải xuống tất cả mã QR
    ${headers1}=    Create Dictionary    Content-Type=application/json      Authorization=${bearertoken}
    Create Session    ali    ${api_gateway_kvw}    headers=${headers1}       timeout=${timeout}     max_retries=${max_retries}
    ${resp}=    Get Request    ali   /v2/merchants/tables/download-all-qrcode       headers=${headers1}
    Should Be Equal As Strings    ${resp.status_code}    200
    [Return]    ${resp}