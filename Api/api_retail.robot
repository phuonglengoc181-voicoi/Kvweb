*** Settings ***
Library           DateTime
Library           Collections
Library           JSONLibrary
Library           RequestsLibrary
Library           String
Library           StringFormat
Library           BuiltIn
Resource          api_merchants.robot

*** Keywords ***
API get danh sách theme retail
    [Documentation]    API này trả về cả current theme
    ${headers}     Create Dictionary        Authorization=${bearer_token}    Accept=application/json
    Create Session    API     ${api_gateway_url}     headers=${headers}    verify=True
    ${response}=     Get Request    API    /v2/merchants/retail/onboarding/theme/list
    log    ${response.text}
    Should Be Equal As Strings    ${response.status_code}    200
    [Return]      ${response}

API get list theme retail
    ${headers}     Create Dictionary        Authorization=${bearer_token}    Accept=application/json
    Create Session    API     ${api_gateway_url}     headers=${headers}    verify=True
    ${response}=     Get Request    API    /v2/merchants/retail/onboarding/landing-page/theme/list
    log    ${response.text}
    Should Be Equal As Strings    ${response.status_code}    200
    [Return]      ${response}

API get thông tin merchant và branch
    ${headers}     Create Dictionary        Authorization=${bearer_token}    Accept=application/json
    Create Session    API     ${api_gateway_url}     headers=${headers}    verify=True
    ${response}=     Get Request    API    /v2/merchants/retail/onboarding/branch/info
    log    ${response.text}
    Should Be Equal As Strings    ${response.status_code}    200
    [Return]      ${response}

API post thông tin merchant và branch
    ${headers}     Create Dictionary        Authorization=${bearer_token}    Accept=application/json
    Create Session    API     ${api_gateway_url}     headers=${headers}    verify=True
    ${response}=     Post Request    API    /v2/merchants/retail/onboarding/branch/info
    log    ${response.text}
    Should Be Equal As Strings    ${response.status_code}    201
    [Return]      ${response}

API cập nhật trường current_step_onboarding
    ${headers}     Create Dictionary        Authorization=${bearer_token}    Accept=application/json
    Create Session    API     ${api_gateway_url}     headers=${headers}    verify=True
    ${response}=     Post Request    API    /v2/merchants/retail/onboarding/branch/update-step-onboarding
    log    ${response.text}
    Should Be Equal As Strings    ${response.status_code}    201
    [Return]      ${response}

API cập nhật thông tin branch
    [Documentation]    Onboarding
    ${headers}     Create Dictionary        Authorization=${bearer_token}    Accept=application/json
    Create Session    API     ${api_gateway_url}     headers=${headers}    verify=True
    ${response}=     Post Request    API    /v2/merchants/retail/onboarding/branch/update
    log    ${response.text}
    Should Be Equal As Strings    ${response.status_code}    201
    [Return]      ${response}

API get trạng thái đồng bộ
    ${headers}     Create Dictionary        Authorization=${bearer_token}    Accept=application/json
    Create Session    API     ${api_gateway_url}     headers=${headers}    verify=True
    ${response}=     Get Request    API    /v2/merchants/retail/onboarding/branch/sync-state
    log    ${response.text}
    Should Be Equal As Strings    ${response.status_code}    200
    [Return]      ${response}

API get danh sách popup
    ${headers}     Create Dictionary        Authorization=${bearer_token}    Accept=application/json
    Create Session    API     ${api_gateway_url}     headers=${headers}    verify=True
    ${response}=     Get Request    API    /v2/merchants/retail/popup?page=1&perPage=100
    log    ${response.text}
    Should Be Equal As Strings    ${response.status_code}    200
    [Return]      ${response}

API kiểm tra trùng tên popup
    ${headers}     Create Dictionary        Authorization=${bearer_token}    Accept=application/json
    Create Session    API     ${api_gateway_url}     headers=${headers}    verify=True
    ${response}=     Get Request    API    /v2/merchants/retail/popup/check-duplicate-name
    log    ${response.text}
    Should Be Equal As Strings    ${response.status_code}    200
    [Return]      ${response}

