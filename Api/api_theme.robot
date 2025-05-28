*** Settings ***
Resource    api_access.robot
*** Keywords ***
Áp dụng giao diện Mỹ phẩm chính hãng Saki
    ${headers}     Create Dictionary    Authorization=${bearer_token}    Accept=application/json, text/plain, */*
    Create Session    API     ${api_gateway_url}     headers=${headers}    verify=True
    ${response}=     Post Request    API    /v1/retail/merchant/apply-theme/cosmetic_3
    log    ${response.text}
    Should Be Equal As Strings    ${response.status_code}    200
    [Return]      ${response}

Áp dụng giao diện Tạp hóa MINIMARK
    ${check1}    run keyword and return status    should contain    ${api_gateway_url}    dev
    ${check2}    run keyword and return status    should contain    ${api_gateway_url}    stg
    ${theme_id}    run keyword if    ${check1}    set variable    64acdb5610b350884a23a656    ELSE IF    ${check2}      set variable    64a63e92a901ac3553e24eb4    ELSE   set variable    64ad7eb8d6f98616cd927700
    ${headers}     Create Dictionary    Authorization=${bearer_token}    content-type=application/json
    Create Session    API     ${api_gateway_url}     headers=${headers}    verify=True
    ${body}    set variable    {}
    ${response}=     Put Request    API    /v2/page-builder/apply/${theme_id}    data=${body}
    log    ${response.text}
    Should Be Equal As Strings    ${response.status_code}    200
    [Return]      ${response}

Get danh sách nhóm hàng
    ${headers}     Create Dictionary    Authorization=${bearer_token}    Accept=application/json, text/plain, */*   Content-Type=application/json
    ${body}    set variable    {"perPage":500,"page":1}
    Create Session    API     ${api_gateway_kvw}     headers=${headers}    verify=True
    ${response}=     Post Request    API    /v1/retail/merchant/categories   data=${body}
    log    ${response.text}
    Should Be Equal As Strings    ${response.status_code}    200
    [Return]      ${response}

Điều chỉnh thứ tự cho nhóm hàng Nước ngọt lên đầu trang
    ${resp}     Get danh sách nhóm hàng
    ${list_category}     get value from json    ${resp.json()}      $.._id
    ${list_category}    convert to string    ${list_category}
    ${list_category}     remove string    ${list_category}    '${id_category_nuoc_ngot}',
    ${list_category}    replace string    ${list_category}     [    ['${id_category_nuoc_ngot}',
    ${list_category}    replace string    ${list_category}    '    "
    ${headers}     Create Dictionary    Authorization=${bearer_token}    Accept=application/json, text/plain, */*   Content-Type=application/json
    ${body}    set variable    {"category_order":${list_category}}
    Create Session    API     ${api_gateway_kvw}     headers=${headers}    verify=True
    ${response}=     Put Request    API    /v1/retail/merchant/categories/reorder-category   data=${body}
    log    ${response.text}
    Should Be Equal As Strings    ${response.status_code}    200
    [Return]      ${response}

Get theme info
    ${header}    Create Dictionary    Authorization=${bearertoken}
    Create Session    lolo    ${api_gateway_url}         verify=True   timeout=${timeout}     max_retries=${max_retries}
    ${resp1}=    RequestsLibrary.Get Request    lolo    /v2/merchants/${platform}/themes    headers=${header}
    Log   ${resp1.text}
    Should Be Equal As Strings    ${resp1.status_code}    200
    [Return]    ${resp1}

Get current theme id
    ${response}  Get theme info
    ${current_theme_id_retail}    get value from json    ${response.json()}      $..current_theme_id
    ${current_theme_id_fnb}    run keyword if    '${platform}'=='fnb'    get value from json    ${response.json()}      $..current_theme_id_weborder
    ${current_theme_id}    Run Keyword If    '${platform}'=='fnb'    Set Variable        ${current_theme_id_fnb}[0]      ELSE      Set Variable    ${current_theme_id_retail}[0]
    [Return]    ${current_theme_id}

Get current theme code
    ${response}  Get theme info
    ${current_theme_id}    get value from json    ${response.json()}      $..current_theme_id
    ${current_theme_id}    set variable    ${current_theme_id}[0]
    ${theme_code}    get value from json    ${response.json()}      $.themes.v2[?(@._id=="${current_theme_id}")].code
    ${theme_code}    set variable    ${theme_code}[0]
    [Return]    ${theme_code}

Get thông tin giao diện mới nhất trong page builder
    ${header}    Create Dictionary    Authorization=${bearertoken}    Accept=application/json, text/plain, */*
    Create Session    lolo    ${api_gateway_url}         verify=True   timeout=${timeout}     max_retries=${max_retries}
    ${resp}=    RequestsLibrary.Get Request    lolo    /v2/page-builder/themes    headers=${header}
    Log   ${resp.text}
    Should Be Equal As Strings    ${resp.status_code}    200
    [Return]    ${resp}

Get thông tin themes trong kho lưu trữ giao diện page builder
    ${header}    Create Dictionary    Authorization=${bearertoken}    Accept=application/json, text/plain, */*
    Create Session    lolo    ${api_gateway_url}         verify=True   timeout=${timeout}     max_retries=${max_retries}
    ${resp}=    RequestsLibrary.Get Request    lolo    /v2/page-builder/storage    headers=${header}
    Log   ${resp.text}
    Should Be Equal As Strings    ${resp.status_code}    200
    [Return]    ${resp}