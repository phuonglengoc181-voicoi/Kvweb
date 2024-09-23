*** Settings ***
Resource    api_access.robot
Resource    api_thietlap.robot
*** Keywords ***
Thiết lập hiển thị hàng hóa và đặt hàng
    [Documentation]    không gọi trường hợp cả 2 option đều là true vì hệ thống không cho phép
    ...    ${product_type_displayed}=1 là hiển thị loại hàng combo - Đóng gói
    ...    ${product_type_displayed}=3 là hiển thị loại hàng Dịch vụ
    [Arguments]     ${chi_hien_thi_sp_con_hang_trong_kho}=false         ${dat_hang_khi_het_ton_kho}=true       ${hien_thi_sl_co_san}=false         ${product_type_displayed}=2,3
    Lấy thông tin cấu hình thiết lập quản lý giao dịch
    Tùy chọn cho phép đặt hàng khi hết tồn kho
    ${headers}     Create Dictionary    Authorization=${bearer_token}    content-type=application/json      Accept=application/json, text/plain, */*
    ${body}    catenate    {"is_stocked":${chi_hien_thi_sp_con_hang_trong_kho},"price_formula_id":"","promotion_formula_id":"","amount_sale":"tonkho_dathang","product_type_displayed":[${product_type_displayed}],"show_remain":${hien_thi_sl_co_san},"allow_order_when_out_stock":${dat_hang_khi_het_ton_kho}}
    log    ${body}
    Create Session    API     ${api_gateway_url}     headers=${headers}    verify=True
#    ${response}=     Put Request    API    /v1/retail/branch/setting     data=${body}
    ${response}=     Put Request    API    /v2/merchants/retail/setting/merchandise     data=${body}
    log    ${response.text}
    Should Be Equal As Strings    ${response.status_code}    200
    [Return]      ${response}

Get thông tin thiết lập web bán hàng
    ${headers}     Create Dictionary    Authorization=${bearer_token}    content-type=application/json;charset=utf-8
    Create Session    API     ${api_gateway_url}     headers=${headers}    verify=True
    ${response}=     Get Request    API    /v1/retail/branch/info
    log    ${response.text}
    Should Be Equal As Strings    ${response.status_code}    200
    [Return]      ${response}

Lấy thông tin trên web bán hàng
    [Documentation]    truyền vào handler_id của sản phẩm trên website
    [Arguments]    ${handler_id}
    ${resp}    Get thông tin thiết lập web bán hàng
    ${merchant_id}    get value from json    ${resp.json()}    $.merchant.id
    ${merchant_id}    set variable    ${merchant_id}[0]
    ${branch_id}      get value from json    ${resp.json()}    $.branch.id
    ${branch_id}    set variable    ${branch_id}[0]
    ${headers}     Create Dictionary    content-type=application/json;charset=utf-8
    ${body}    catenate    {"params":{"is_draft":false},"handler_id":"${handler_id}"}
    Create Session    API     ${api_gateway_url}     headers=${headers}    verify=True
    ${response}=     Post Request    API    /v2/retail/consumer/theme/storefront/${merchant_id}/${branch_id}/${location_id_chi_nhanh_trung_tam}     data=${body}
    log    ${response.text}
    Should Be Equal As Strings    ${response.status_code}    200
    [Return]      ${response}