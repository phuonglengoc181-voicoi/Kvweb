*** Settings ***
Resource    api_access.robot
*** Keywords ***
Bật/tắt tính năng nhận tại cửa hàng
    [Documentation]    nhập keyword tìm kiếm sản phẩm, hiển thị = true, ko hiển thị = false
    [Arguments]     ${nhan_tai_cua_hang}=true
    ${headers}     Create Dictionary    Authorization=${bearer_token}    content-type=application/json;charset=utf-8
    ${body}    catenate    {"is_stocked":false,"price_formula_id":"","promotion_formula_id":"","amount_sale":"tonkho_dathang","allow_in_store_transaction":${nhan_tai_cua_hang},"allow_order_when_out_stock":false}
    log    ${body}
    Create Session    API     ${api_gateway_url}     headers=${headers}    verify=True
    ${response}=     Put Request    API    /v1/retail/branch/setting     data=${body}
    log    ${response.text}
    Should Be Equal As Strings    ${response.status_code}    200
    [Return]      ${response}