API tạo mới popup
    [Documentation]    quá tháng 8/2024 thì xem lại end_date vì đang hardcode chỗ này
    [Arguments]    ${ten_popup}=random
    ${random}     generate random string     10     [LETTERS][NUMBERS]
    ${ten_popup}     set variable if        '${ten_popup}'=='random'    ${random}       ${ten_popup}
    ${time}  get current date
    ${date}  convert date      ${time}    epoch
    ${headers}     Create Dictionary        Authorization=${bearer_token}    Content-Type=application/json    Accept=application/json, text/plain, */*
    ${body}    catenate    {"name":"${ten_popup}","thumbnail":"https://cdn-prod.mykiot.vn/merchant/6e671ae6b69f3f92bd52d6d90d3f16e5/cropped/1707126019/crop-file.png","url":"https://dantri.com.vn/","type":0,"start_date":1717839480,"end_date":1724578680}
    Create Session    API     ${api_gateway_url}     headers=${headers}    verify=True
    ${response}=     Post Request    API    /v2/merchants/retail/popup/store        data=${body}
    log    ${response.text}
    Should Be Equal As Strings    ${response.status_code}    201
    set test variable    ${ten_popup}    ${ten_popup}
    [Return]      ${response}

API xóa popup
    [Arguments]    ${ten_popup}
    ${response}    API get danh sách popup
    ${popup_id}    get value from json      ${response.json()}    $..data[?(@.name=="${ten_popup}")]._id
    ${popup_id}    set variable    ${popup_id}[0]
    ${headers}     Create Dictionary        Authorization=${bearer_token}    Content-Type=application/json    Accept=application/json, text/plain, */*
    Create Session    API     ${api_gateway_url}     headers=${headers}    verify=True
    ${response}=     Delete Request    API    /v2/merchants/retail/popup/${popup_id}
    log    ${response.text}
    Should Be Equal As Strings    ${response.status_code}    200
    [Return]      ${response}

API get chi tiết popup
    [Arguments]    ${ten_popup}
    ${response}    API get danh sách popup
    ${popup_id}    get value from json      ${response.json()}    $..data[?(@.name=="${ten_popup}")]._id
    ${popup_id}    set variable    ${popup_id}[0]
    ${headers}     Create Dictionary        Authorization=${bearer_token}    Content-Type=application/json    Accept=application/json, text/plain, */*
    Create Session    API     ${api_gateway_url}     headers=${headers}    verify=True
    ${response}=     Get Request    API    /v2/merchants/retail/popup/${popup_id}
    log    ${response.text}
    Should Be Equal As Strings    ${response.status_code}    200
    [Return]      ${response}

API get chi tiết popup đang hoạt động dành cho theme
    ${merchant_id}    Get merchant id
    ${headers}     Create Dictionary        Authorization=${bearer_token}    Content-Type=application/json    Accept=application/json, text/plain, */*
    Create Session    API     ${api_gateway_url}     headers=${headers}    verify=True
    ${response}=     Get Request    API    /v2/merchants/retail/popup/${merchant_id}/get-popup-active
    log    ${response.text}
    Should Be Equal As Strings    ${response.status_code}    200
    [Return]      ${response}

API cập nhật tên popup
    [Arguments]    ${ten_popup_cu}    ${ten_popup_moi}=random
    ${resp}    API get chi tiết popup    ${ten_popup_cu}
    ${popup_id}    get value from json      ${resp.json()}    $.._id
    ${end_date}    get value from json    ${resp.json()}    $..end_date
    ${start_date}    get value from json    ${resp.json()}    $..start_date
    ${thumbnail}    get value from json    ${resp.json()}    $..thumbnail
    ${type}    get value from json    ${resp.json()}    $..type
    ${url}    get value from json    ${resp.json()}    $..url
    ${random}     generate random string     10     [LETTERS][NUMBERS]
    ${ten_popup_moi}     set variable if        '${ten_popup_moi}'=='random'    ${random}       ${ten_popup_moi}
    ${headers}     Create Dictionary        Authorization=${bearer_token}    Content-Type=application/json    Accept=application/json, text/plain, */*
    ${body}    catenate    {"name":"${ten_popup_moi}","thumbnail":"${thumbnail}[0]","url":"${url}[0]","type":${type}[0],"start_date":${start_date}[0],"end_date":${end_date}[0]}
    Create Session    API     ${api_gateway_url}     headers=${headers}    verify=True
    ${response}=     Post Request    API    /v2/merchants/retail/popup/${popup_id}[0]/update        data=${body}
    log    ${response.text}
    Should Be Equal As Strings    ${response.status_code}    201
    set test variable    ${ten_popup_moi}    ${ten_popup_moi}
    [Return]      ${response}

