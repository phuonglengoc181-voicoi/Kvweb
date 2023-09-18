*** Settings ***
Resource          import_api.robot

*** Variables ***
${endpoint_delete_price_book}    /pricebook/{0}
${endpoint_ds_bang_gia}    /pricebook/filter?includeAll=true&Includes=PriceBookBranches&Includes=PriceBookCustomerGroups&Includes=PriceBookUsers&Includes=PriceBookDependency&IncludeSortName=true&%24inlinecount=allpages
${endpoint_hh_trong_banggia}    /pricebook/getlistitems?PriceBookIds={0}&%24inlinecount=allpage
${endpoint_banggia_add_nhomhang}    /pricebook/addcategory
${endpoint_banggia_chinhsua_gia}    /pricebook/calcprice

*** Keywords ***
Delete price book thr API
    [Arguments]    ${name}
    [Timeout]    3 minute
    ${get_pricet_id}    Get price book id    ${name}
    ${endpoint_dl_price}    StringFormat.Format String    ${endpoint_delete_price_book}    ${get_pricet_id}
    ${headers}    create dictionary       Authorization=${bearertoken}     retailer=${RETAILER_NAME}
    Create Session    lolo    ${API_URL}    cookies=${resp.cookies}     verify=True       timeout=${timeout}     max_retries=${max_retries}
    ${resp1}=    Delete Request    lolo    ${endpoint_dl_price}      headers=${headers}
    Log    ${resp1.request.body}
    Log    ${resp1.json()}
    log    ${resp1.status_code}
    Should Be Equal As Strings    ${resp1.status_code}    200

Get total product in price book thr API
    [Arguments]    ${name}
    [Timeout]    3 minute
    ${price_id}    Get price book id    ${name}
    ${endpoint_hh_trong_banggia}    StringFormat.Format String    ${endpoint_hh_trong_banggia}    ${price_id}
    ${total}    Get data from API    ${endpoint_hh_trong_banggia}    $..Total
    Return From Keyword    ${total}

Get price book id
    [Arguments]    ${name}
    [Timeout]    3 minute
    ${jsonpath_price_book_id}    StringFormat.Format String    $..Data[?(@.Name=="{0}")].Id    ${name}
    ${get_pricet_id}    Get data from API    ${endpoint_ds_bang_gia}    ${jsonpath_price_book_id}
    Return From Keyword    ${get_pricet_id}

Assert price in price book thr API
    [Arguments]    ${ten_bang_gia}    ${ma_hh}    ${input_giamoi}
    ${giaban}    Get price of product in price book thr API    ${ten_bang_gia}    ${ma_hh}
    Should Be Equal As Numbers    ${giaban}    ${input_giamoi}

Get and compute new price incase discount % product in price book
    [Arguments]    ${ma_hh}    ${giamgia}    ${gia_ss}
    [Timeout]    5 minute
    ${giavon}    ${gianhap}    ${giaban}    Get cost, lastest purchase price, baseprice thr API    ${ma_hh}
    ${result_giavon}    Price after % discount product    ${giavon}    ${giamgia}
    ${result_gianhap}    Price after % discount product    ${gianhap}    ${giamgia}
    ${result_giaban}    Price after % discount product    ${giaban}    ${giamgia}
    ${giaban_bg}    Get price of product in price book thr API    ${gia_ss}    ${ma_hh}
    ${result_giaban_bg}    Price after % discount product    ${giaban_bg}    ${giamgia}
    ${new_price}    Run Keyword If    '${gia_ss}'=='Giá vốn'    Set Variable    ${result_giavon}
    ...    ELSE IF    '${gia_ss}'=='Giá chung' or '${gia_ss}'=='Giá hiện tại'    Set Variable    ${result_giaban}
    ...    ELSE IF    '${gia_ss}'=='Giá nhập lần cuối'    Set Variable    ${result_gianhap}
    ...    ELSE    Set Variable    ${result_giaban_bg}
    ${new_price}    Run Keyword If    ${new_price}<0    Set Variable    0
    ...    ELSE    Set Variable    ${new_price}
    Return From Keyword    ${new_price}

Get and compute new price incase discount VND product in price book
    [Arguments]    ${ma_hh}    ${giamgia}    ${gia_ss}
    [Timeout]    5 minute
    ${giavon}    ${gianhap}    ${giaban}    Get cost, lastest purchase price, baseprice thr API    ${ma_hh}
    ${result_giavon}    Minus and round 2    ${giavon}    ${giamgia}
    ${result_gianhap}    Minus and round 2    ${gianhap}    ${giamgia}
    ${result_giaban}    Minus and round 2    ${giaban}    ${giamgia}
    ${giaban_bg}    Get price of product in price book thr API    ${gia_ss}    ${ma_hh}
    ${result_giaban_bg}    Minus and round 2    ${giaban_bg}    ${giamgia}
    ${new_price}    Run Keyword If    '${gia_ss}'=='Giá vốn'    Set Variable    ${result_giavon}
    ...    ELSE IF    '${gia_ss}'=='Giá chung' or '${gia_ss}'=='Giá hiện tại'    Set Variable    ${result_giaban}
    ...    ELSE IF    '${gia_ss}'=='Giá nhập lần cuối'    Set Variable    ${result_gianhap}
    ...    ELSE    Set Variable    ${result_giaban_bg}
    ${new_price}    Run Keyword If    ${new_price}<0    Set Variable    0
    ...    ELSE    Set Variable    ${new_price}
    Return From Keyword    ${new_price}

