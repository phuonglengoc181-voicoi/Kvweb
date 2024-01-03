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
API áp dụng theme Thực Đơn Cơ Bản KV
    ${headers1}=    Create Dictionary    Content-Type=application/json      Authorization=Bearer ${access_token}
    ${body}    set variable    {"themeId":"${id_theme_thuc_don_co_ban_KV}","color":"tangerine"}
    Create Session    ali    ${api_gateway_kvw}    headers=${headers1}       timeout=${timeout}     max_retries=${max_retries}
    ${resp}=    Post Request    ali    /v1/fnb/merchant/apply    data=${body}     headers=${headers1}
    Log    ${resp.text}
    Log    ${resp.json()}
    Should Be Equal As Strings    ${resp.status_code}    200
    [Return]    ${resp}