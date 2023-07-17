*** Settings ***
Resource    api_access.robot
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

Get category ID
    [Arguments]    ${category_name}
    # post to get bearer token
    ${header}    Create Dictionary    Authorization=${bearertoken}  retailer=${RETAILER_NAME}   branchid=${BRANCH_ID}
    ${params}    Create Dictionary    format=json
    Create Session    lolo    ${API_URL}    cookies=${resp.cookies}     verify=True   timeout=${timeout}     max_retries=${max_retries}
    ${resp1}=    RequestsLibrary.Get Request    lolo    /categories    params=${params}    headers=${header}
    Log   ${resp1.text}
    Should Be Equal As Strings    ${resp1.status_code}    200
    Log   ${resp1.json()}
    ${json_path}    StringFormat.Format String    $..Data[?(@.Name=="{0}")].{1}    ${category_name}    Id
    ${get_raw_data}    Get Value From Json    ${resp1.json()}    ${json_path}
    ${result} =    Evaluate    ${get_raw_data}[0] if ${get_raw_data} else 0
    ${result} =    Evaluate    $result or 0
    Return From Keyword    ${result}

Kiểm tra hàng hóa KV đã được tạo
    [Arguments]     ${ma_hh}    ${ten_hh}   ${nhom_hh}=auto_test    ${gia_ban}=66000    ${giavon}=50000    ${ton}=1000     ${is_reward_point}=false
    ${get_pr_id_1}    api_danh_muc_hang_hoa.Get product ID    ${ma_hh}
    run keyword if    '${get_pr_id_1}'=='0'    Tạo hàng hoá KV trên trang Danh mục qua API     ${ma_hh}     ${ten_hh}    ${nhom_hh}   ${gia_ban}    ${giavon}    ${ton}     is_reward_point=${is_reward_point}

Tạo hàng hoá KV trên trang Danh mục qua API
    [Arguments]    ${ui_product_code}    ${ten_sp}    ${ten_nhom}    ${gia_ban}    ${giavon}    ${ton}     ${is_reward_point}=false     ${diem_quy_doi}=10000
    #Tính điểm nếu có tích điêm. ${diem_quy_doi} là ví dụ 10000 vnđ = 1 điểm, nếu giá hh là 90.000    -> thì hàng hóa này đc tích 9 điểm
    ${tich_diem}    evaluate    ${gia_ban}//${diem_quy_doi}
    ${tich_diem}     set variable if    '${is_reward_point}'=='false'         0      ${tich_diem}
    #
    ${cat_id}    Get category ID    ${ten_nhom}
    log    ${cat_id}
    ${format_data}    StringFormat.Format String    "Id":0,"ProductType":2,"CategoryId":{0},"CategoryName":"","isActive":false,"VariantCount":0,"AllowsSale":true,"isDeleted":false,"Code":"{1}","BasePrice":{2},"Cost":{3},"LatestPurchasePrice":0,"OnHand":{4},"OnHandCompareMin":0,"OnHandCompareMax":0,"CompareOnHand":0,"CompareCost":0,"CompareBasePrice":0,"CompareCode":"","CompareUnit":"","Reserved":0,"MinQuantity":0,"MaxQuantity":999999999,"CustomId":0,"CustomValue":0,"MasterProductId":0,"Unit":"","ConversionValue":1,"OrderTemplate":"","IsLotSerialControl":false,"IsRewardPoint":${is_reward_point},"ProductFormulas":[],"Name":"{5}","RewardPoint": ${tich_diem},"ListPriceBookDetail":[],"ProductImages":[]    ${cat_id}    ${ui_product_code}    ${gia_ban}    ${giavon}
    ...    ${ton}    ${ten_sp}
    log    ${format_data}
    ${data}    Evaluate    (None, '[{${format_data}}]')
    ${branch_pr_cost}   Set Variable    "Id":${BRANCH_ID},"Name":"Chi nhánh trung tâm"
    ${branch_pr_cost}     Evaluate    (None, '[{${branch_pr_cost}}]')
    ${payload}    Create Dictionary    ListProducts=${data}     BranchForProductCosts=${branch_pr_cost}
    Log    ${payload}
    ${header}    Create Dictionary    Authorization=${bearertoken}  retailer=${RETAILER_NAME}   branchid=${BRANCH_ID}
    Create Session    lolo    ${API_URL}    cookies=${resp.cookies}    verify=True    debug=1   timeout=${timeout}     max_retries=${max_retries}
    ${resp1}=    Post Request    lolo    /products/addmany    files=${payload}  headers=${header}
    Log    ${resp1.request.body}
    Log    ${resp1.text}
    Log    ${resp1.json()}
    log    ${resp1.status_code}
    Should Be Equal As Strings    ${resp1.status_code}    200
    Log to Console    ${resp1.json()}

Lấy thông tin hàng hóa KV
    [Arguments]    ${search_key}
    ${endpoint_hh_co_dvt}    StringFormat.Format String    ${endpoint_danhmuc_hh_search_product_key}    ${BRANCH_ID}    ${search_key}
    ${resp}    Get Request and return body    ${endpoint_hh_co_dvt}
    [Return]    ${resp}