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
API get thông tin bảng giá
    ${headers1}=    Create Dictionary    Content-Type=application/json      Authorization=${bearertoken}
    Create Session    ali    ${api_gateway_kvw}    headers=${headers1}       timeout=${timeout}     max_retries=${max_retries}
    ${resp}=    Get Request    ali   /v2/merchants/fnb/price-formula/list        headers=${headers1}
    Log    ${resp.text}
    Log    ${resp.json()}
    Should Be Equal As Strings    ${resp.status_code}    200
    [Return]    ${resp}

API cập nhật bảng giá
    [Documentation]    chọn bảng giá thiết lập
    [Arguments]     ${ten_bang_gia}
    ${id_bang_gia}    Get id bảng giá theo tên bảng giá trên emenu    ${ten_bang_gia}
    ${headers1}=    Create Dictionary    Content-Type=application/json      Authorization=${access_token}     Retailer=${RETAILER_NAME}    Branchid=${BRANCH_ID}
    ${body}    set variable    { "emenu_price_formula_id": ${id_bang_gia}, "emenu_price_formula_name": "${ten_bang_gia}", "web_order_price_formula_id": ${id_bang_gia}, "web_order_price_formula_name": "${ten_bang_gia}" }
    Create Session    ali    ${api_gateway_kvw}    headers=${headers1}       timeout=${timeout}     max_retries=${max_retries}
    ${resp}=    Post Request    ali   /v2/merchants/fnb/price-formula/update       headers=${headers1}    data=${body}
    log    ${body}
    Log    ${resp.text}
    Log    ${resp.json()}
    Should Be Equal As Strings    ${resp.status_code}    201
    [Return]    ${resp}

API get thông tin gian hàng fnb
    ${headers1}=    Create Dictionary    Content-Type=application/json      Authorization=${bearertoken}
    Create Session    ali    ${api_gateway_kvw}    headers=${headers1}       timeout=${timeout}     max_retries=${max_retries}
    ${resp}=    Get Request    ali   /v2/merchants/fnb/overview        headers=${headers1}
    Log    ${resp.text}
    Log    ${resp.json()}
    Should Be Equal As Strings    ${resp.status_code}    200
    [Return]    ${resp}

API tắt emenu/weborder gian hàng fnb
    [Documentation]    ${partnerType}= emenu/weborder
    [Arguments]    ${partnerType}=emenu
    ${headers1}=    Create Dictionary    accept=application/json, text/plain, */*      Authorization=${bearertoken}     content-type=application/json
    ${body}    set variable    {"status":false,"partnerType":"${partnerType}"}
    Create Session    ali    ${api_gateway_kvw}    headers=${headers1}       timeout=${timeout}     max_retries=${max_retries}
    ${resp}=    Post Request    ali   /v2/merchants/fnb/deactive       headers=${headers1}    data=${body}
    log    ${body}
    Log    ${resp.text}
    Log    ${resp.json()}
    Should Be Equal As Strings    ${resp.status_code}    201
    [Return]    ${resp}

API kích hoạt emenu/weborder gian hàng fnb
    [Documentation]    ${partnerType}= emenu/weborder
    [Arguments]    ${partnerType}=emenu
    ${headers1}=    Create Dictionary    Content-Type=application/json      Authorization=${bearertoken}     Retailer=${RETAILER_NAME}    Branchid=${BRANCH_ID}
    ${body}    set variable    { "partnerType": "${partnerType}", "status": true }
    Create Session    ali    ${api_gateway_kvw}    headers=${headers1}       timeout=${timeout}     max_retries=${max_retries}
    ${resp}=    Post Request    ali   /v2/merchants/fnb/active       headers=${headers1}    data=${body}
    log    ${body}
    Log    ${resp.text}
    Log    ${resp.json()}
    Should Be Equal As Strings    ${resp.status_code}    201
    [Return]    ${resp}

API get danh sách theme fnb
    ${headers1}=    Create Dictionary    Content-Type=application/json      Authorization=${bearertoken}
    Create Session    ali    ${api_gateway_kvw}    headers=${headers1}       timeout=${timeout}     max_retries=${max_retries}
    ${resp}=    Get Request    ali   /v2/merchants/fnb/onboarding/theme/list       headers=${headers1}
    Log    ${resp.text}
    Log    ${resp.json()}
    Should Be Equal As Strings    ${resp.status_code}    200
    [Return]    ${resp}

API get thông tin merchant và branch mothod
    ${headers1}=    Create Dictionary    Content-Type=application/json      Authorization=${bearertoken}
    Create Session    ali    ${api_gateway_kvw}    headers=${headers1}       timeout=${timeout}     max_retries=${max_retries}
    ${resp}=    Get Request    ali   /v2/merchants/fnb/onboarding/branch/info       headers=${headers1}
    Log    ${resp.text}
    Log    ${resp.json()}
    Should Be Equal As Strings    ${resp.status_code}    200
    [Return]    ${resp}

API lấy thông tin bảng giá
    ${headers1}=    Create Dictionary    Content-Type=application/json      Authorization=${bearertoken}
    Create Session    ali    ${api_gateway_kvw}    headers=${headers1}       timeout=${timeout}     max_retries=${max_retries}
    ${resp}=    Get Request    ali   /v2/merchants/fnb/category/list       headers=${headers1}
    Log    ${resp.text}
    Log    ${resp.json()}
    Should Be Equal As Strings    ${resp.status_code}    200
    [Return]    ${resp}

API upgrade website lên Ver 2.0
    ${headers1}=    Create Dictionary    Content-Type=application/json      Authorization=${bearertoken}
    Create Session    ali    ${api_gateway_kvw}    headers=${headers1}       timeout=${timeout}     max_retries=${max_retries}
    ${body}    set variable    {"retailerId": ${retailer_id}}
    ${resp}=    Post Request    ali   /v2/merchants/fnb/upgrade-to-v2    headers=${headers1}    data=${body}
    Log    ${resp.json()}
    Should Be Equal As Strings    ${resp.status_code}    201
    [Return]    ${resp}

API downgrade website về Ver 1.0
    ${headers1}=    Create Dictionary    Content-Type=application/json      Authorization=${bearertoken}
    ${body}    set variable    {"retailerId": ${retailer_id}}
    Create Session    ali    ${api_gateway_kvw}    headers=${headers1}       timeout=${timeout}     max_retries=${max_retries}
    ${resp}=    Post Request    ali   /v2/merchants/fnb/downgrade-to-v1       headers=${headers1}    data=${body}
    Log    ${resp.json()}
    Should Be Equal As Strings    ${resp.status_code}    201
    [Return]    ${resp}

API get thông tin gói của merchant fnb
    ${headers1}=    Create Dictionary    Content-Type=application/json      Authorization=${bearertoken}
    Create Session    ali    ${api_gateway_kvw}    headers=${headers1}       timeout=${timeout}     max_retries=${max_retries}
    ${resp}=    Get Request    ali   /v2/merchants/package/state       headers=${headers1}
    Log    ${resp.text}
    Log    ${resp.json()}
    Should Be Equal As Strings    ${resp.status_code}    200
    [Return]    ${resp}