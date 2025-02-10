*** Settings ***
Resource          import_api.robot
Resource          ../Common/Lib/computation.robot

*** Variables ***
${endpoint_addproduct}    /products/addmany

*** Keywords ***
Lấy Master Product Id cho hàng hóa phân loại
    [Arguments]     ${search_key}     ${branchid}=${BRANCH_ID}
    ${path}    set variable     /branchs/${branchid}/masterproducts?format=json&Includes=ProductAttributes&ForSummaryRow=true&CategoryId=0&AttributeFilter=%5B%5D&ProductKey=${search_key}&ProductTypes=&IsImei=2&IsFormulas=2&AllowSale=&IsBatchExpireControl=2&ShelvesIds=&TrademarkIds=&StockoutDate=alltime&supplierIds=&take=15&skip=0&page=1&pageSize=15&filter%5Blogic%5D=and
    ${headers}    Create Dictionary    branchid=${branchid}       retailer=${RETAILER_NAME}           Authorization=${bearertoken}    content-type=application/json; charset=utf-8    accept=application/json
    Create Session    session1    ${API_URL}    headers=${headers}    verify=True   timeout=${timeout}     max_retries=${max_retries}
    ${response}    Get request    session1    ${path}
    log    ${response.text}
    Should Be Equal As Strings    ${response.status_code}    200
    ${master_product_id}     set variable     ${response.json()['Data'][1]['ProductId']}
    [Return]     ${master_product_id}

Tìm kiếm hàng hóa phân loại trên KV qua Api
    [Arguments]     ${search_key}    ${branchid}=${BRANCH_ID}
    ${master_product_id}    Lấy Master Product Id cho hàng hóa phân loại    ${search_key}    ${branchid}
    ${path}    set variable     /branchs/${branchid}/masterproducts?format=json&Includes=ProductAttributes&MasterProductId=${master_product_id}&CategoryId=0&AttributeFilter=%5B%5D&ProductKey=testtongiashopee&ProductTypes=&IsImei=2&IsFormulas=2&IsActive=true&AllowSale=&IsBatchExpireControl=2&ShelvesIds=&TrademarkIds=&StockoutDate=alltime&supplierIds=&take=15&skip=0&page=1&pageSize=15&filter%5Blogic%5D=and
    log     ${path}
    ${headers}    Create Dictionary    branchid=${BRANCH_ID}       retailer=${RETAILER_NAME}           Authorization=${bearertoken}    content-type=application/json; charset=utf-8    accept=application/json
    Create Session    session1    ${API_URL}    headers=${headers}    verify=True   timeout=${timeout}     max_retries=${max_retries}
    ${response}    get request    session1    ${path}
    log    ${response.text}
    Should Be Equal As Strings    ${response.status_code}    200
    [Return]      ${response}

Create basic product thr API
    ${product_group_name}      Set Variable      Đồ ăn vặt
    ${cat_id}    api_danh_muc_hang_hoa.Get category ID    ${product_group_name}
    ${product_code}      Generate code automatically    HH
    ${baseprice}     Set Variable    78900
    ${product_name}      Set Variable    Hàng hóa test
    ${format_data}    StringFormat.Format String    "Id":0,"ProductType":2,"CategoryId":{0},"CategoryName":"","isActive":false,"VariantCount":0,"AllowsSale":true,"isDeleted":false,"Code":"{1}","BasePrice":{2},"Cost":38000,"LatestPurchasePrice":0,"OnHand":40,"OnHandCompareMin":0,"OnHandCompareMax":0,"CompareOnHand":0,"CompareCost":0,"CompareBasePrice":0,"CompareCode":"","CompareUnit":"","Reserved":0,"MinQuantity":0,"MaxQuantity":999999999,"CustomId":0,"CustomValue":0,"MasterProductId":0,"Unit":"","ConversionValue":1,"OrderTemplate":"","IsLotSerialControl":false,"IsRewardPoint":false,"ProductFormulas":[],"Name":"{3}","ListPriceBookDetail":[],"ProductImages":[]    ${cat_id}    ${product_code}    ${baseprice}    ${product_name}
    log    ${format_data}
    ${data}    Evaluate    (None, '[{${format_data}}]')
    ${payload}    Create Dictionary    ListProducts=${data}
    Log    ${payload}
    Create Session    lolo    ${API_URL}    cookies=${resp.cookies}    verify=True    debug=1   timeout=${timeout}     max_retries=${max_retries}
    ${resp1}=    Post Request    lolo    ${endpoint_addproduct}    files=${payload}
    Log    ${resp1.request.body}
    Log    ${resp1.json()}
    log    ${resp1.status_code}
    Should Be Equal As Strings    ${resp1.status_code}    200
    Return From Keyword    ${product_code}