Get and compute new price incase increase VND product in price book
    [Arguments]    ${ma_hh}    ${giamgia}    ${gia_ss}
    [Timeout]    5 minute
    ${giavon}    ${gianhap}    ${giaban}    Get cost, lastest purchase price, baseprice thr API    ${ma_hh}
    ${result_giavon}    Sum and round 2    ${giavon}    ${giamgia}
    ${result_gianhap}    Sum and round 2    ${gianhap}    ${giamgia}
    ${result_giaban}    Sum and round 2    ${giaban}    ${giamgia}
    ${giaban_bg}    Get price of product in price book thr API    ${gia_ss}    ${ma_hh}
    ${result_giaban_bg}    Sum and round 2    ${giaban_bg}    ${giamgia}
    ${new_price}    Run Keyword If    '${gia_ss}'=='Giá vốn'    Set Variable    ${result_giavon}
    ...    ELSE IF    '${gia_ss}'=='Giá chung'    Set Variable    ${result_giaban}
    ...    ELSE IF    '${gia_ss}'=='Giá nhập lần cuối'    Set Variable    ${result_gianhap}
    ...    ELSE    Set Variable    ${result_giaban_bg}
    Return From Keyword    ${new_price}

Get and compute new price incase increase % product in price book
    [Arguments]    ${ma_hh}    ${giamgia}    ${gia_ss}
    [Timeout]    5 minute
    ${giavon}    ${gianhap}    ${giaban}    Get cost, lastest purchase price, baseprice thr API    ${ma_hh}
    ${result_giavon}    Price after % increase product    ${giavon}    ${giamgia}
    ${result_gianhap}    Price after % increase product    ${gianhap}    ${giamgia}
    ${result_giaban}    Price after % increase product    ${giaban}    ${giamgia}
    ${giaban_bg}    Get price of product in price book thr API    ${gia_ss}    ${ma_hh}
    ${result_giaban_bg}    Price after % increase product    ${giaban_bg}    ${giamgia}
    ${new_price}    Run Keyword If    '${gia_ss}'=='Giá vốn'    Set Variable    ${result_giavon}
    ...    ELSE IF    '${gia_ss}'=='Giá chung'    Set Variable    ${result_giaban}
    ...    ELSE IF    '${gia_ss}'=='Giá nhập lần cuối'    Set Variable    ${result_gianhap}
    ...    ELSE    Set Variable    ${result_giaban_bg}
    Return From Keyword    ${new_price}

Assert price book is not avaiable thr API
    [Arguments]    ${ten_bang_gia}
    [Timeout]    3 minute
    ${all_price_book}    Get all price book name thr API
    List Should Not Contain Value    ${all_price_book}    ${ten_bang_gia}

Get all price book name thr API
    [Timeout]    3 minute
    ${all_price_book}    Get raw data from API    ${endpoint_ds_bang_gia}    $..CompareName
    Return From Keyword    ${all_price_book}

Assert product is not avaiable in price book
    [Arguments]    ${ten_bang_gia}    ${list_hh}
    [Timeout]    3 minute
    ${get_pb_id}    Get price book id    ${ten_bang_gia}
    ${endpoint_hh_trong_banggia}    StringFormat.Format String    ${endpoint_hh_trong_banggia}    ${get_pb_id}
    ${get_all_prd}    Get raw data from API    ${endpoint_hh_trong_banggia}    $..Code
    Log    ${get_all_prd}
    FOR    ${item_hh}    IN ZIP    ${list_hh}
        List Should Not Contain Value    ${get_all_prd}    ${item_hh}
    END

Get price of product in price book thr API
    [Arguments]    ${ten_bang_gia}    ${ma_sp}
    [Timeout]    5 minute
    ${get_pricebook_id}    Get price book id    ${ten_bang_gia}
    ${endpoint_bg}    StringFormat.Format String    ${endpoint_hh_trong_banggia}    ${get_pricebook_id}
    ${resp}    Get Request and return body    ${endpoint_bg}
    ${jsonpath_giaban}    StringFormat.Format String    $..Data[?(@.Code=="{0}")].Pb1    ${ma_sp}
    ${giaban}    Get data from response json    ${resp}    ${jsonpath_giaban}
    Return From Keyword    ${giaban}

Get price and value in tab Advanced settings
    [Arguments]    ${ten_bang_gia}
    [Timeout]    5 minute
    ${resp}    Get Request and return body    ${endpoint_ds_bang_gia}
    Log    ${resp}
    ${jsonpath_paren_id}    StringFormat.Format String    $..Data[?(@.Name=="{0}")].PriceBookDependency.ParentId    ${ten_bang_gia}
    ${jsonpath_value_%}    StringFormat.Format String    $..Data[?(@.Name=="{0}")].PriceBookDependency.ValueRatio    ${ten_bang_gia}
    ${jsonpath_value_vnd}    StringFormat.Format String    $..Data[?(@.Name=="{0}")].PriceBookDependency.Value    ${ten_bang_gia}
    ${get_paren_id}    Get data from response json    ${resp}    ${jsonpath_paren_id}
    ${get_value_%}    Get data from response json    ${resp}    ${jsonpath_value_%}
    ${get_value_vnd}    Get data from response json    ${resp}    ${jsonpath_value_vnd}
    ${value}    Run Keyword If    ${get_value_%}==0 and ${get_value_vnd}!=0    Set Variable    ${get_value_vnd}
    ...    ELSE IF    ${get_value_%}!=0 and ${get_value_vnd}==0    Set Variable    ${get_value_%}
    ...    ELSE    Set Variable    0
    Return From Keyword    ${get_paren_id}    ${value}

