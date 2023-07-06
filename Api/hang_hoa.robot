*** Settings ***
Resource    import_api.robot
*** Variables ***
${endpoint_danhmuc_hh_search_product_key}    /branchs/{0}/masterproducts?format=json&Includes=ProductAttributes&IsTabVariants=true&%24inlinecount=allpages&ProductKey={1}
*** Keywords ***
Get product ID
    [Arguments]    ${ma_hh}    ${ton_kho}=no
    ${endpoint_hh_co_dvt}    StringFormat.Format String    ${endpoint_danhmuc_hh_search_product_key}    ${BRANCH_ID}    ${ma_hh}
    ${resp}    Get Request and return body    ${endpoint_hh_co_dvt}
    ${check}    run keyword and return status     log    ${resp['Data'][0]['ProductId']}
    ${get_prd_id}    set variable if    '${check}'=='True'    ${resp['Data'][0]['ProductId']}    0
    ${ton_kho_sp}    set variable if     '${check}'=='True'     ${resp['Data'][0]['OnHand']}     0
    run keyword if      '${ton_kho}'=='no'    Return From Keyword    ${get_prd_id}
    ...    ELSE    Return From Keyword    ${get_prd_id}     ${ton_kho_sp}