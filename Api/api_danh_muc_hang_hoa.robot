*** Settings ***
Resource    api_access.robot
Resource    ../Common/Prepare/Hang_hoa/Sources/hanghoa.robot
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

Kiểm tra hàng hóa KV đã xóa
    [Arguments]     ${ma_hh}
    ${get_pr_id_1}    api_danh_muc_hang_hoa.Get product ID    ${ma_hh}
    run keyword if    '${get_pr_id_1}'!='0'    Delete product thr API    ${ma_hh}

Tạo hàng hoá KV trên trang Danh mục qua API
    [Arguments]    ${ui_product_code}    ${ten_sp}    ${ten_nhom}    ${gia_ban}    ${giavon}    ${ton}     ${is_reward_point}=false     ${diem_quy_doi}=10000
    #Tính điểm nếu có tích điêm. ${diem_quy_doi} là ví dụ 10000 vnđ = 1 điểm, nếu giá hh là 90.000    -> thì hàng hóa này đc tích 9 điểm
    ${tich_diem}    evaluate    ${gia_ban}//${diem_quy_doi}
    ${tich_diem}     set variable if    '${is_reward_point}'=='false'         0      ${tich_diem}
    #
    ${cat_id}    api_danh_muc_hang_hoa.Get category ID    ${ten_nhom}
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
#    ${search_key}    Evaluate    urllib.parse.quote('''${search_key}''')    urllib
    ${endpoint_hh_co_dvt}    StringFormat.Format String    ${endpoint_danhmuc_hh_search_product_key}    ${BRANCH_ID}    ${search_key}
    ${resp}    Get Request and return body    ${endpoint_hh_co_dvt}
    [Return]    ${resp}

Lấy mã hàng hóa trên KV theo tên hàng hóa
    [Arguments]    ${ten_hh}
    ${resp}    Lấy thông tin hàng hóa KV      ${ten_hh}
    ${ma_hh}    get value from json    ${resp}    $..MasterProductAttrCode
    run keyword if    ${ma_hh}    return from keyword   ${ma_hh}[0]    #nếu ${ma_hh} ko rỗng sẽ trả ra giá trị true -> return
    ${ma_hh}    get value from json    ${resp}    $..Code    #vì api trên trả ra ${resp} là một dict (tức response JSON đã được parse sẵn), nên ko cần gọi .json() nữa
    ${ma_hh}    set variable    ${ma_hh}[0]
    [Return]    ${ma_hh}

Delete product thr API
    [Arguments]    ${input_prd_code}
    [Timeout]    3 minutes
    ${product_id}    api_danh_muc_hang_hoa.get product id     ${input_prd_code}
    ${headers}=     create dictionary      Authorization=${bearertoken}     retailer=${RETAILER_NAME}     content-type=application/json;charset=utf-8
    Create Session    lolo    ${API_URL}    cookies=${resp.cookies}     headers=${headers}      verify=True   timeout=${timeout}     max_retries=${max_retries}
    ${resp1}=    run keyword if    '${product_id}'!='0'     Delete Request    lolo    /products/${product_id}
    Log    ${resp1.json()}
    log    ${resp1.status_code}
    should contain     ${resp1.text}       Xóa dữ liệu thành công
    Should Be Equal As Strings    ${resp1.status_code}    200
    log to console     Xóa dữ liệu thành công "${input_prd_code}"

Kiểm tra nhóm hàng đã được tạo
    [Arguments]    ${ten_nhom_hang}
    ${status}  run keyword and return status    api_danh_muc_hang_hoa.Get category ID    ${ten_nhom_hang}
    run keyword if    '${status}'=='False'    Tạo nhóm hàng    ${ten_nhom_hang}
    [Return]    ${ten_nhom_hang}

Tạo nhóm hàng
    [Arguments]    ${ten_nhom_hang}=random
    ${random}     generate random string     10     [LETTERS][NUMBERS]
    ${ten_nhom_hang}     set variable if        '${ten_nhom_hang}'=='random'    ${random}       ${ten_nhom_hang}
    ${ten_nhom_hang}    run keyword if    '${ten_nhom_hang}'=='${random}'    catenate    A${random}    ELSE    set variable    ${ten_nhom_hang}
    ${headers}        Create Dictionary    branchid=${branchid}       retailer=${RETAILER_NAME}           Authorization=${bearertoken}    content-type=application/json; charset=utf-8    accept=application/json
    ${body}           set variable         {"Category":{"Id":0,"Name":"${ten_nhom_hang}","ParentId":0},"CompareCateName":""}
    log               ${body}
    Create Session    session     ${API_URL}    headers=${headers}    verify=True   timeout=${timeout}     max_retries=${max_retries}
    ${response}    Post request    session    /categories    ${body}
    log    ${response.text}
    Should Be Equal As Strings    ${response.status_code}    200
    set test variable    ${ten_nhom_hang}   ${ten_nhom_hang}
    [Return]    ${response}

