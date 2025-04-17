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
Get BearerToken FnB from API
    [Arguments]    ${account}
    [Timeout]    5 minutes
    # post to get bearer token
    Run Keyword If    '${account}'=='admin'    Set Global Variable    \${USER_NAME}    ${USER_ADMIN}      ELSE      Set Global Variable    \${USER_NAME}    ${USER_ND}
    ${credential}=    Create Dictionary    UserName=${USER_NAME}    Password=${USER_PASSWORD}   Provider=credentials    IsManageLogin=false
    ${headers1}=    Create Dictionary    Content-Type=application/json    Retailer=${RETAILER_NAME}
    Create Session    ali    ${URL}    headers=${headers1}       timeout=${timeout}     max_retries=${max_retries}
    ${resp}=    Post Request    ali    /api/users/auth-login?format=json    data=${credential}
    Log    ${resp.text}
    Log    ${resp.json()}
    Should Be Equal As Strings    ${resp.status_code}    200
    Log    ${resp.cookies}
    ${bearertoken}    Get Value From Json    ${resp.json()}    $..BearerToken
    Log    ${bearertoken}
#    ${bearertoken}=    Evaluate    ${bearertoken}[0] if ${bearertoken} else 0    modules=random, sys
    ${bearertoken}    set variable if     ${bearertoken}    ${bearertoken}[0]    0
    ${bearertoken}=    Catenate    Bearer    ${bearertoken}
    Log    ${bearertoken}
    Return From Keyword    ${bearertoken}    ${resp.cookies}

Get BearerToken FnB as suite variable
    [Arguments]    ${account}
    ${bearertoken}    ${resp.cookies}    wait until keyword succeeds    ${retry}x   1s    Get BearerToken FnB from API   ${account}
    Set Suite Variable    \${bearertoken}    ${bearertoken}
    Set Suite Variable    \${resp.cookies}    ${resp.cookies}
    Return From Keyword    ${bearertoken}    ${resp.cookies}
Get accessToken login by FnB from API
    [Arguments]    ${bearertoken}
    [Timeout]    5 minutes
    ${headers1}=    Create Dictionary    Content-Type=application/json      Authorization=${bearertoken}
    Create Session    ali    ${api_gateway_kvw}    headers=${headers1}       timeout=${timeout}     max_retries=${max_retries}
    ${resp}=    Post Request    ali    /v2/auth/admin/login-by-fnb
    Log    ${resp.text}
    Log    ${resp.json()}
    Should Be Equal As Strings    ${resp.status_code}    200
    Log    ${resp.cookies}
    ${access_token}    Get Value From Json    ${resp.json()}    $..access_token
    Log    ${access_token}
    ${access_token}    set variable if     ${access_token}    ${access_token}[0]    0
    ${access_token}    catenate    Bearer    ${access_token}
    Log    ${access_token}
    Return From Keyword    ${access_token}    ${resp.cookies}

Get accessToken login by FnB as suite variable
    [Arguments]    ${account}
    ${bearertoken}  ${resp.cookies}    Get BearerToken FnB as suite variable    ${account}
    ${access_token_value}    ${resp.cookies}    wait until keyword succeeds    ${retry}x   1s    Get accessToken login by FnB from API   ${bearertoken}
    Set Suite Variable    \${access_token}    ${access_token_value}
    Set Suite Variable    \${resp.cookies}    ${resp.cookies}
    log    ${RETAILER_NAME}