*** Settings ***
Library           Collections
Library           RequestsLibrary
Library           SeleniumLibrary
Library           OperatingSystem
Library           String
Library           JSONLibrary
Library           StringFormat
Resource          ../../../../Api/api_access.robot
Resource          ../../../../Api/api_nha_cung_cap.robot
Resource          ../../../../Api/api_doi_tac_giaohang.robot
Resource          ../../../../Api/api_khachhang.robot

*** Keywords ***
Add customers
    [Arguments]    ${makh}    ${tenkh}    ${sdt}    ${diachi}
    ${retailer_id}    Get RetailerID
    ${data_str}    StringFormat.Format String    {{"Customer":{{"BranchId":{0},"IsActive":true,"Type":0,"temploc":"","tempw":"","Code":"{1}","Name":"{2}","ContactNumber":"{3}","Address":"{4}","LocationName":"","WardName":"","CustomerGroupDetails":[],"RetailerId":{5},"Uuid":""}}}}    ${BRANCH_ID}    ${makh}    ${tenkh}    ${sdt}
    ...    ${diachi}    ${retailer_id}
    log    ${data_str}
    ${headers1}=    Create Dictionary    Authorization=${bearertoken}    Content-Type=application/json;charset=utf-8
    Create Session    lolo    ${API_URL}    cookies=${resp.cookies}   timeout=${timeout}     max_retries=${max_retries}
    ${resp3}=    Post Request    lolo    /customers    data=${data_str}    headers=${headers1}
    Log    ${resp3.request.body}
    Log    ${resp3.json()}
    log    ${resp3.status_code}
    Should Be Equal As Strings    ${resp3.status_code}    200


Add customers with customer group
    [Arguments]    ${makh}    ${tenkh}    ${nhom_kh}
    ${retailer_id}    Get RetailerID
    ${get_nhom_kh_id}     Get customer group id thr API    ${nhom_kh}
    ${data_str}    StringFormat.Format String    {{"Customer":{{"BranchId":{0},"IsActive":true,"Type":0,"temploc":"","tempw":"","Code":"{1}","Name":"{2}","Organization":"","ContactNumber":"","LocationName":"","WardName":"","CustomerGroupDetails":[{{"GroupId":{3}}}],"RetailerId":{4},"Uuid":""}}}}    ${BRANCH_ID}    ${makh}    ${tenkh}     ${get_nhom_kh_id}    ${retailer_id}
    log    ${data_str}
    ${headers1}=    Create Dictionary    Authorization=${bearertoken}    Content-Type=application/json;charset=utf-8
    Create Session    lolo    ${API_URL}    cookies=${resp.cookies}   timeout=${timeout}     max_retries=${max_retries}
    ${resp3}=    Post Request    lolo    /customers    data=${data_str}    headers=${headers1}
    Log    ${resp3.request.body}
    Log    ${resp3.json()}
    log    ${resp3.status_code}
    Should Be Equal As Strings    ${resp3.status_code}    200

Add customer with address
    [Arguments]    ${input_khuvuc}    ${input_phuongxa}    ${input_ma_kh}    ${input_ten_kh}    ${input_sdt}    ${input_ngaysinh}
    ...    ${input_diachi}    ${input_gioitinh}
    ${request_payload}    StringFormat.Format String    {{"Customer":{{"BranchId":{0},"IsActive":true,"Type":0,"temploc":"{1}","tempw":"{2}","Code":"{3}","Name":"{4}","ContactNumber":"{5}","BirthDate":"{6}","Address":"{7}","LocationName":"Hà Nội - Quận Hoàng Mai","WardName":"Phường Hoàng Liệt","LocationId":244,"Gender":{8},"CustomerGroupDetails":[],"RetailerId":307027,"Uuid":"a445b010-51fa-4a59-9d16-a4dfae4257ba"}}}}    ${BRANCH_ID}    ${input_khuvuc}    ${input_phuongxa}    ${input_ma_kh}
    ...    ${input_ten_kh}    ${input_sdt}    ${input_ngaysinh}    ${input_diachi}    ${input_gioitinh}
    log    ${request_payload}
    ${headers1}=    Create Dictionary    Authorization=${bearertoken}    Content-Type=application/json;charset=utf-8
    Create Session    lolo    ${API_URL}    cookies=${resp.cookies}   timeout=${timeout}     max_retries=${max_retries}
    ${resp3}=    Post Request    lolo    /customers    data=${request_payload}    headers=${headers1}
    Log    ${resp3.request.body}
    Log    ${resp3.json()}
    log    ${resp3.status_code}
    Should Be Equal As Strings    ${resp3.status_code}    200