Assert price and value in tab Advanced settings in case discount all price
    [Arguments]    ${ten_bang_gia}    ${gia_ss}    ${value}
    [Timeout]    5 minute
    ${get_paren_id}    ${get_value}    Get price and value in tab Advanced settings    ${ten_bang_gia}
    ${get_pricebook_id}    Get price book id    ${gia_ss}
    ${praren_id}    Run Keyword If    '${gia_ss}'=='Giá vốn'    Set Variable    -2
    ...    ELSE IF    '${gia_ss}'=='Giá nhập lần cuối'    Set Variable    -1
    ...    ELSE IF    '${gia_ss}'=='Giá chung'    Set Variable    0
    ...    ELSE    Set Variable    ${get_pricebook_id}
    ${result_value}    Minus    0    ${value}
    Should Be Equal As Numbers    ${get_paren_id}    ${praren_id}
    Should Be Equal As Numbers    ${get_value}    ${result_value}

Assert price and value in tab Advanced settings in case increase all price
    [Arguments]    ${ten_bang_gia}    ${gia_ss}    ${value}
    [Timeout]    5 minute
    ${get_paren_id}    ${get_value}    Get price and value in tab Advanced settings    ${ten_bang_gia}
    ${get_pricebook_id}    Get price book id    ${gia_ss}
    ${praren_id}    Run Keyword If    '${gia_ss}'=='Giá vốn'    Set Variable    -2
    ...    ELSE IF    '${gia_ss}'=='Giá nhập lần cuối'    Set Variable    -1
    ...    ELSE IF    '${gia_ss}'=='Giá chungi'    Set Variable    0
    ...    ELSE    Set Variable    ${get_pricebook_id}
    Should Be Equal As Numbers    ${get_paren_id}    ${praren_id}
    Should Be Equal As Numbers    ${get_value}    ${value}

Changing price in price book thr API
    [Arguments]    ${ten_bang_gia}    ${ma_sp}    ${gia_moi}
    [Timeout]    3 minutes
    ${get_pb_id}    Get price book id    ${ten_bang_gia}
    ${get_prd_id}    Get product ID    ${ma_sp}
    ${payload}    StringFormat.Format String    {{"PricebookId":"{0}","ItemCalc":{{"PricebookId":"{0}","ProductId":"{1}","PriceDirect":"{2}"}}}}    ${get_pb_id}    ${get_prd_id}    ${gia_moi}
    Log    ${payload}
    ${headers1}=    Create Dictionary    Authorization=${bearertoken}    Content-Type=application/json;charset=utf-8    Retailer=${RETAILER_NAME}       BranchId=${BRANCH_ID}
    Create Session    lolo    ${API_URL}    cookies=${resp.cookies}     verify=True   timeout=${timeout}     max_retries=${max_retries}
    ${resp1}=    Post Request    lolo    /pricebook/calcPriceForAllItems    data=${payload}    headers=${headers1}
    Log    ${resp1.request.body}
    Log    ${resp1.json()}
    Log    ${resp1.status_code}
    Should Be Equal As Strings    ${resp1.status_code}    200
    Log to Console    ${resp1.json()}

Changing list price in price book thr API
    [Arguments]    ${ten_bang_gia}    ${list_prs}    ${list_price}
    [Timeout]    5 minutes
    FOR    ${item_pr}    ${item_price}    IN ZIP    ${list_prs}    ${list_price}
        Changing price in price book thr API    ${ten_bang_gia}    ${item_pr}    ${item_price}
    END

Get list products price by price book thr API
    [Arguments]    ${input_ten_banggia}    ${list_product}
    [Timeout]    3 minutes
    ${list_giaban}    Create List
    ${get_id_banggia}     Get price book id    ${input_ten_banggia}
    ${endpoint_pricebook}    StringFormat.Format String    ${endpoint_pricebook_detail}    ${get_id_banggia}
    ${get_resp}    Get Request and return body    ${endpoint_pricebook}
    FOR    ${input_ma_hh}    IN    @{list_product}
        ${jsonpath_giaban}    StringFormat.Format String    $..Data[?(@.Code == '{0}')].Pb1    ${input_ma_hh}
        ${get_giaban}    Get data from response json    ${get_resp}    ${jsonpath_giaban}
        Append To List    ${list_giaban}    ${get_giaban}
    END
    Return From Keyword    ${list_giaban}

Add new price book had parent
    [Arguments]    ${input_banggia}     ${input_banggia_cha}      ${input_discount}
    ${get_pb_cha_id}      Get price book id    ${input_banggia_cha}
    ${request_payload}    StringFormat.Format String    {{"PriceBook":{{"Id":0,"Name":"{0}","IsGlobal":true,"IsActive":true,"ForAllUser":true,"ForAllCusGroup":true,"StartDate":"2020-03-09T10:47:52.540Z","EndDate":"2025-03-09T10:47:52.540Z","price":0,"CommodityDisplayType":1,"discountTypes":{{"money":"VND","percent":"%"}},"CalcValueType":"%","CalcValue":{1},"CalcZone":true,"CalcPriceType":{2},"oparationTypes":{{"plus":"+","sub":"-"}},"oparation":"-","TotalPriceBookDetail":0,"UseAutoCreateProducts":false,"UseAutoRound":false,"UseAutoRoundValue":0,"selectedUser":[],"selectedBranch":[],"selectedCustomerGroup":[],"defaultCalcPriceType":-999999,"calcActive":1,"PriceBookCustomerGroups":[],"PriceBookUsers":[],"PriceBookBranches":[],"PriceBookDependencyDto":{{"ParentId":{2},"Value":null,"ValueRatio":-10,"IsAuto":true,"UseAutoRoundValue":null,"IsPlusSign":false,"UseAutoCreateProducts":false}}}},"IsUpdateProduct":false}}    ${input_banggia}     ${input_discount}     ${get_pb_cha_id}
    log    ${request_payload}
    ${headers}=    Create Dictionary    Authorization=${bearertoken}    Content-Type=application/json;charset=utf-8
    Create Session    lolo    ${API_URL}    cookies=${resp.cookies}    verify=True    debug=1   timeout=${timeout}     max_retries=${max_retries}
    ${resp1}=    Post Request    lolo    /pricebook    data=${request_payload}    headers=${headers}
    Log    ${resp1.request.body}
    Log    ${resp1.json()}
    log    ${resp1.status_code}
    Should Be Equal As Strings    ${resp1.status_code}    200