Tạo nhóm hàng cấp 2
    [Arguments]    ${ten_nhom_hang_cap_1}     ${ten_nhom_hang_cap_2}=random
    ${random}     generate random string     10     [LETTERS][NUMBERS]
    ${ten_nhom_hang_cap_2}     set variable if        '${ten_nhom_hang_cap_2}'=='random'    ${random}       ${ten_nhom_hang_cap_2}
    ${ten_nhom_hang_cap_2}    run keyword if    '${ten_nhom_hang_cap_2}'=='${random}'    catenate    A${random}    ELSE    set variable    ${ten_nhom_hang_cap_2}
    ${resp}    Get thông tin nhóm hàng
    ${id_nhom_hang_cap_1}    get value from json    ${resp.json()}    $..Data[?(@.Name=='${ten_nhom_hang_cap_1}')].Id
    ${id_nhom_hang_cap_1}    set variable    ${id_nhom_hang_cap_1}[0]
    ${headers}        Create Dictionary    branchid=${branchid}       retailer=${RETAILER_NAME}           Authorization=${bearertoken}    content-type=application/json; charset=utf-8    accept=application/json
    ${body}           set variable         {"Category":{"Id":0,"Name":"${ten_nhom_hang_cap_2}","ParentId":${id_nhom_hang_cap_1}},"CompareCateName":""}
    log               ${body}
    Create Session    session     ${API_URL}    headers=${headers}    verify=True   timeout=${timeout}     max_retries=${max_retries}
    ${response}    Post request    session    /categories    ${body}
    log    ${response.text}
    Should Be Equal As Strings    ${response.status_code}    200
    [Return]    ${ten_nhom_hang_cap_2}

Tạo nhóm hàng cấp 3
    [Arguments]    ${ten_nhom_hang_cap_2}     ${ten_nhom_hang_cap_3}=random
    ${random}     generate random string     10     [LETTERS][NUMBERS]
    ${ten_nhom_hang_cap_3}     set variable if        '${ten_nhom_hang_cap_3}'=='random'    ${random}       ${ten_nhom_hang_cap_3}
    ${ten_nhom_hang_cap_3}    run keyword if    '${ten_nhom_hang_cap_3}'=='${random}'    catenate    A${random}    ELSE    set variable    ${ten_nhom_hang_cap_3}
    ${resp}    Get thông tin nhóm hàng
    ${id_nhom_hang_cap_2}    get value from json    ${resp.json()}    $..Data[?(@.Name=='${ten_nhom_hang_cap_2}')].Id
    ${id_nhom_hang_cap_2}    set variable    ${id_nhom_hang_cap_2}[0]
    ${headers}        Create Dictionary    branchid=${branchid}       retailer=${RETAILER_NAME}           Authorization=${bearertoken}    content-type=application/json; charset=utf-8    accept=application/json
    ${body}           set variable         {"Category":{"Id":0,"Name":"${ten_nhom_hang_cap_3}","ParentId":${id_nhom_hang_cap_2}},"CompareCateName":""}
    log               ${body}
    Create Session    session     ${API_URL}    headers=${headers}    verify=True   timeout=${timeout}     max_retries=${max_retries}
    ${response}    Post request    session    /categories    ${body}
    log    ${response.text}
    Should Be Equal As Strings    ${response.status_code}    200
    [Return]    ${ten_nhom_hang_cap_3}


Get thông tin nhóm hàng
    ${headers}        Create Dictionary    branchid=${branchid}       retailer=${RETAILER_NAME}           Authorization=${bearertoken}    content-type=application/json; charset=utf-8    accept=application/json
    Create Session    session     ${API_URL}    headers=${headers}    verify=True   timeout=${timeout}     max_retries=${max_retries}
    ${response}    Get request    session    /categories
    log    ${response.text}
    Should Be Equal As Strings    ${response.status_code}    200
    [Return]    ${response}