Add customer with birthday
    [Arguments]    ${input_ma_kh}    ${input_ten_kh}    ${input_ngaysinh}
    ${request_payload}    StringFormat.Format String    {{"Customer":{{"BranchId":{0},"IsActive":true,"Type":0,"temploc":"","tempw":"","Code":"{1}","Name":"{2}","ContactNumber":"","BirthDate":"{3}","Address":"","LocationName":"","WardName":"","CustomerGroupDetails":[],"RetailerId":307027,"Uuid":""}}}}    ${BRANCH_ID}    ${input_ma_kh}
    ...    ${input_ten_kh}    ${input_ngaysinh}
    log    ${request_payload}
    ${headers1}=    Create Dictionary    Authorization=${bearertoken}    Content-Type=application/json;charset=utf-8
    Create Session    lolo    ${API_URL}    cookies=${resp.cookies}   timeout=${timeout}     max_retries=${max_retries}
    ${resp3}=    Post Request    lolo    /customers    data=${request_payload}    headers=${headers1}
    Log    ${resp3.request.body}
    Log    ${resp3.json()}
    log    ${resp3.status_code}
    Should Be Equal As Strings    ${resp3.status_code}    200

Add partner delivery
    [Arguments]    ${input_ma_dtgh}    ${input_ten_dtgh}    ${input_sdt}
    ${data_payload}    StringFormat.Format String    {{"PartnerDelivery":{{"Type":0,"temploc":"","tempw":"","Code":"{0}","Name":"{1}","ContactNumber":"{2}","PartnerDeliveryGroupDetails":[],"RetailerId":307027,"LocationName":"","WardName":""}}}}    ${input_ma_dtgh}    ${input_ten_dtgh}    ${input_sdt}
    log    ${data_payload}
    ${headers1}=    Create Dictionary    Authorization=${bearertoken}    Content-Type=application/json
    Create Session    lolo    ${API_URL}    cookies=${resp.cookies}   timeout=${timeout}     max_retries=${max_retries}
    ${resp3}=    Post Request    lolo    /partnerdelivery    data=${data_payload}    headers=${headers1}
    Log    ${resp3.request.body}
    Log    ${resp3.json()}
    log    ${resp3.status_code}
    Should Be Equal As Strings    ${resp3.status_code}    200

Delete partner delivery
    [Arguments]    ${input_ma_dtgh}
    ${jsonpath_id_dtgh}    StringFormat.Format String    $.Data[?(@.Code == '{0}')].Id    ${input_ma_dtgh}
    ${get_id_dtgh}    Get data from API    ${endpoint_dtgh}    ${jsonpath_id_dtgh}
    ${endpoint_delete_partners}    StringFormat.Format String    ${endpoint_delete_partner}    ${get_id_dtgh}
    ${headers}=    Create Dictionary    Authorization=${bearertoken}    Content-Type=application/x-www-form-urlencoded
    Create Session    lolo    ${API_URL}    cookies=${resp.cookies}   timeout=${timeout}     max_retries=${max_retries}
    ${resp}=    RequestsLibrary.Delete Request    lolo    ${endpoint_delete_partners}    headers=${headers}    allow_redirects=True
    Log    ${resp.request.body}
    Log    ${resp.json()}
    log    ${resp.status_code}
    Should Be Equal As Strings    ${resp.status_code}    200

Add supplier
    [Arguments]    ${input_ma_ncc}    ${input_ten_ncc}    ${input_sdt}
    ${data_payload}    StringFormat.Format String    {{"Supplier":{{"Type":0,"temploc":"","tempw":"","Code":"{0}","Name":"{1}","Phone":"{2}","RetailerId":307027,"LocationName":"","WardName":"","SupplierGroupDetails":[]}}}}    ${input_ma_ncc}    ${input_ten_ncc}    ${input_sdt}
    log    ${data_payload}
    Create Session    lolo    ${API_URL}    cookies=${resp.cookies}   timeout=${timeout}     max_retries=${max_retries}
    ${headers1}=    Create Dictionary    Authorization=${bearertoken}    Content-Type=application/json
    Create Session    lolo    ${API_URL}    cookies=${resp.cookies}   timeout=${timeout}     max_retries=${max_retries}
    ${resp3}=    Post Request    lolo    /suppliers    data=${data_payload}    headers=${headers1}
    Log    ${resp3.request.body}
    Log    ${resp3.json()}
    log    ${resp3.status_code}
    Should Be Equal As Strings    ${resp3.status_code}    200