Create imei product thr API
     ${product_code}    Create basic product thr API
     ${get_user_id}    Get User ID
     ${get_product_id}      Get Product Id
     ${list_imei}     Import multi imei for product    ${product_code}    2
     Return From Keyword    ${product_code}     ${list_imei}

Generate list of products and quantities automatically
    [Arguments]       ${product_quantity}
    ${list_product_code}       Create list
    ${list_product_quantity}       Create list
    FOR    ${item}    IN RANGE     ${product_quantity}
        ${product_code}     Create basic product thr API
        ${quantity}      Set Variable    2
        Append to List       ${list_product_code}       ${product_code}
        Append to List       ${list_product_quantity}       ${quantity}
    END
    Return From Keyword    ${list_product_code}       ${list_product_quantity}

Get list product type and imei status frm API
    [Arguments]    ${list_sp}
    [Timeout]    5 minute
    ${list_product_type}    Create List
    ${list_imei_status}     Create List
    ${endpoint_hh}    StringFormat.Format String    ${endpoint_danhmuc_hh_co_dvt}    ${BRANCH_ID}
    ${get_resp}    Get Request and return body    ${endpoint_hh}
    FOR    ${item_ma_hh}    IN      @{list_sp}
        ${jsonpath_productype}    StringFormat.Format String    $..Data[?(@.Code == '{0}')].ProductType    ${item_ma_hh}
        ${get_product_type}    Get data from response json    ${get_resp}    ${jsonpath_productype}
        ${jsonpath_imei_status}    StringFormat.Format String    $..Data[?(@.Code=="{0}")].IsLotSerialControl    ${item_ma_hh}
        ${get_imei_status}    Get data from response json    ${get_resp}    ${jsonpath_imei_status}
        Append To List    ${list_imei_status}    ${get_imei_status}
        Append To List    ${list_product_type}    ${get_product_type}
    END
    Return From Keyword    ${list_product_type}     ${list_imei_status}

Get list product reward point frm API
    [Arguments]    ${list_sp}
    [Timeout]    5 minute
    ${list_pr_point}    Create List
    ${endpoint_hh}    StringFormat.Format String    ${endpoint_danhmuc_hh_co_dvt}    ${BRANCH_ID}
    ${get_resp}    Get Request and return body    ${endpoint_hh}
    FOR    ${item_ma_hh}    IN      @{list_sp}
        ${jsonpath_pr_point}    StringFormat.Format String    $..Data[?(@.Code == '{0}')].RewardPoint    ${item_ma_hh}
        ${jsonpath_pr_point_status}    StringFormat.Format String    $..Data[?(@.Code == '{0}')].IsRewardPoint      ${item_ma_hh}
        ${get_product_point}    Get data from response json    ${get_resp}    ${jsonpath_pr_point}
        ${get_product_point_status}    Get data from response json    ${get_resp}    ${jsonpath_pr_point_status}
        ${result_point}      Set Variable If    '${get_product_point_status}'=='True'      ${get_product_point}    0
        Append To List    ${list_pr_point}    ${result_point}
    END
    Return From Keyword    ${list_pr_point}

Delete product by product id thr API
    [Arguments]    ${product_id}
    [Timeout]    3 minutes
    ${endpoint_delete_prd}    StringFormat.Format String    ${endpoint_delete_product}    ${product_id}
    ${header}    Create Dictionary    Authorization=${bearertoken}     retailer=${RETAILER_NAME}   branchid=${branchid}
    Create Session    lolo    ${API_URL}    cookies=${resp.cookies}     verify=True   headers=${header}    timeout=${timeout}     max_retries=${max_retries}
    ${resp1}=    Delete Request    lolo    ${endpoint_delete_prd}
    Log    ${resp1.json()}
    log    ${resp1.status_code}
    Should Be Equal As Strings    ${resp1.status_code}    200

