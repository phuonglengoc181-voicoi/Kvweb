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
API update ngôn ngữ và tiền tệ FnB
    [Arguments]     ${ngon_ngu_add_them}=null    ${tien_te}=VND    ${ngon_ngu_mac_dinh}=vi
    ${headers1}=    Create Dictionary    Content-Type=application/json      Authorization=${bearer_token}
    ${languages}    set variable if    '${ngon_ngu_add_them}'=='null'    ["vi"]     ["vi","${ngon_ngu_add_them}"]
    ${body}    set variable    {"currency":"${tien_te}","language":"${ngon_ngu_mac_dinh}","languages":${languages}}
    Create Session    ali    ${api_gateway_kvw}    headers=${headers1}       timeout=${timeout}     max_retries=${max_retries}
    ${resp}=    Put Request    ali    /v2/merchants/branch/language-currency    data=${body}
    Log    ${resp.text}
    Log    ${resp.json()}
    Should Be Equal As Strings    ${resp.status_code}    200
    [Return]    ${resp}