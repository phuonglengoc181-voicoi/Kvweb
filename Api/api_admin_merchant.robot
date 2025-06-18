*** Settings ***
Resource    api_access.robot
*** Keywords ***
Get thông tin cửa hàng
    ${header}    Create Dictionary    Authorization=${bearertoken}
    Create Session    lolo    ${api_gateway_url}         verify=True   timeout=${timeout}     max_retries=${max_retries}
    ${endpoint}    set variable if      '${platform}'=='retail'    /v1/${platform}/branch/info        /v2/merchants/${platform}/onboarding/branch/info
    ${resp1}=    RequestsLibrary.Get Request    lolo    ${endpoint}                 headers=${header}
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

get pricebook info trong thiết lập hàng hóa
    ${headers}     Create Dictionary    Authorization=${bearer_token}    content-type=application/json;charset=utf-8
    Create Session    API     ${api_gateway_url}     headers=${headers}    verify=True
    ${response}=     Get Request    API    /v1/retail/merchant/price-book/info
    log    ${response.text}
    Should Be Equal As Strings    ${response.status_code}    200
    [Return]      ${response}

Get promotion_formula_id theo tên bảng giá khuyến mại
    [Arguments]    ${ten_bang_gia}
    FOR    ${i}    IN RANGE    ${retry}
        ${response}    get pricebook info trong thiết lập hàng hóa
        ${promotion_formula_id}     get value from json    ${response.json()}    $.response.*[?(@.name=="${ten_bang_gia}")].id
        ${check}    ${promotion_formula_id}    run keyword and ignore error     set variable     ${promotion_formula_id}[0]
        run keyword if     '${i}'=='4'    fail
        exit for loop if   '${check}'=='PASS'
        sleep    10s
    END
    [Return]    ${promotion_formula_id}

Kiểm tra bảng giá khuyến mại đang áp dụng trong thiết lập hàng hóa theo tên bảng giá
    [Arguments]    ${ten_bang_gia}
    FOR    ${i}    IN RANGE    ${retry}
        ${id_bang_gia_km}    Get promotion_formula_id theo tên bảng giá khuyến mại    ${ten_bang_gia}
        ${response}    Get thông tin cửa hàng
        ${promotion_formula_id}    get value from json      ${response.json()}    $..promotion_formula_id
        ${status}    ${promotion_formula_id}    run keyword and ignore error    set variable    ${promotion_formula_id}[0]
        ${check}    run keyword and return status    should be equal    ${promotion_formula_id}    ${id_bang_gia_km}
        run keyword if     '${i}'=='4'    fail
        exit for loop if   ${check}
        sleep    5s
    END

Kiểm tra chưa chọn bảng giá khuyến mại trong thiết lập hàng hóa
    FOR    ${i}    IN RANGE    ${retry}
        ${response}    Get thông tin cửa hàng
        ${promotion_formula_id}    get value from json      ${response.json()}    $..promotion_formula_id
        ${promotion_formula_id}    set variable    ${promotion_formula_id}[0]
        ${check}    run keyword and return status    should be empty    ${promotion_formula_id}
        exit for loop if   ${check}
        sleep    5s
    END

API Chọn bảng giá khuyến mại trong thiết lập hàng hóa
    [Arguments]     ${ten_bang_gia}
    ${response}    get pricebook info trong thiết lập hàng hóa
    ${promotion_formula_id}    get value from json       ${response.json()}    $..response.*[?(@.name=="${ten_bang_gia}")].id
    ${promotion_formula_id}    set variable    ${promotion_formula_id}[0]
    ${headers}     Create Dictionary    Authorization=${bearer_token}    content-type=application/json;charset=utf-8
    ${body}    catenate    {"is_stocked":false,"price_formula_id":"","promotion_formula_id":"${promotion_formula_id}","amount_sale":"tonkho_dathang","product_type_displayed":[2,3],"branch_sync_ref_id":${BRANCH_ID},"allow_order_when_out_stock":true}
    log    ${body}
    Create Session    API     ${api_gateway_url}     headers=${headers}    verify=True
    ${response}=     Put Request    API     /v2/merchants/branch/retail/settings    data=${body}
    log    ${response.text}
    Should Be Equal As Strings    ${response.status_code}    200
    [Return]      ${response}

Chọn bảng giá khuyến mại trong thiết lập hàng hóa
    [Arguments]     ${ten_bang_gia}
    FOR  ${i}  IN RANGE    ${retry}
        ${check}    run keyword and return status    API Chọn bảng giá khuyến mại trong thiết lập hàng hóa    ${ten_bang_gia}
        exit for loop if    ${check}
        sleep    ${retry_interval}
    END

API Chọn bảng giá bán từ chi nhánh đồng bộ trong thiết lập đồng bộ
    [Arguments]     ${ten_bang_gia}
    ${response}    get pricebook info trong thiết lập hàng hóa
    ${price_formula_id}    get value from json       ${response.json()}    $..response.*[?(@.name=="${ten_bang_gia}")].id
    ${price_formula_id}    set variable    ${price_formula_id}[0]
    ${headers}     Create Dictionary    Authorization=${bearer_token}    content-type=application/json;charset=utf-8
    ${body}    catenate    {"is_stocked":true,"price_formula_id":"${price_formula_id}","promotion_formula_id":"","amount_sale":"tonkho_dathang","product_type_displayed":[2,3],"branch_sync_ref_id":${BRANCH_ID},"allow_order_when_out_stock":false}
    log    ${body}
    Create Session    API     ${api_gateway_url}     headers=${headers}    verify=True
    ${response}=     Put Request    API     /v2/merchants/branch/retail/settings    data=${body}
    log    ${response.text}
    Should Be Equal As Strings    ${response.status_code}    200
    [Return]      ${response}

Chọn bảng giá bán từ chi nhánh đồng bộ trong thiết lập đồng bộ
    [Arguments]     ${ten_bang_gia}
    FOR  ${i}  IN RANGE    ${retry}
        ${check}    run keyword and return status    API Chọn bảng giá bán từ chi nhánh đồng bộ trong thiết lập đồng bộ    ${ten_bang_gia}
        exit for loop if    ${check}
        sleep    ${retry_interval}
    END