Delete product if product is visible thr API
    [Arguments]    ${input_prd_code}
    [Timeout]    3 minutes
    ${get_pr_id}    Get product ID    ${input_prd_code}
    Run Keyword If    '${get_pr_id}'=='0'    Log    Ignore pr    ELSE       Delete product by product id thr API    ${get_pr_id}

Delete list product if list product is visible thr API
    [Arguments]    ${list_product}
    [Timeout]    3 minutes
    ${get_list_pr_id}    Get list product id thr API      ${list_product}
    FOR      ${item_pr_id}      IN ZIP    ${get_list_pr_id}
         Run Keyword If    '${item_pr_id}'=='0'    Log    Ignore pr    ELSE      Delete product by product id thr API    ${item_pr_id}
    END

Add manufacture product thr API
    [Arguments]    ${ui_product_code}    ${ui_product_name}    ${tennhom}    ${giavon}    ${giaban}    ${ma_hang_thanh_phan}    ${soluong}
    ${cat_id}    Get category ID    ${tennhom}
    Log    ${cat_id}
    ${pro_id}    Get product id thr API    ${ma_hang_thanh_phan}
    ${object}    Generate Random String     4    [NUMBERS]
    ${format_data}    StringFormat.Format String    "Id":0,"ProductType":2,"CategoryId":{0},"CategoryName":"","isActive":false,"VariantCount":0,"AllowsSale":true,"isDeleted":false,"Code":"{1}","BasePrice":{2},"Cost":{3},"LatestPurchasePrice":0,"OnHand":0,"OnOrder":0,"OnHandCompareMin":0,"OnHandCompareMax":0,"CompareOnHand":0,"CompareCost":0,"CompareBasePrice":0,"CompareCode":"","CompareBarcode":"","CompareUnit":"","Reserved":0,"ActualReserved":0,"MinQuantity":0,"MaxQuantity":999999999,"CustomId":0,"CustomValue":0,"MasterProductId":0,"Unit":"","ConversionValue":1,"OrderTemplate":"","IsLotSerialControl":false,"IsRewardPoint":false,"ProductFormulas":[{{"MaterialId":{5},"MaterialName":"Ấm đun KBO2001","MaterialCode":"{6}","Quantity":{7},"Cost":1050000,"BasePrice":1650000,"$$hashKey":"object:{8}"}}],"Name":"{4}","ListPriceBookDetail":[],"ProductFormulasOld":[],"ProductImages":[],"IsWarranty":0
    ...    ${cat_id}    ${ui_product_code}    ${giavon}    ${giaban}    ${ui_product_name}    ${pro_id}    ${ma_hang_thanh_phan}    ${soluong}    ${object}
    Log    ${format_data}
    ${data}    Evaluate    (None,'[{${format_data}}]')
    ${branch_pr_cost}   Set Variable    "Id":${BRANCH_ID},"Name":"Chi nhánh trung tâm"
    ${branch_pr_cost}     Evaluate    (None, '[{${branch_pr_cost}}]')
    ${payload}    Create Dictionary    ListProducts=${data}     BranchForProductCosts=${branch_pr_cost}
    Log    ${payload}
    Create Session    ali    ${API_URL}    cookies=${resp.cookies}    verify=True    debug=1   timeout=${timeout}     max_retries=${max_retries}
    ${resp1}    Post Request    ali    /products/addmany    files=${payload}
    Log    ${resp1}
    Log    ${resp1.request.body}
    Log    ${resp1.json()}
    Log    ${resp1.status_code}
    Should Be Equal As Strings    ${resp1.status_code}    200
    Log To Console    ${resp1.json()}
    ${endpoint_pr}    StringFormat.Format String    ${endpoint_danhmuc_hh_co_dvt}    ${BRANCH_ID}
    ${jsonpath_product_id}    StringFormat.Format String    $..Data[?(@.Code=="{0}")].Id    ${ui_product_code}
    ${get_product_id}    Get data from API    ${endpoint_pr}    ${jsonpath_product_id}
    Return From Keyword    ${get_product_id}