Update price formula increase percent thr API
    [Arguments]    ${input_banggia}     ${input_percent}      ${input_active}
    ${get_user_id}      Get User ID
    ${get_retailer_id}    Get RetailerID
    ${get_bg_id}      Get price book id     ${input_banggia}
    ${request_payload}   Set Variable     {"PriceBook":{"IdOld":0,"CompareName":"${input_banggia}","CompareIsActive":true,"CompareStartDate":"","CompareEndDate":"","CompareCommodityDisplayType":1,"TotalPriceBookDetail":9,"Id":${get_bg_id},"Name":"${input_banggia}","IsActive":${input_active},"IsGlobal":true,"CreatedDate":"","CreatedBy":${get_user_id},"ModifiedDate":"","ModifiedBy":${get_user_id},"RetailerId":${get_retailer_id},"StartDate":"2020-11-24T14:14:54.5430000+07:00","EndDate":"2022-11-24T14:14:54.5430000+07:00","ForAllUser":true,"ForAllCusGroup":true,"CommodityDisplayType":1,"PriceBookBranches":[],"PriceBookDetails":[],"PriceBookCustomerGroups":[],"PriceBookUsers":[],"Invoices":[],"AdrApplications":[],"PriceBookDependency":{"PriceBookId":${get_bg_id},"RetailerId":${get_user_id},"ParentId":0,"IsAuto":true,"ValueRatio":${input_percent},"IsPlusSign":true},"Returns":[],"discountTypes":{"money":"VND","percent":"%"},"CalcValueType":"%","CalcValue":${input_percent},"CalcZone":true,"CalcPriceType":0,"oparationTypes":{"plus":"+","sub":"-"},"oparation":"+","UseAutoCreateProducts":false,"UseAutoRound":false,"UseAutoRoundValue":0,"selectedUser":[],"selectedBranch":[],"selectedCustomerGroup":[],"defaultCalcPriceType":-999999,"PriceBookDependencyDto":{"ParentId":0,"Value":null,"ValueRatio":${input_percent},"IsAuto":true,"UseAutoRoundValue":null,"IsPlusSign":true,"UseAutoCreateProducts":null}},"IsUpdateProduct":true}
    log    ${request_payload}
    ${headers}=    Create Dictionary    Authorization=${bearertoken}    Content-Type=application/json;charset=utf-8
    Create Session    lolo    ${API_URL}    cookies=${resp.cookies}    verify=True    debug=1   timeout=${timeout}     max_retries=${max_retries}
    ${resp1}=    Post Request    lolo    /pricebook?kvuniqueparam=2020    data=${request_payload}    headers=${headers}
    Log    ${resp1.request.body}
    Log    ${resp1.json()}
    log    ${resp1.status_code}
    Should Be Equal As Strings    ${resp1.status_code}    200

Add product into pricebook thr API
    [Arguments]     ${input_banggia}    ${input_ma_hh}
    ${get_pr_id}      Get product id thr API    ${input_ma_hh}
    ${get_bg_id}      Get price book id    ${input_banggia}
    ${ton}      ${gia_ban}    Get Onhand and Baseprice frm API    ${input_ma_hh}
    ${request_payload}    Set Variable    {"ProductId":${get_pr_id},"PriceBookIds":[${get_bg_id}],"Price": ${gia_ban}}
    ${headers}=    Create Dictionary    Authorization=${bearertoken}    Content-Type=application/json;charset=utf-8
    Create Session    lolo    ${API_URL}    cookies=${resp.cookies}    verify=True    debug=1   timeout=${timeout}     max_retries=${max_retries}
    ${resp1}=    Post Request    lolo    /pricebook/addItemsIntoPricebookDetails?kvuniqueparam=2020    data=${request_payload}    headers=${headers}
    Log    ${resp1.request.body}
    Log    ${resp1.json()}
    log    ${resp1.status_code}
    Should Be Equal As Strings    ${resp1.status_code}    200

Remove product from pricebook thr API
    [Arguments]     ${input_banggia}    ${input_ma_hh}
    ${get_pr_id}      Get product id thr API    ${input_ma_hh}
    ${get_bg_id}      Get price book id    ${input_banggia}
    ${ton}      ${gia_ban}    Get Onhand and Baseprice frm API    ${input_ma_hh}
    ${enpoint_xoa_hh_banggia}    Set Variable    /pricebook/pricebookdeleteitems?PriceBookIds=${get_bg_id}&ProductIds=${get_pr_id}
    Create Session    lolo    ${API_URL}    cookies=${resp.cookies}     verify=True   timeout=${timeout}     max_retries=${max_retries}
    ${resp1}=    Delete Request    lolo    ${enpoint_xoa_hh_banggia}
    Log    ${resp1.request.body}
    Log    ${resp1.json()}
    log    ${resp1.status_code}
    Should Be Equal As Strings    ${resp1.status_code}    200

