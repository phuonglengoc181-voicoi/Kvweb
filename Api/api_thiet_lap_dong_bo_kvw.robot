*** Settings ***
Library           Collections
Library           JSONLibrary
Library           RequestsLibrary
Library           String
Library           StringFormat
Library           BuiltIn
Resource          api_access.robot
Resource          api_retail.robot
*** Keywords ***
API chọn chi nhánh đồng bộ website
    [Documentation]     đồng bộ web theo tên chi nhánh, hiển thị sl tồn kho
    [Arguments]     ${branch_id}
    ${headers}     Create Dictionary        Authorization=${bearer_token}    Content-Type=application/json
    ${body}    catenate    { "is_stocked": false, "promotion_formula_id": "", "amount_sale": "tonkho_dathang", "product_type_displayed": [ 2 ], "branch_sync_ref_id": ${branch_id}, "allow_order_when_out_stock": false }
    Create Session    API     ${api_gateway_kvw}     headers=${headers}    verify=True
    ${response}=     Put Request    API    /v2/merchants/branch/retail/settings     data=${body}
    log    ${response.text}
    log    ${response.json()}
    log    ${response.status_code}
    Should Be Equal As Strings    ${response.status_code}    200
    ${status}    get value from json    ${response.json()}    $..status
    ${status}    set variable     ${status}[0]
    should not be equal as strings    ${status}    400
    [Return]      ${response}

API get branch id chi nhánh đang đồng bộ website
    ${response}    API get thông tin merchant và branch
    ${branch_sync_ref_id}    get value from json   ${response.json()}    $..branch_sync.ref_id
    set test variable    ${branch_sync_ref_id}    ${branch_sync_ref_id}[0]
    [Return]    ${branch_sync_ref_id}