Add product by product type thr API
    [Arguments]      ${loai_hh}   ${ma_hh}    ${ten_sp}   ${nhom_hang}   ${gia_ban}  ${gia_von}  ${ton}     ${sp_1}   ${sl_1}   ${sp_2}   ${sl_2}
    Run Keyword If   '${loai_hh}'=='pro'    Add product thr API   ${ma_hh}    ${ten_sp}    ${nhom_hang}   ${gia_ban}    ${gia_von}     ${ton}     ELSE IF   '${loai_hh}'=='imei'      Add imei product thr API    ${ma_hh}    ${ten_sp}    ${nhom_hang}   ${gia_ban}
    ...     ELSE IF     '${loai_hh}'=='lodate'     Add lodate product thr API    ${ma_hh}    ${ten_sp}   ${nhom_hang}   ${gia_ban}     ELSE IF     '${loai_hh}'=='service'      Add service   ${ma_hh}    ${ten_sp}   ${nhom_hang}   ${gia_ban}   ${gia_von}
    ...     ELSE IF     '${loai_hh}'=='combo'     Add combo and wait    ${ma_hh}    ${ten_sp}   ${nhom_hang}   ${gia_ban}     ${sp_1}   ${sl_1}   ${sp_2}   ${sl_2}     ELSE IF     '${loai_hh}'=='unit'      Add product incl 1 unit thrAPI    ${ma_hh}    ${ten_sp}    ${nhom_hang}    ${gia_ban}    ${gia_von}    ${ton}
    ...    cái    hộp    ${sl_1}    ${gia_ban}    ${sp_1}     ELSE    Add product manufacturing    ${ma_hh}    ${ten_sp}   ${nhom_hang}      ${gia_ban}   ${ton}    ${sp_1}   ${sl_1}     ${sp_2}   ${sl_2}

Get list product infor thr API
    [Arguments]    ${input_mahang}
    [Timeout]    3 minutes
    ${endpoint_danhmuc_hh_co_dvt}    StringFormat.Format String    ${endpoint_danhmuc_hh_search_product_key}    ${BRANCH_ID}    ${input_mahang}
    ${get_resp_danhmuc_hh}    Get Request and return body    ${endpoint_danhmuc_hh_co_dvt}
    ${list_product_infor}     Get value from json     ${get_resp_danhmuc_hh}       $..Data[?(@.Code=="${input_mahang}")].Id,FullName,CategoryId,BasePrice,Cost,OnHand,Reserved
    ${list_product_infor}     Convert list to be inputed data     ${list_product_infor}
    Return From Keyword    ${list_product_infor}