Thay đổi giá bán trong bảng giá bằng việc cộng trừ VNĐ theo giá chung
    [Documentation]    keyword này thay đổi "giá mới" = giá vốn + gia_cong_them
    [Arguments]    ${ten_bang_gia}      ${gia_cong_them}     ${id_bang_gia}     ${ma_hh_kv}
    ${gia_sp_kv}    Lấy giá hàng hóa trên KV    ${ma_hh_kv}
    ${retailer_id}    get retailerid
    ${sp_inf}          Lấy thông tin hàng hóa KV    ${ma_hh_kv}
    ${ten_hh_kv}       set variable     ${sp_inf['Data'][0]['FullName']}
    ${id_hang_hoa}        set variable     ${sp_inf['Data'][0]['Id']}
    ${body}    set variable    {"PricebookId":${id_bang_gia},"ProductNameKeyword":"${ten_hh_kv}","CategoryId":null,"IsUpdateCalc":false,"ItemCalc":{"PricebookId":${id_bang_gia},"ProductId":${id_hang_hoa},"ParentId":0,"Value":${gia_cong_them},"ValueRatio":null,"IsPlusSign":true,"IsApplyAllProducts":false}}
    ${headers}     Create Dictionary    branchid=${BRANCH_ID}   retailer=${RETAILER_NAME}    Authorization=${bearertoken}    content-type=application/json
    Create Session    API    ${API_URL}   verify=True   timeout=${timeout}     max_retries=${max_retries}
    ${response}=    Post Request    API   /pricebook/calcPriceForAllItems   data=${body}    headers=${headers}
    log    ${response.text}
    Should Be Equal As Strings    ${response.status_code}    200
    [Return]    ${response}

Thay đổi giá bán theo VND trong bảng giá qua API
    [Documentation]    keyword này thay đổi "giá mới" = giá vốn + gia_cong_them
    [Arguments]    ${ten_bang_gia}      ${gia_cong_them}     ${id_bang_gia}
    ${retailer_id}    get retailerid
    ${body}     set variable    { "PriceBook": { "IdOld": 0, "CompareName": "${ten_bang_gia}", "CompareIsActive": true, "CompareStartDate": "2022-01-04T15:00:23.1470000+07:00", "CompareEndDate": "2025-01-04T15:00:00.0000000+07:00", "CompareCommodityDisplayType": 1, "TotalPriceBookDetail": 3, "Id": ${id_bang_gia}, "Name": "${ten_bang_gia}", "IsActive": true, "IsGlobal": true, "CreatedDate": "2022-01-04T15:00:28.3370000+07:00", "CreatedBy": 1310980, "ModifiedDate": "2022-07-14T15:20:42.2300000+07:00", "ModifiedBy": 1310980, "RetailerId": ${retailer_id}, "StartDate": "2022-01-04T15:00:23.1470000+07:00", "EndDate": "2025-01-04T15:00:00.0000000+07:00", "ForAllUser": true, "ForAllCusGroup": true, "CommodityDisplayType": 1, "PriceBookBranches": [], "PriceBookDetails": [], "PriceBookCustomerGroups": [], "PriceBookUsers": [], "Invoices": [], "AdrApplications": [], "PriceBookDependency": { "PriceBookId": ${id_bang_gia}, "RetailerId": ${retailer_id}, "ParentId": -2, "IsAuto": false, "Value": 5000, "IsPlusSign": true }, "Returns": [], "discountTypes": { "money": "VND", "percent": "%" }, "CalcValueType": "VND", "CalcValue": ${gia_cong_them}, "CalcZone": false, "CalcPriceType": -2, "oparationTypes": { "plus": "+", "sub": "-" }, "oparation": "+", "UseAutoCreateProducts": false, "UseAutoRound": false, "UseAutoRoundValue": 0, "selectedUser": [], "selectedBranch": [], "selectedCustomerGroup": [], "defaultCalcPriceType": -999999, "PriceBookDependencyDto": { "ParentId": -2, "Value": ${gia_cong_them}, "ValueRatio": null, "IsAuto": false, "UseAutoRoundValue": null, "IsPlusSign": true, "UseAutoCreateProducts": null } }, "IsUpdateProduct": true }
    ${headers}     Create Dictionary    branchid=${BRANCH_ID}   retailer=${RETAILER_NAME}    Authorization=${bearertoken}    content-type=application/json
    Create Session    API    ${API_URL}   verify=True   timeout=${timeout}     max_retries=${max_retries}
    ${response}=    Post Request    API   /pricebook   data=${body}    headers=${headers}
    log    ${response.text}
    Should Be Equal As Strings    ${response.status_code}    200
    [Return]    ${response}

Thêm mới hàng hóa vào bảng giá qua API
    [Arguments]    ${ten_bang_gia}     ${ma_sp_kv}
    ${id_bang_gia}    Lấy id bảng giá    ${ten_bang_gia}
    ${id_hang_hoa}    Get id hàng hóa theo mã hàng hóa        ${ma_sp_kv}
    ${resp}    Kiểm tra hàng hóa trong bảng giá      ${id_bang_gia}     ${ma_sp_kv}
    ${check}    run keyword and return status      should contain               ${resp.text}         "Id":${id_hang_hoa}
    run keyword if    '${check}'=='False'     Thêm mới hàng hóa vào bảng giá    ${id_bang_gia}       ${id_hang_hoa}

Thêm mới hàng hóa vào bảng giá
    [Arguments]    ${id_bang_gia}      ${id_hang_hoa}
    ${body}     set variable    { "ProductId": ${id_hang_hoa}, "PriceBookIds": [ ${id_bang_gia} ] }
    ${headers}     Create Dictionary    branchid=${BRANCH_ID}   retailer=${RETAILER_NAME}    Authorization=${bearertoken}    content-type=application/json
    Create Session    API    ${API_URL}   verify=True   timeout=${timeout}     max_retries=${max_retries}
    ${response}=    Post Request    API   /pricebook/addItemsIntoPricebookDetails   data=${body}    headers=${headers}
    log    ${response.text}
    Should Be Equal As Strings    ${response.status_code}    200
    [Return]    ${response}

Xóa hàng hóa khỏi bảng giá qua API
    [Arguments]    ${ten_bang_gia}     ${ma_sp_kv}
    ${id_bang_gia}    Lấy id bảng giá    ${ten_bang_gia}
    ${id_hang_hoa}    Get id hàng hóa theo mã hàng hóa        ${ma_sp_kv}
    ${resp}        Kiểm tra hàng hóa trong bảng giá      ${id_bang_gia}         ${ma_sp_kv}
    ${check}    run keyword and return status      should contain               ${resp.text}         "Id":${id_hang_hoa}
    run keyword if    '${check}'=='True'     Xóa hàng hóa khỏi bảng giá         ${id_bang_gia}       ${id_hang_hoa}