Sửa nhóm hàng
    [Arguments]    ${ten_nhom_hang}     ${ten_moi}
    ${resp}    Get thông tin nhóm hàng
    ${category_id}    get value from json    ${resp.json()}     $..Data[?(@.Name=="${ten_nhom_hang}")].Id
    ${category_id}    set variable    ${category_id}[0]
    ${created_date}   get value from json    ${resp.json()}     $..Data[?(@.Name=="${ten_nhom_hang}")].CreatedDate
    ${created_date}    set variable    ${created_date}[0]
    ${headers}        Create Dictionary    branchid=${branchid}       retailer=${RETAILER_NAME}           Authorization=${bearertoken}    content-type=application/json; charset=utf-8    accept=application/json
    ${body}           set variable         {"Category":{"Id":${category_id},"Name":"${ten_moi}","HasChild":false,"RetailerId":${retailer_id},"CreatedDate":"${created_date}","CreatedBy":1384234,"IsActive":false,"Rank":0,"ProductNumber":0,"lowerAsciiName":"${ten_nhom_hang}","lowerName":"${ten_nhom_hang}","index":62,"ParentId":0},"CompareCateName":"${ten_nhom_hang}"}
    log               ${body}
    Create Session    session     ${API_URL}    headers=${headers}    verify=True   timeout=${timeout}     max_retries=${max_retries}
    ${response}    Post request    session    /categories    ${body}
    log    ${response.text}
    Should Be Equal As Strings    ${response.status_code}    200
    [Return]    ${response}

Xóa nhóm hàng
    [Arguments]    ${ten_nhom_hang}
    ${resp}    Get thông tin nhóm hàng
    ${category_id}    get value from json    ${resp.json()}     $..Data[?(@.Name=="${ten_nhom_hang}")].Id
    ${category_id}    set variable    ${category_id}[0]
    ${headers}        Create Dictionary    branchid=${branchid}       retailer=${RETAILER_NAME}           Authorization=${bearertoken}    content-type=application/json; charset=utf-8    accept=application/json
    Create Session    session     ${API_URL}    headers=${headers}    verify=True   timeout=${timeout}     max_retries=${max_retries}
    ${response}    Delete request    session    /categories?Id=${category_id}
    log    ${response.text}
    Should Be Equal As Strings    ${response.status_code}    200
    [Return]    ${response}

Kiểm tra nhóm hàng đã được xóa
    [Arguments]     ${ten_nhom_hang}
    ${resp}    Get thông tin nhóm hàng
    ${category_id}    get value from json    ${resp.json()}     $..Data[?(@.Name=="${ten_nhom_hang}")].Id
    ${check}    run keyword and return status     log   ${category_id}[0]
    ${category_id}    set variable if    '${check}'=='True'     ${category_id}[0]    0
    run keyword if    '${category_id}'!='0'    Xóa nhóm hàng    ${ten_nhom_hang}

Tạo hàng hoá dịch vụ trên trang Danh mục qua API
    [Arguments]    ${ui_product_code}    ${ten_sp}    ${ten_nhom}    ${gia_ban}    ${giavon}    ${ton}     ${is_reward_point}=false     ${diem_quy_doi}=10000
    ${cat_id}    api_danh_muc_hang_hoa.Get category ID    ${ten_nhom}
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