Update product thr API
    [Arguments]     ${loai_hh}   ${ma_hh}  ${ma_hh_up}   ${gia_ban}      ${ton_kho}    ${branch_name}=default     ${ban_truc_tiep}=true     ${IsWarranty}=0    ${is_reward_point}=false
    ${branchid_new}     run keyword if     '${branch_name}'!='default'     get branchid by branchname     ${branch_name}
    run keyword if     '${branchid_new}'=='0'    fail     Chi nhánh '${branch_name}' chưa được tạo trên gian hàng ${RETAILER_NAME}
    ${branchid}    set variable if      '${branchid_new}'!='None'    ${branchid_new}     ${BRANCH_ID}
    ${list_product_infor}     Get list product infor thr API      ${ma_hh}
    log    ${list_product_infor}
    ${ma_hh_up}     Set Variable If    '${ma_hh_up}'=='none'    ${ma_hh}      ${ma_hh_up}
    ${gia_ban}     Set Variable If    '${gia_ban}'=='none'     ${list_product_infor[3]}     ${gia_ban}
    ${ton_kho}     Set Variable If    '${ton_kho}'=='none'     ${list_product_infor[5]}     ${ton_kho}
    ${pro_type}     Run Keyword If  '${loai_hh}'=='service'     Set Variable    3   ELSE IF   '${loai_hh}'=='combo'     Set Variable    1   ELSE    Set Variable    2
    ${is_serial}    Set Variable If    '${loai_hh}'=='imei'    true       false
    ${is_lodate}    Set Variable If    '${loai_hh}'=='lodate'    true       false
    ${format_data}    Set Variable      "Id":${list_product_infor[0]},"ProductType":2,"CategoryId":${list_product_infor[2]},"IsWarranty":1,"CategoryName":"","isActive":true,"HasVariants":false,"VariantCount":0,"AllowsSale":${ban_truc_tiep},"isDeleted":false,"Name":"${list_product_infor[1]}","FullName":"${list_product_infor[1]}","Code":"${ma_hh_up}","Description":"","BasePrice":${gia_ban},"Cost":${list_product_infor[4]},"LatestPurchasePrice":0,"OnHand":${ton_kho},"OnOrder":0,"OnHandCompareMin":0,"OnHandCompareMax":0,"CompareOnHand":${list_product_infor[5]},"CompareCost":${list_product_infor[4]},"CompareBasePrice":${list_product_infor[3]},"CompareCode":"${ma_hh}","CompareName":"${list_product_infor[1]}","CompareUnit":"","CompareProductShelves":[],"Reserved":0,"ActualReserved":0,"MinQuantity":0,"MaxQuantity":999999999,"CustomId":0,"CustomValue":0,"Unit":"","ConversionValue":1,"OrderTemplate":"","ProductAttributes":[],"ProductShelves":[],"ProductUnits":[],"IsLotSerialControl":${is_serial},"IsRewardPoint":${is_reward_point},"IsBatchExpireControl":${is_lodate},"FormulaCount":0,"TradeMarkName":"","MasterCode":"","GenuineGuarantees":[],"StoreGuarantees":[],"RepeatGuarantee":{"Uuid":-1,"TimeType":2,"ProductId":${list_product_infor[0]},"RetailerId":20201,"Description":"Toàn bộ sản phẩm"},"GuaranteesToDelete":[],"ProductFormulas":[],"ProductFormulasOld":[],"ProductImages":[],"ListPriceBookDetail":[]
    log    ${format_data}
    ${data}    Evaluate    (None, '{${format_data}}')
    ${data1}    Evaluate    (None, '[]')
    ${payload}    Create Dictionary    Product=${data}    ListUnitPriceBookDetail=${data1}
    Log    ${payload}
    ${header}    Create Dictionary    Authorization=${bearertoken}     retailer=${RETAILER_NAME}   branchid=${branchid}
    Create Session    lolo    ${API_URL}    cookies=${resp.cookies}    verify=True    debug=1   headers=${header}   timeout=${timeout}     max_retries=${max_retries}
    ${resp1}=    Post Request    lolo    /products/photo?kvuniqueparam=2020    files=${payload}
    Log    ${resp1.request.body}
    Log    ${resp1.text}
    log    ${resp1.status_code}
    Should Be Equal As Strings    ${resp1.status_code}    200
    Log to Console    ${resp1.json()}

Computation list result order summary af excute
    [Arguments]    ${list_product}    ${list_num}
    [Timeout]    5 minutes
    ${list_order_summary}    Get list order summary frm product API    ${list_product}
    ${list_result_order_summary}    Create List
    FOR    ${item_order_summary}     ${item_num}   IN ZIP      ${list_order_summary}   ${list_num}
         ${result_tongso_dh}    Sum and round 2    ${item_order_summary}    ${item_num}
         Append To List    ${list_result_order_summary}    ${result_tongso_dh}
    END
    Return From Keyword        ${list_result_order_summary}

Get list of total sale in case of changing product price
    [Arguments]    ${input_list_product}    ${input_list_num}    ${input_list_newprice}
    [Timeout]    5 minutes
    ${list_result_totalsale}    Create list
    ${get_list_baseprice_bf_purchase}    Get list of Baseprice by Product Code    ${input_list_product}
    FOR    ${item_baseprice}    ${item_num}    ${item_newprice}    IN ZIP    ${get_list_baseprice_bf_purchase}    ${input_list_num}
    ...    ${input_list_newprice}
        ${result_totalsale}    Run Keyword If    '${item_newprice}' == 'none'    Multiplication and round    ${item_num}    ${item_baseprice}
        ...    ELSE    Multiplication and round    ${item_num}    ${item_newprice}
        Append to list    ${list_result_totalsale}    ${result_totalsale}
    END
    Return From Keyword    ${list_result_totalsale}

