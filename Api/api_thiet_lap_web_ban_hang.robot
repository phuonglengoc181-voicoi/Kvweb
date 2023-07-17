*** Settings ***
Resource    api_access.robot
Resource    api_thietlap.robot
*** Keywords ***
Thiết lập hiển thị hàng hóa và đặt hàng
    [Documentation]    không gọi trường hợp cả 2 option đều là true vì hệ thống không cho phép
    [Arguments]     ${chi_hien_thi_sp_con_hang_trong_kho}=false         ${dat_hang_khi_het_ton_kho}=true
    Lấy thông tin cấu hình thiết lập quản lý giao dịch
    Tùy chọn cho phép đặt hàng khi hết tồn kho
    ${headers}     Create Dictionary    Authorization=${bearer_token}    content-type=application/json      Accept=application/json, text/plain, */*
    ${body}    catenate    {"is_stocked":${chi_hien_thi_sp_con_hang_trong_kho},"price_formula_id":"","promotion_formula_id":"","amount_sale":"tonkho_dathang","product_type_displayed":[2,3],"allow_order_when_out_stock":${dat_hang_khi_het_ton_kho}}
    log    ${body}
    Create Session    API     ${api_gateway_url}     headers=${headers}    verify=True
    ${response}=     Put Request    API    /v1/retail/branch/setting     data=${body}
    log    ${response.text}
    Should Be Equal As Strings    ${response.status_code}    200
    [Return]      ${response}