Delete suplier
    [Arguments]    ${input_ma_ncc}
    ${jsonpath_id_ncc}    StringFormat.Format String    $..Data[?(@.Code == '{0}')].Id    ${input_ma_ncc}
    ${get_id_ncc}    Get data from API    ${endpoint_ncc}    ${jsonpath_id_ncc}
    ${endpoint_delete_ncc}    StringFormat.Format String    ${endpoint_delete_suppliers}    ${get_id_ncc}
    Create Session    lolo    ${API_URL}    cookies=${resp.cookies}   timeout=${timeout}     max_retries=${max_retries}
    ${headers}=    Create Dictionary    Authorization=${bearertoken}    Content-Type=application/x-www-form-urlencoded
    ${resp}=    RequestsLibrary.Delete Request    lolo    ${endpoint_delete_ncc}    headers=${headers}    allow_redirects=True
    Log    ${resp.request.body}
    Log    ${resp.json()}
    log    ${resp.status_code}
    Should Be Equal As Strings    ${resp.status_code}    200

Get Customer ID
    [Arguments]    ${input_bh_ma_kh}
    ${json_path_id}    StringFormat.Format String    $..Data[?(@.Code=="{0}")].Id    ${input_bh_ma_kh}
    ${get_khachhang_id}    Get data from API    /customers?format=json&Includes=TotalInvoiced&Includes=Location&Includes=WardName&ForManageScreen=true    ${json_path_id}
    Return From Keyword    ${get_khachhang_id}

Add customers group and filter total sale
    [Arguments]    ${input_ten_group}   ${input_giatri_tongtien}    ${input_discount_vnd}    ${input_discount_%}    ${input_discoun_type}
    ${result_discountvalue}   Set Variable If    "${input_discount_vnd}" == "null"    ${input_discount_%}    ${input_discount_vnd}
    ${data_str}    StringFormat.Format String    {{"CustomerGroup":{{"Id":0,"Name":"{0}","Description":"","filters":[{{"FieldName":"TotalRevenue","Operator":0,"Value":{1},"DataType":"number"}}],"Discount":{2},"DiscountRatio":{3},"CompareName":"","CompareDiscount":null,"CompareDiscountRatio":null,"typeUpdateList":"1","isSystemAutoUpdate":true,"DiscountType":"{4}","DiscountValue":{5},"Filter":"[{{\\"FieldName\\":\\"TotalRevenue\\",\\"Operator\\":0,\\"Value\\":{1},\\"DataType\\":\\"number\\",\\"$$hashKey\\":\\"object:5622\\"}}]","TypeUpdate":5}}}}    ${input_ten_group}   ${input_giatri_tongtien}    ${input_discount_vnd}    ${input_discount_%}    ${input_discoun_type}    ${result_discountvalue}
    log    ${data_str}
    ${headers1}=    Create Dictionary    Authorization=${bearertoken}    Content-Type=application/json;charset=utf-8
    Create Session    lolo    ${API_URL}    cookies=${resp.cookies}   timeout=${timeout}     max_retries=${max_retries}
    ${resp2}=    Post Request    lolo    /customers/group    data=${data_str}    headers=${headers1}
    Log    ${resp2.request.body}
    Log    ${resp2.json()}
    Should Be Equal As Strings    ${resp2.status_code}    200

Add customers group
    [Arguments]    ${input_ten_group}
    ${data_str}    StringFormat.Format String    {{"CustomerGroup":{{"Id":0,"Name":"{0}","Description":"","filters":[],"Discount":null,"DiscountRatio":null,"CompareName":"","CompareDiscount":null,"CompareDiscountRatio":null,"typeUpdateList":1,"isSystemAutoUpdate":0,"DiscountType":"VND","Filter":"[]","TypeUpdate":1}}}}    ${input_ten_group}
    log    ${data_str}
    ${headers1}=    Create Dictionary    Authorization=${bearertoken}    Content-Type=application/json;charset=utf-8
    Create Session    lolo    ${API_URL}    cookies=${resp.cookies}   timeout=${timeout}     max_retries=${max_retries}
    ${resp2}=    Post Request    lolo    /customers/group    data=${data_str}    headers=${headers1}
    Log    ${resp2.request.body}
    Log    ${resp2.json()}
    Should Be Equal As Strings    ${resp2.status_code}    200
