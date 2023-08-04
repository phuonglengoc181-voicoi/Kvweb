*** Settings ***
Resource    api_access.robot
*** Keywords ***
Get thông tin cửa hàng
    ${header}    Create Dictionary    Authorization=${bearertoken}
    Create Session    lolo    ${api_gateway_url}         verify=True   timeout=${timeout}     max_retries=${max_retries}
    ${resp1}=    RequestsLibrary.Get Request    lolo    /v1/retail/branch/info    headers=${header}
    Log   ${resp1.text}
    Should Be Equal As Strings    ${resp1.status_code}    200
    [Return]    ${resp1}

Tìm kiếm sản phẩm trong menu danh sách sản phẩm
    [Arguments]     ${keyword}
    ${headers}     Create Dictionary    Authorization=${bearer_token}    content-type=application/json;charset=utf-8
    ${body}    catenate    {"perPage":20,"page":1,"searchTerm":"${keyword}"}
    log    ${body}
    Create Session    API     ${api_gateway_url}     headers=${headers}    verify=True
    ${response}=     Post Request    API    /v1/retail/merchant/product/list     data=${body}
    log    ${response.text}
    Should Be Equal As Strings    ${response.status_code}    200
    [Return]      ${response}

Ẩn/hiện sản phẩm lên website
    [Documentation]    nhập keyword tìm kiếm sản phẩm, hiển thị = true, ko hiển thị = false
    [Arguments]     ${keyword}      ${ten_san_pham}    ${isDisplayed}=false
    ${response}     Tìm kiếm sản phẩm trong menu danh sách sản phẩm     ${keyword}
    ${_id}    Get Value From Json    ${response.json()}     $..listProductSKU[?(@.long_name=="${ten_san_pham}")]._id
    ${_id}    set variable    ${_id}[0]
    ${headers}     Create Dictionary    Authorization=${bearer_token}    content-type=application/json;charset=utf-8
    ${body}    catenate    {"arrayId":["${_id}"],"isDisplayed":${isDisplayed}}
    log    ${body}
    Create Session    API     ${api_gateway_url}     headers=${headers}    verify=True
    ${response}=     Post Request    API    /v1/retail/merchant/product/update-display     data=${body}
    log    ${response.text}
    Should Be Equal As Strings    ${response.status_code}    200
    [Return]      ${response}