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
    [Arguments]     ${branch_name}
    ${branch_id}    Get branch id theo branch name    ${branch_name}
    ${headers}     Create Dictionary        Authorization=${bearer_token}    Accept=application/json
    ${body}    set variable    { "is_stocked": false, "promotion_formula_id": "", "amount_sale": "tonkho_dathang", "product_type_displayed": [ 2 ], "branch_sync_ref_id": ${branch_id}, "allow_order_when_out_stock": false }
    Create Session    API     ${api_gateway_kvw}     headers=${headers}    verify=True
    ${response}=     Put Request    API    /v2/merchants/branch/retail/settings
    log    ${response.text}
    Should Be Equal As Strings    ${response.status_code}    201
    [Return]      ${response}

API get chi nhánh đang đồng bộ website
    ${response}    API get thông tin merchant và branch
    ${branch_sync_ref_id}    get value from json   ${response.json()}    $..branch_sync.ref_id
    set test variable    ${branch_sync_ref_id}    ${branch_sync_ref_id}[0]