Xóa hàng hóa khỏi bảng giá
    [Arguments]    ${id_bang_gia}      ${id_hang_hoa}
    ${headers}     Create Dictionary    branchid=${BRANCH_ID}   retailer=${RETAILER_NAME}    Authorization=${bearertoken}
    Create Session    API    ${API_URL}   verify=True   timeout=${timeout}     max_retries=${max_retries}
    ${response}=    Delete Request    API   /pricebook/pricebookdeleteitems?ProductIds=${id_hang_hoa}&PriceBookIds=${id_bang_gia}    headers=${headers}
    log    ${response.text}
    Should Be Equal As Strings    ${response.status_code}    200
    [Return]    ${response}

Get thông tin bảng giá qua API
    [Arguments]    ${id_bang_gia}       ${ten_hang_hoa}
    ${headers}     Create Dictionary    branchid=${BRANCH_ID}   retailer=${RETAILER_NAME}    Authorization=${bearertoken}    content-type=application/json
    Create Session    API    ${API_URL}   verify=True   timeout=${timeout}     max_retries=${max_retries}
    ${response}=    Get Request    API   /pricebook/getlistitems?PriceBookIds=${id_bang_gia}&%24inlinecount=allpages&%24top=50    headers=${headers}
    log    ${response.json()}
    Should Be Equal As Strings    ${response.status_code}    200
    ${gia_moi}      get value from json    ${response.json()}       $.Data[?(@.Name=='${ten_hang_hoa}')].Pb1
    ${gia_moi}      set variable    ${gia_moi}[0]
    set test variable    ${gia_moi}     ${gia_moi}
    [Return]    ${gia_moi}

Get giá hàng hóa trong bảng giá qua API
    [Arguments]    ${id_bang_gia}       ${ma_sp_kv}
    ${headers}     Create Dictionary    branchid=${BRANCH_ID}   retailer=${RETAILER_NAME}    Authorization=${bearertoken}    content-type=application/json
    Create Session    API    ${API_URL}   verify=True   timeout=${timeout}     max_retries=${max_retries}
    ${response}=    Get Request    API   /pricebook/getlistitems?PriceBookIds=${id_bang_gia}&%24inlinecount=allpages&ProductKeyword=${ma_sp_kv}&%24top=15    headers=${headers}
    log    ${response.json()}
    Should Be Equal As Strings    ${response.status_code}    200
    ${gia_moi}      get value from json    ${response.json()}       $.Data[?(@.Code=='${ma_sp_kv}')].Pb1
    ${gia_moi}      set variable    ${gia_moi}[0]
    set test variable    ${gia_moi}     ${gia_moi}
    [Return]    ${gia_moi}


Get thông tin bảng giá
    [Arguments]    ${id_bang_gia}
    ${headers}     Create Dictionary    branchid=${BRANCH_ID}   retailer=${RETAILER_NAME}    Authorization=${bearertoken}    content-type=application/json
    Create Session    API    ${API_URL}   verify=True   timeout=${timeout}     max_retries=${max_retries}
    ${response}=    Get Request    API     /pricebook/getlistitems?PriceBookIds=${id_bang_gia}&%24inlinecount=allpages&%24top=50   headers=${headers}
    log    ${response.text}
    [Return]    ${response}

Kiểm tra hàng hóa trong bảng giá
    [Arguments]    ${id_bang_gia}      ${ma_sp_kv}
    ${headers}     Create Dictionary    branchid=${BRANCH_ID}   retailer=${RETAILER_NAME}    Authorization=${bearertoken}    content-type=application/json
    Create Session    API    ${API_URL}   verify=True   timeout=${timeout}     max_retries=${max_retries}
    ${response}=    Get Request    API  /pricebook/getlistitems?PriceBookIds=${id_bang_gia}&%24inlinecount=allpages&ProductKeyword=${ma_sp_kv}&%24top=15    headers=${headers}
    log    ${response.text}
    [Return]    ${response}

Kiểm tra bảng giá đã được tạo
    [Arguments]    ${name}      ${input_ten_banggia}=${name}     ${ten_chi_nhanh}=Chi nhánh trung tâm
    ${get_pricet_id}    Get price book id   ${name}
    run keyword if    '${get_pricet_id}'=='0'       Tạo bảng giá theo tên chi nhánh qua API     ${input_ten_banggia}    ${ten_chi_nhanh}

Lấy id bảng giá
    [Arguments]    ${ten_bang_gia}
    ${pricebook_id}    Get price book id      ${ten_bang_gia}
    set test variable    ${pricebook_id}      ${pricebook_id}
    [Return]    ${pricebook_id}