#Tạo hàng hoá dịch vụ trên trang Danh mục qua API
#    [Arguments]    ${ui_product_code}    ${ten_sp}    ${ten_nhom}    ${gia_ban}    ${giavon}    ${ton}     ${is_reward_point}=false     ${diem_quy_doi}=10000
#    ${cat_id}    api_danh_muc_hang_hoa.Get category ID    ${ten_nhom}
#    log    ${cat_id}
#    ${format_data}      StringFormat.Format String    [{"Id":0,"ProductType":3,"CategoryId":1002062159,"CategoryName":"","isActive":false,"VariantCount":0,"AllowsSale":true,"isDeleted":false,"Code":"chaihhdv","BasePrice":9000,"Cost":1000,"LatestPurchasePrice":0,"OnHand":0,"OnOrder":0,"OnHandCompareMin":0,"OnHandCompareMax":0,"CompareOnHand":0,"CompareCost":0,"CompareBasePrice":0,"CompareCode":"","CompareBarcode":"","CompareUnit":"","Reserved":0,"ActualReserved":0,"MinQuantity":0,"MaxQuantity":999999999,"CustomId":0,"CustomValue":0,"MasterProductId":0,"Unit":"","ConversionValue":1,"OrderTemplate":"","IsLotSerialControl":false,"IsRewardPoint":false,"FormulaCount":0,"Barcode":"","oldBaseUnit":"","Description":"","GenuineGuarantees":[],"StoreGuarantees":[],"RepeatGuarantee":{"Uuid":-1,"TimeType":2,"ProductId":0,"RetailerId":1451256,"Description":"Toàn bộ sản phẩm"},"ProductFormulas":[],"Name":"Chai hàng hóa dịch vụ","ListPriceBookDetail":[{"__type":"<>f__AnonymousType269`10[[System.Int32, mscorlib],[System.Int64, mscorlib],[System.String, mscorlib],[System.Nullable`1[[System.Int32, mscorlib]], mscorlib],[System.Boolean, mscorlib],[System.Collections.Generic.List`1[[System.Object, mscorlib]], mscorlib],[System.Object, mscorlib],[System.Object, mscorlib],[System.Object, mscorlib],[System.Object, mscorlib]], KiotViet.Web.Api","Id":0,"PriceBookId":1001716500,"PriceBookName":"7hZPbxRdf7","ProductId":0,"IsAuto":true,"ListDependencies":[],"ParentId":0,"ValueRatio":-20,"Price":-1},{"Id":0,"PriceBookId":1718412,"PriceBookName":"AutoPricebook","ProductId":0,"IsAuto":false,"ListDependencies":[],"ParentId":-2,"Value":5000,"Price":-1},{"Id":0,"PriceBookId":1001715864,"PriceBookName":"bảng giá nhóm 1","ProductId":0,"IsAuto":true,"ListDependencies":[],"ParentId":1001715565,"ValueRatio":0,"Price":-1},{"Id":0,"PriceBookId":1001715848,"PriceBookName":"bảng giá test livestream","ProductId":0,"IsAuto":false,"ListDependencies":[],"Price":-1},{"Id":0,"PriceBookId":1001716473,"PriceBookName":"C1uioS6aXJ","ProductId":0,"IsAuto":true,"ListDependencies":[],"ParentId":0,"ValueRatio":-20,"Price":-1},{"Id":0,"PriceBookId":1718751,"PriceBookName":"lazada-quan","ProductId":0,"IsAuto":true,"ListDependencies":[],"ParentId":0,"ValueRatio":-10,"Price":-1},{"Id":0,"PriceBookId":1001716451,"PriceBookName":"quan_change","ProductId":0,"IsAuto":true,"ListDependencies":[],"ParentId":0,"ValueRatio":-20,"Price":-1},{"Id":0,"PriceBookId":1001716458,"PriceBookName":"quan_test11","ProductId":0,"IsAuto":true,"ListDependencies":[],"ParentId":0,"ValueRatio":20,"Price":-1},{"Id":0,"PriceBookId":1001716492,"PriceBookName":"sendo","ProductId":0,"IsAuto":false,"ListDependencies":[],"Price":-1},{"Id":0,"PriceBookId":1001715559,"PriceBookName":"test","ProductId":0,"IsAuto":true,"ListDependencies":[],"ParentId":0,"ValueRatio":10,"Price":-1},{"Id":0,"PriceBookId":1001716467,"PriceBookName":"test lai bang gia","ProductId":0,"IsAuto":true,"ListDependencies":[],"ParentId":0,"ValueRatio":-20,"Price":-1},{"Id":0,"PriceBookId":1001716454,"PriceBookName":"testttttt","ProductId":0,"IsAuto":true,"ListDependencies":[],"ParentId":0,"ValueRatio":-20,"Price":-1}],"ProductFormulasOld":[],"ProductImages":[]}]
#    log    ${format_data}
#    ${data}    evaluate

Lấy thông tin tồn kho hh KV qua API
    [Arguments]     ${ma_hh_kv}     ${branch_name}=default
    ${resp}    Get product kv Info thr API     ${ma_hh_kv}    ${branch_name}
    ${ton_kho}    get value from json    ${resp.json()}     $..Data[?(@.Code=="${ma_hh_kv}")].OnHand
    ${ton_kho}    set variable if    ${ton_kho}    ${ton_kho}[0]    0
#   run keyword if    '${ton_kho}'=='0'    run keyword and warn on failure     Hàng hóa có tồn bằng 0
    Return From Keyword     ${ton_kho}

Lấy id hàng hóa trên KV
    [Arguments]    ${input_product}
    ${resp1}   Get product kv Info thr API    ${input_product}
    ${id_sp_KV}        Get Value From Json    ${resp1.json()}   $..Data[?(@.Code=="${input_product}")].Id
    ${id_sp_KV}    set variable if      ${id_sp_KV}      ${id_sp_KV}[0]     0
    run keyword if     '${id_sp_KV}'=='0'    fail    Không có ID sản phẩm
    set test variable    ${id_sp_KV}    ${id_sp_KV}
    [Return]    ${id_sp_KV}

Lấy giá hàng hóa trên KV
    [Arguments]     ${ma_hh_kv}
    ${resp}    Get product kv Info thr API     ${ma_hh_kv}
    ${gia_sp_kv}    get value from json    ${resp.json()}     $..Data[?(@.Code=="${ma_hh_kv}")].BasePrice
    set test variable    ${gia_sp_kv}   ${gia_sp_kv}[0]
    [Return]    ${gia_sp_kv}