create hh lodate incl 1 unit
    [Arguments]    ${masp}    ${tensp}    ${tennhom}    ${giaban}    ${dvcb}    ${tenlo}
    ...    ${sum_soluong}    ${gianhap}
    ${get_product_id}    Add lodate product incl 1 unit thr API    ${masp}    ${tensp}    ${tennhom}    ${giaban}    ${dvcb}
    ${get_user_id}    Get User ID
    ${date}=    Get Current Date
    ${hsd}=    Add Time To Date    ${date}    300 days
    import Lot for prd    ${get_product_id}    ${sum_soluong}    ${tenlo}    ${hsd}    ${gianhap}    ${get_user_id}

create hh lodate incl 2 unit
    [Arguments]    ${masp}    ${tensp}    ${tennhom}    ${giaban}    ${dvcb}    ${masp2}
    ...    ${giaban2}    ${dvqd}    ${giatriqd}    ${tenlo}    ${sum_soluong}    ${gianhap}
    ${get_product_id}    Add lodate product incl 2 unit thr API    ${masp}    ${tensp}    ${tennhom}    ${giaban}    ${dvcb}
    ...    ${masp2}    ${giaban2}    ${dvqd}    ${giatriqd}
    ${get_user_id}    Get User ID
    ${date}=    Get Current Date
    ${hsd}=    Add Time To Date    ${date}    300 days
    import Lot for prd    ${get_product_id}    ${sum_soluong}    ${tenlo}    ${hsd}    ${gianhap}    ${get_user_id}

Get danh sách hàng hóa lỗi
    ${headers}       Create Dictionary    Authorization=${bearertoken}   Content-type=application/json  Retailer=${RETAILER_NAME}    BranchId=${BRANCH_ID}    accept=application/json
    Create Session     alias     ${CHANNEL_API}     headers=${headers}
    ${response}      Get Request    alias      /omnichannel/getProductSyncError?channelIds=${channel_id}&top=20&skip=0&channelType=&ErrorType=&ProductSearchTerm=
    Log    ${response.text}
    Should Be Equal As Strings    ${response.status_code}    200
    [Return]    ${response}

Đồng bộ lại hàng hóa lỗi
    ${body}     Catenate     {"Type":3,"Orders":[],"Invoices":[]}
    ${headers}     Create Dictionary     Authorization=${bearertoken}   Content-type=application/json  Retailer=${RETAILER_NAME}    BranchId=${BRANCH_ID}    accept=application/json
    Create Session    alias     ${CHANNEL_API}     headers=${headers}
    ${response}    Post Request    alias    /omnichannel/reSyncChannelError    data=${body}
    Log     ${response.text}
    Should Be Equal As Strings    ${response.status_code}    200

Lấy thông tin bảo hành bảo trì
    [Arguments]     ${product_id}
    ${retailer_id}    get retailerid
    ${path}    set variable          /api/warranty?ProductIds=${product_id}&RetailerId=${retailer_id}
    ${headers}    Create Dictionary    branchid=${branchid}       retailer=${RETAILER_NAME}           Authorization=${bearertoken}    content-type=application/json; charset=utf-8    accept=application/json
    Create Session    session1    ${WARRENTY_API_URL}    headers=${headers}    verify=True   timeout=${timeout}     max_retries=${max_retries}
    ${response}    Get request    session1    ${path}
    log    ${response.text}
    Should Be Equal As Strings    ${response.status_code}    200
    [Return]    ${response}