Ngừng hoạt động bảng giá
    [Arguments]    ${ten_bang_gia}      ${ten_chi_nhanh}=Chi nhánh trung tâm
    ${get_branch_id}      Get BranchID by BranchName    ${ten_chi_nhanh}
    ${get_id_banggia}     Lấy id bảng giá               ${ten_bang_gia}
    ${get_retailer_id}    Get RetailerID
    ${get_user_id}      Get User ID
    ${request_payload}    set variable    { "PriceBook": { "IdOld": 0, "CompareName": "${ten_bang_gia}", "CompareIsActive": true, "CompareStartDate": "2022-01-27T09:56:17.0970000+07:00", "CompareEndDate": "2028-01-27T09:56:17.0970000+07:00", "CompareCommodityDisplayType": 1, "TotalPriceBookDetail": 0, "Id": ${get_id_banggia}, "Name": "${ten_bang_gia}", "IsActive": false, "IsGlobal": false, "CreatedDate": "2022-08-11T10:25:53.0200000+07:00", "CreatedBy": ${get_user_id}, "RetailerId": ${get_retailer_id}, "StartDate": "2022-01-27T09:56:17.0970000+07:00", "EndDate": "2028-01-27T09:56:17.0970000+07:00", "ForAllUser": true, "ForAllCusGroup": true, "CommodityDisplayType": 1, "PriceBookBranches": [ { "BranchId": ${get_branch_id} } ], "PriceBookDetails": [], "PriceBookCustomerGroups": [], "PriceBookUsers": [], "Invoices": [], "AdrApplications": [], "Returns": [], "discountTypes": { "money": "VND", "percent": "%" }, "CalcValueType": "%", "CalcValue": 0, "CalcZone": true, "CalcPriceType": -999999, "oparationTypes": { "plus": "+", "sub": "-" }, "oparation": "+", "UseAutoCreateProducts": false, "UseAutoRound": false, "UseAutoRoundValue": 0, "selectedUser": [], "selectedBranch": [ ${get_branch_id} ], "selectedCustomerGroup": [], "defaultCalcPriceType": -999999, "calcActive": 1 }, "IsUpdateProduct": false }
    log    ${request_payload}
    ${headers}=    Create Dictionary    Authorization=${bearertoken}    Content-Type=application/json;      Retailer=${RETAILER_NAME}       BranchId=${BRANCH_ID}
    Create Session    lolo    ${API_URL}    cookies=${resp.cookies}    verify=True    debug=1   timeout=${timeout}     max_retries=${max_retries}
    ${resp1}=    Post Request    lolo    /pricebook    data=${request_payload}    headers=${headers}
    Log    ${resp1.request.body}
    Log    ${resp1.json()}
    log    ${resp1.status_code}
    Should Be Equal As Strings    ${resp1.status_code}    200
    Log to Console    ${resp1.json()}

Active hoạt động bảng giá
    [Arguments]    ${ten_bang_gia}      ${ten_chi_nhanh}=Chi nhánh trung tâm
    ${get_branch_id}      Get BranchID by BranchName    ${ten_chi_nhanh}
    ${get_id_banggia}     Lấy id bảng giá               ${ten_bang_gia}
    ${get_retailer_id}    Get RetailerID
    ${get_user_id}      Get User ID
    ${request_payload}  set variable    { "PriceBook": { "IdOld": 0, "CompareName": "${ten_bang_gia}", "CompareIsActive": false, "CompareStartDate": "2022-01-27T09:56:17.0970000+07:00", "CompareEndDate": "2028-01-27T09:56:17.0970000+07:00", "CompareCommodityDisplayType": 1, "TotalPriceBookDetail": 0, "Id": ${get_id_banggia}, "Name": "${ten_bang_gia}", "IsActive": true, "IsGlobal": false, "CreatedDate": "2022-08-11T10:25:53.0200000+07:00", "CreatedBy": ${get_user_id}, "ModifiedDate": "2022-08-11T11:02:30.1900000+07:00", "ModifiedBy": ${get_user_id}, "RetailerId": ${get_retailer_id}, "StartDate": "2022-01-27T09:56:17.0970000+07:00", "EndDate": "2028-01-27T09:56:17.0970000+07:00", "ForAllUser": true, "ForAllCusGroup": true, "CommodityDisplayType": 1, "PriceBookBranches": [ { "BranchId": ${get_branch_id} } ], "PriceBookDetails": [], "PriceBookCustomerGroups": [], "PriceBookUsers": [], "Invoices": [], "AdrApplications": [], "Returns": [], "discountTypes": { "money": "VND", "percent": "%" }, "CalcValueType": "%", "CalcValue": 0, "CalcZone": true, "CalcPriceType": -999999, "oparationTypes": { "plus": "+", "sub": "-" }, "oparation": "+", "UseAutoCreateProducts": false, "UseAutoRound": false, "UseAutoRoundValue": 0, "selectedUser": [], "selectedBranch": [ ${get_branch_id} ], "selectedCustomerGroup": [], "defaultCalcPriceType": -999999, "calcActive": 1 }, "IsUpdateProduct": false }
    log    ${request_payload}
    ${headers}=    Create Dictionary    Authorization=${bearertoken}    Content-Type=application/json;      Retailer=${RETAILER_NAME}       BranchId=${BRANCH_ID}
    Create Session    lolo    ${API_URL}    cookies=${resp.cookies}    verify=True    debug=1   timeout=${timeout}     max_retries=${max_retries}
    ${resp1}=    Post Request    lolo    /pricebook    data=${request_payload}    headers=${headers}
    Log    ${resp1.request.body}
    Log    ${resp1.json()}
    log    ${resp1.status_code}
    Should Be Equal As Strings    ${resp1.status_code}    200
    Log to Console    ${resp1.json()}

Xóa bảng giá qua API
    [Arguments]    ${name}
    Delete price book thr API   ${name}

