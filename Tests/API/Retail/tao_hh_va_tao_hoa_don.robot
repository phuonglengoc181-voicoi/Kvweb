*** Settings ***
Resource    ../../../Api/api_video_instruction.robot
Resource    ../../../Api/import_api.robot
Resource    ../../../Api/api_retail_products.robot
Suite Setup        run keyword    Get BearerToken as suite variable    admin

*** Test Cases ***
tạo hàng hóa và tạo hóa đơn
    [Tags]    phuongltn
#    Kiểm tra nhóm hàng đã được tạo    auto1
#    tạo X hàng hóa và add vào list cần mua, sau đó tạo đơn hàng với mỗi hàng hóa đó    2
#    Add product thr API    ${ui_product_code}    ${ten_sp}    ${ten_nhom}    ${gia_ban}    ${giavon}    ${ton}
    ${resp}    API lấy thông tin danh sách hàng hóa
    ${list_hh}    get value from json    ${resp.json()}    $..products[*].name
    FOR    ${i}    IN RANGE    50
        ${ten_sp}=    Set Variable    ${list_hh}[${i}]
        Run Keyword If    '+' in '''${ten_sp}'''    Continue For Loop
        API tạo hóa đơn từ màn Bán hàng của Retail    	${ten_sp}
    END

*** Keywords ***
tạo X hàng hóa và add vào list cần mua, sau đó tạo đơn hàng với mỗi hàng hóa đó
    [Arguments]    ${so_luong_hh_can_tao}
    @{list_ten_hh}    create list
    @{list_ma_hh}    create list
    FOR    ${i}    IN RANGE    ${so_luong_hh_can_tao}
        ${ma_hh_kv}    generate random string     10     [LETTERS][NUMBERS]
        ${ten_hh_kv}    generate random string     10     [LETTERS][NUMBERS]
        Kiểm tra hàng hóa KV đã được tạo     ${ma_hh_kv}     ${ten_hh_kv}     auto1    7000    6500
        append to list    ${list_ten_hh}    ${ten_hh_kv}
        log    ${list_ten_hh}
        append to list    ${list_ma_hh}    ${ma_hh_kv}
        log    ${list_ma_hh}
    END
    FOR    ${i}    IN RANGE    ${so_luong_hh_can_tao}
        API tạo hóa đơn từ màn Bán hàng của Retail    ${list_ten_hh}[${i}]    ${list_ma_hh}[${i}]
    END

API tạo hóa đơn từ màn Bán hàng của Retail
    [Arguments]     ${ten_hh_kv}
#    ${resp}    API get current session màn bán hàng của Retail
#    ${user_id}    get value from json   ${resp.json()}    $..UserId
#    ${user_id}    set variable    ${user_id}[0]
#    ${user_name}    get value from json   ${resp.json()}    $.UserName
#    ${user_name}    set variable    ${user_name}[0]

    ${user_id}    set variable    180969
    ${user_name}    set variable    admin

    ${ten_hh_kv}    remove string    ${ten_hh_kv}    "
    ${ma_hh_kv}    Lấy mã hàng hóa trên KV theo tên hàng hóa    ${ten_hh_kv}
    ${price}    Lấy giá hàng hóa trên KV    ${ma_hh_kv}
    ${random_code}     generate random string     10     [LETTERS][NUMBERS]
    ${id_hang_hoa}    Get id hàng hóa theo mã hàng hóa    ${ma_hh_kv}
    ${headers}     Create Dictionary        content-type=application/json      Authorization=${bearertoken}  retailer=${RETAILER_NAME}   branchid=${BRANCH_ID}
#    ${body}    set variable    { "Invoice": { "BranchId": ${BRANCH_ID}, "RetailerId": ${retailer_id}, "UpdateInvoiceId": 0, "UpdateReturnId": 0, "SoldById": ${user_id}, "SoldBy": { "GivenName": "admin", "Id": ${user_id}, "IsActive": true, "IsAdmin": true, "Language": "vi-VN", "Type": 0, "UserName": "${user_name}", "isDeleted": false }, "SaleChannelId": 0, "Seller": { "GivenName": "${user_name}", "Id": ${user_id}, "IsActive": true, "IsAdmin": true, "Language": "vi-VN", "Type": 0, "UserName": "${user_name}", "isDeleted": false }, "OrderCode": "", "Code": "${random_code}", "InvoiceDetails": [ { "BasePrice": ${price}, "Price": ${price}, "ProductId": ${id_hang_hoa}, "Quantity": 1, "ProductCode": "${ma_hh_kv}", "Weight": 0, "ProductName": "${ten_hh_kv}", "OriginPrice": ${price} } ] }, "UsingCod": 1, "Payments": [], "Status": 3, "Total": ${price}, "Surcharge": 0, "Type": 1, "addToAccount": "0", "PayingAmount": 0, "TotalBeforeDiscount": ${price}, "ProductDiscount": 0, "CreatedBy": ${user_id} } }
    ${body}    set variable    { "Invoice": { "BranchId": ${BRANCH_ID}, "RetailerId": ${retailer_id}, "SoldById": ${user_id}, "SoldBy": { "Id": ${user_id}, "IsActive": true, "IsAdmin": true, "Language": "vi-VN", "Type": 0, "UserName": "${user_name}", "isDeleted": false }, "SaleChannelId": 0, "Seller": { "Id": ${user_id}, "IsActive": true, "IsAdmin": true, "Language": "vi-VN", "Type": 0, "UserName": "${user_name}", "isDeleted": false }, "OrderCode": "", "Code": "${random_code}", "InvoiceDetails": [ { "BasePrice": ${price}, "Price": ${price}, "ProductId": ${id_hang_hoa}, "Quantity": 1, "ProductCode": "${ma_hh_kv}", "ProductName": "${ten_hh_kv}", "OriginPrice": ${price} } ], "UsingCod": 0, "Status": 1, "Total": ${price}, "Surcharge": 0, "Type": 1, "addToAccount": "0", "PayingAmount": ${price}, "TotalBeforeDiscount": ${price}, "ProductDiscount": 0, "CreatedBy": ${user_id} } }
    log    ${body}
    Create Session    API     ${api_sale_url}     headers=${headers}    verify=True
    ${response}     Post Request    API    /invoices     data=${body}
    log    ${response.text}
    Should Be Equal As Strings    ${response.status_code}    200
    [Return]      ${response}

API get current session màn bán hàng của Retail
    [Documentation]    API này get ra thông tin như userID, các chi nhánh...
    ${headers}     Create Dictionary        content-type=application/json      Authorization=${bearertoken}  retailer=${RETAILER_NAME}   branchid=${BRANCH_ID}
    Create Session    API     ${api_sale_url}     headers=${headers}    verify=True
    ${response}     Get Request    API    /retailers/currentsession
    log    ${response.text}
    Should Be Equal As Strings    ${response.status_code}    200
    [Return]      ${response}