Tạo thông tin bảo hành bảo trì cho hàng hóa
    [Arguments]     ${product_id}
    ${retailer_id}    get retailerid
    ${headers}        Create Dictionary    branchid=${branchid}       retailer=${RETAILER_NAME}           Authorization=${bearertoken}    content-type=application/json; charset=utf-8    accept=application/json
    ${body}           set variable         {"productIdsToSaveForMany":null,"warranties":[{"Description":"Toànbộsảnphẩm","NumberTime":12,"TimeType":2,"WarrantyType":1,"ProductId":${product_id},"RetailerId":${retailer_id}}]}
    log               ${body}
    Create Session    session     ${WARRENTY_API_URL}    headers=${headers}    verify=True   timeout=${timeout}     max_retries=${max_retries}
    ${response}    Post request    session    /api/warranty/save    ${body}
    log    ${response.text}
    Should Be Equal As Strings    ${response.status_code}    200
    [Return]    ${response}

Kiểm tra hàng hóa tồn tại bảo hành bảo trì
    [Arguments]    ${ma_hh_kv}
    ${product_id}       Lấy Master Product Id cho hàng hóa phân loại     ${ma_hh_kv}
    ${response}         Lấy thông tin bảo hành bảo trì                   ${product_id}
    ${list}             Get value from json                              ${response.json()}       $[*]
    ${length}           Get length                                       ${list}
    run keyword if      ${length}==0        run keywords
    ...     Update product thr API    none  ${ma_hh_kv}  none  none   none  IsWarranty=1
    ...     AND
    ...     Tạo thông tin bảo hành bảo trì cho hàng hóa     ${product_id}

Get thông tin hàng hóa theo mã hàng hóa
    [Arguments]    ${input_hang_hoa}
    ${headers}        Create Dictionary    branchid=${BRANCH_ID}       retailer=${RETAILER_NAME}           Authorization=${bearertoken}    content-type=application/json; charset=utf-8
    Create Session    session     ${API_URL}    headers=${headers}    verify=True   timeout=${timeout}     max_retries=${max_retries}
    ${response}    Get request    session    /products/suggest?tearm=${input_hang_hoa}
    log    ${response.text}
    Should Be Equal As Strings    ${response.status_code}    200
    [Return]    ${response}

Get id hàng hóa theo mã hàng hóa
    [Arguments]    ${input_hang_hoa}
    ${response}    Get thông tin hàng hóa theo mã hàng hóa    ${input_hang_hoa}
    ${id_hang_hoa}    get value from json   ${response.json()}    $..Id
    ${id_hang_hoa}    set variable    ${id_hang_hoa}[0]
    [Return]    ${id_hang_hoa}

Lấy tất cả thông tin sản phẩm trong phần danh mục hàng hóa Retail
    ${headers}        Create Dictionary    branchid=${BRANCH_ID}       retailer=${RETAILER_NAME}           Authorization=${bearertoken}    content-type=application/json; charset=utf-8
    Create Session    session     ${API_URL}    headers=${headers}    verify=True   timeout=${timeout}     max_retries=${max_retries}
    ${response}    Get request    session    /branchs/${BRANCH_ID}/masterproducts
    log    ${response.text}
    Should Be Equal As Strings    ${response.status_code}    200
    [Return]    ${response}

Lấy toàn bộ thông tin sản phẩm trong phần danh mục hàng hóa Retail
    [Documentation]    API này get ra tất cả hàng hóa trong gian hàng, param max = 2099
    [Arguments]    ${so_luong_hh}=1000
    ${headers}        Create Dictionary    branchid=${BRANCH_ID}       retailer=${RETAILER_NAME}           Authorization=${bearertoken}    content-type=application/json; charset=utf-8
    Create Session    session     ${API_URL}    headers=${headers}    verify=True   timeout=${timeout}     max_retries=${max_retries}
    ${response}    Get request    session    /branchs/${BRANCH_ID}/masterproducts?format=json&Includes=ProductAttributes&ForSummaryRow=true&CategoryId=0&AttributeFilter=%5B%5D&BranchId=-1&ProductTypes=&IsImei=2&IsFormulas=2&IsActive=true&AllowSale=&IsBatchExpireControl=2&ShelvesIds=&TrademarkIds=&StockoutDate=alltime&supplierIds=&isNewFilter=true&take=${so_luong_hh}&skip=0&page=1&pageSize=${so_luong_hh}&filter%5Blogic%5D=and
    log    ${response.text}
    Should Be Equal As Strings    ${response.status_code}    200
    [Return]    ${response}