Tạo bảng giá mới áp dụng toàn bộ hệ thống
    [Arguments]    ${ten_bang_gia}=random      ${oparation}=-      ${%_giam_gia}=-20     ${IsPlusSign}=false
    ${random}     generate random string     10     [LETTERS][NUMBERS]
    ${ten_bang_gia}     set variable if        '${ten_bang_gia}'=='random'    ${random}       ${ten_bang_gia}
    ${calc_value}    remove string    ${%_giam_gia}  -
    log    ${calc_value}
    log    ${%_giam_gia}
    ${request_payload}    set variable    {"PriceBook":{"Id":0,"Name":"${ten_bang_gia}","IsGlobal":true,"IsActive":true,"ForAllUser":true,"ForAllCusGroup":true,"StartDate":"2023-07-20T04:03:46.806Z","EndDate":"2028-07-19T04:03:46.806Z","price":0,"CommodityDisplayType":1,"discountTypes":{"money":"VND","percent":"%"},"CalcValueType":"%","CalcValue":${calc_value},"CalcZone":true,"CalcPriceType":0,"oparationTypes":{"plus":"+","sub":"-"},"oparation":"${oparation}","TotalPriceBookDetail":0,"UseAutoCreateProducts":false,"UseAutoRound":false,"UseAutoRoundValue":0,"selectedUser":[],"selectedBranch":[],"selectedCustomerGroup":[],"defaultCalcPriceType":-999999,"calcActive":1,"PriceBookCustomerGroups":[],"PriceBookUsers":[],"PriceBookBranches":[],"PriceBookDependencyDto":{"ParentId":0,"Value":null,"ValueRatio":${%_giam_gia},"IsAuto":true,"UseAutoRoundValue":null,"IsPlusSign":${IsPlusSign},"UseAutoCreateProducts":false}},"IsUpdateProduct":false}
    log    ${request_payload}
    ${headers}=    Create Dictionary    Authorization=${bearertoken}    Content-Type=application/json;      Retailer=${RETAILER_NAME}       BranchId=${BRANCH_ID}
    Create Session    lolo    ${API_URL}    cookies=${resp.cookies}    verify=True    debug=1   timeout=${timeout}     max_retries=${max_retries}
    ${resp1}=    Post Request    lolo    /pricebook    data=${request_payload}    headers=${headers}
    set test variable    ${ten_bang_gia}    ${ten_bang_gia}
    set test variable    ${%_khuyen_mai}    ${calc_value}
    Log    ${resp1.request.body}
    Log    ${resp1.json()}
    log    ${resp1.status_code}
    Should Be Equal As Strings    ${resp1.status_code}    200
    Log to Console    ${resp1.json()}
    [Return]    ${resp1}

Kiểm tra bảng giá đã được xóa
    [Arguments]     ${ten_bang_gia}
    ${pricebook_id}    Lấy id bảng giá      ${ten_bang_gia}
    run keyword if    '${pricebook_id}'!='0'    Xóa bảng giá qua API    ${ten_bang_gia}

Sửa bảng giá
    [Documentation]    sửa tên, số % và + - %
    ...     chạy key "Tạo bảng giá áp dụng toàn bộ hệ thống" để lấy ${compare_start_date}   ${compare_end_date}
    [Arguments]    ${ten_bang_gia}      ${ten_thay_doi}     ${compare_start_date}   ${compare_end_date}   ${%value_old}=-20     ${%value_new}=20     ${oparation}=+
    ${pricebook_id}    Lấy id bảng giá     ${ten_bang_gia}
    ${time}    get current date
    ${request_payload}    set variable    { "PriceBook": { "IdOld": 0, "CompareName": "${ten_bang_gia}", "CompareIsActive": true, "CompareStartDate": "${compare_start_date}", "CompareEndDate": "${compare_end_date}", "CompareCommodityDisplayType": 1, "TotalPriceBookDetail": 1, "Id": ${pricebook_id}, "Name": "${ten_thay_doi}", "IsActive": true, "IsGlobal": true, "CreatedDate": "${time}", "CreatedBy": 1384234, "ModifiedDate": "${time}", "ModifiedBy": 1384234, "RetailerId": ${retailer_id}, "StartDate": "${compare_start_date}", "EndDate": "${compare_end_date}", "ForAllUser": true, "ForAllCusGroup": true, "CommodityDisplayType": 1, "PriceBookBranches": [], "PriceBookDetails": [], "PriceBookCustomerGroups": [], "PriceBookUsers": [], "Invoices": [], "AdrApplications": [], "PriceBookDependency": { "PriceBookId": ${pricebook_id}, "RetailerId": ${retailer_id}, "ParentId": 0, "IsAuto": true, "ValueRatio": ${%value_old}, "IsPlusSign": false }, "Returns": [], "discountTypes": { "money": "VND", "percent": "%" }, "CalcValueType": "%", "CalcValue": ${%value_new}, "CalcZone": true, "CalcPriceType": 0, "oparationTypes": { "plus": "+", "sub": "-" }, "oparation": "${oparation}", "UseAutoCreateProducts": false, "UseAutoRound": false, "UseAutoRoundValue": 0, "selectedUser": [], "selectedBranch": [], "selectedCustomerGroup": [], "defaultCalcPriceType": -999999, "PriceBookDependencyDto": { "ParentId": 0, "Value": null, "ValueRatio": ${%value_new}, "IsAuto": true, "UseAutoRoundValue": null, "IsPlusSign": true, "UseAutoCreateProducts": false } }, "IsUpdateProduct": true }
    log    ${request_payload}
    ${headers}=    Create Dictionary    Authorization=${bearertoken}    Content-Type=application/json;      Retailer=${RETAILER_NAME}       BranchId=${BRANCH_ID}
    Create Session    lolo    ${API_URL}    cookies=${resp.cookies}    verify=True    debug=1   timeout=${timeout}     max_retries=${max_retries}
    ${resp1}=    Post Request    lolo    /pricebook    data=${request_payload}    headers=${headers}
    set test variable    ${ten_bang_gia}    ${ten_bang_gia}
    Log    ${resp1.request.body}
    Log    ${resp1.json()}
    log    ${resp1.status_code}
    Should Be Equal As Strings    ${resp1.status_code}    200
    Log to Console    ${resp1.json()}

Lấy ID bảng giá theo tên bảng giá
    [Arguments]    ${ten_bang_gia}
    ${id_bang_gia}    get id của bảng giá qua api     ${ten_bang_gia}
    set test variable     ${id_bang_gia}     ${id_bang_gia}