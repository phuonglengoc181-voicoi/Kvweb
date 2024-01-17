*** Settings ***
Library           Collections
Library           JSONLibrary
Library           RequestsLibrary
Library           String
Library           StringFormat
Library           BuiltIn
Resource          ../../Resources/Environment_Data/Env_Product/${env}.robot

*** Variables ***

*** Keywords ***
API get thông tin danh sách hàng hóa cửa hàng
    ${headers1}=    Create Dictionary    Content-Type=application/json      Authorization=${bearertoken}     Retailer=${RETAILER_NAME}
    Create Session    ali    ${API_URL}    headers=${headers1}       timeout=${timeout}     max_retries=${max_retries}
    ${resp}=    Get Request    ali    /branchs/${BRANCH_ID}/masterproducts?format=json&Includes=ProductAttributes&ForSummaryRow=true&CategoryId=0&AttributeFilter=%5B%5D&ProductTypes=&IsImei=2&IsFormulas=2&IsActive=true&ShelvesIds=&BranchIds=%5B${BRANCH_ID}%5D        headers=${headers1}
    Log    ${resp.text}
    Log    ${resp.json()}
    Should Be Equal As Strings    ${resp.status_code}    200
    [Return]    ${resp}

API get thông tin hàng hóa theo tên hàng hóa
    [Arguments]    ${ten_hang_hoa}
    ${resp}    API get thông tin danh sách hàng hóa cửa hàng
    ${id_hang_hoa}      get value from json    ${resp.json()}       $..Data[?(@.Name=="${ten_hang_hoa}")].Id
    ${id_hang_hoa}      set variable    ${id_hang_hoa}[0]
    ${headers1}=    Create Dictionary    Content-Type=application/json      Authorization=${bearertoken}     Retailer=${RETAILER_NAME}
    Create Session    ali    ${API_URL}    headers=${headers1}       timeout=${timeout}     max_retries=${max_retries}
    ${resp}=    Get Request    ali    /products/${id_hang_hoa}/initialdata?Includes=ProductAttributes&ProductType=2        headers=${headers1}
    Log    ${resp.text}
    Log    ${resp.json()}
    Should Be Equal As Strings    ${resp.status_code}    200
    [Return]    ${resp}

Lấy giá hàng hóa theo tên hàng hóa
    [Arguments]    ${ten_hang_hoa}
    ${resp}    API get thông tin hàng hóa theo tên hàng hóa     ${ten_hang_hoa}
    ${gia_hang_hoa}    get value from json      ${resp.json()}    $..CompareBasePrice
    ${gia_hang_hoa}    set variable            ${gia_hang_hoa}[0]
    ${gia_hang_hoa}    convert to string    ${gia_hang_hoa}
    ${gia_hang_hoa}    remove string    ${gia_hang_hoa}    .0
    [Return]    ${gia_hang_hoa}

Lấy id hàng hóa theo tên hàng hóa
    [Arguments]    ${ten_hang_hoa}
    ${resp}    API get thông tin hàng hóa theo tên hàng hóa     ${ten_hang_hoa}
    ${id_hang_hoa}    get value from json      ${resp.json()}    $..Id
    ${id_hang_hoa}    set variable            ${id_hang_hoa}[0]
    [Return]    ${id_hang_hoa}

Lấy mã hàng hóa theo tên hàng hóa
    [Arguments]    ${ten_hang_hoa}
    ${resp}    API get thông tin hàng hóa theo tên hàng hóa     ${ten_hang_hoa}
    ${ma_hang_hoa}    get value from json      ${resp.json()}    $..Code
    ${ma_hang_hoa}    set variable            ${ma_hang_hoa}[0]
    [Return]    ${ma_hang_hoa}

Get mô tả sản phẩm
    [Arguments]    ${ten_hang_hoa}
    ${resp}    API get thông tin hàng hóa theo tên hàng hóa     ${ten_hang_hoa}
    ${mo_ta}        get value from json      ${resp.json()}    $..Description
    ${mo_ta}    set variable    ${mo_ta}[0]
    [Return]    ${mo_ta}

Thay đổi giá sản phẩm
#    [Arguments]    ${ten_hang_hoa}
    ${headers}    Create Dictionary    accept=application/json, text/plain, /    branchid=253965
    ...     retailer=quankvweb    authorization=Bearer eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiIsImtpZCI6IndYYSJ9.eyJpc3MiOiJrdnNzand0Iiwic3ViIjozNTc1MTIsImlhdCI6MTcwMzQ4NzM3NCwiZXhwIjoxNzA1OTA2NTc0LCJwcmVmZXJyZWRfdXNlcm5hbWUiOiIwOTAyMTk3NzEwIiwicm9sZXMiOlsiVXNlciJdLCJrdnNvdXJjZSI6ImZuYiIsImt2c2VzIjoiOWMwYmM4N2NkZDgxNDZkMTlhYTI4NWEzMTQ3MmZkNzkiLCJrdnVpZCI6MzU3NTEyLCJrdnVndm5hbWUiOiJxdWFua3Z3ZWIiLCJrdmxhbmciOiJ2aS1WTiIsImt2dXR5cGUiOjAsImt2dWxpbWl0IjoiRmFsc2UiLCJrdnVhZG1pbiI6IlRydWUiLCJrdnVhY3QiOiJUcnVlIiwia3Z1bGltaXR0cmFucyI6IkZhbHNlIiwia3Z1c2hvd3N1bSI6IlRydWUiLCJrdmJpZCI6MjUzOTY1LCJrdnJpbmRpZCI6MTUsImt2cmNvZGUiOiJxdWFua3Z3ZWIiLCJrdnJpZCI6NTAwNDEwMzQwLCJrdnVyaWQiOjUwMDQxMDM0MCwia3ZyZ2lkIjo3LCJwZXJtcyI6IiJ9.rK_4YSQ87sMdV26gw9oYG10u6l3Vo825s6YVhJhW1mGIoMI0mycv_7rwdzHaHqcMUYbHMXMaI5aSeJwvriAjnO1g9wRCr4c4oYiQiXBTurDHNCXbgugnmH0bKNsQfDFLJChPrfCQPOH3GNWKsLLGBVWvjROaCc1mknrbrcBPPgGvYh1cQmz-uyP7z26YcYZim3sqxWUK4HWZeN3X1Wde0J8xRjiLS7I2zBzzXZMyqqrwoLQf5j4Qd8IaDqRkuGRINLmWQwJEbBN5VCrAKWYIWW_hyKmDJWS_5UeLKny5hoH5MsptsIDkXSDQN9bxxkiF3Mg-L-pOkpmhTZBowyI48g
    ${uri}     set variable    /products/photo
    ${format_data}    catenate    "Id":4673157,"ProductGroup":3,"ProductType":2,"IsProcessedGoods":false,"CategoryId":574997,"CategoryName":"","isActive":true,"HasVariants":false,"AllowsSale":true,"isDeleted":false,"Name":"MILANO","FullName":"MILANO","Code":"SP000001","Description":"đây là mô tả cho sản phẩm MILANO","BasePrice":26000,"Cost":15000,"LatestPurchasePrice":0,"OnHand":1009,"OnHandCompareMin":0,"OnHandCompareMax":0,"CompareOnHand":1009,"CompareCost":15000,"CompareBasePrice":33000,"CompareCode":"SP000001","CompareName":"MILANO","CompareUnit":"","CompareProductShelves":[],"CompareProductGroup":3,"Reserved":0,"MinQuantity":0,"MaxQuantity":1000,"CustomId":0,"CustomValue":0,"Unit":"","ConversionValue":1,"ProductAttributes":[],"ProductShelves":[],"ProductUnits":[],"NotAllowSaleBranch":[],"ListBranchHasPrivilege":[253965],"IsLotSerialControl":false,"IsRewardPoint":false,"HaveProcessedGoodsChild":false,"AllowSaleForBranch":true,"InventoryTrackingIgnore":false,"TaxIds":[0],"MasterCode":"","TaxId":null,"ProductFormulas":[],"ProductImages":[],"ListPriceBookDetail":[]
    ${data}    Evaluate    (None, '{${format_data}}')
    ${data1}    Evaluate    (None, '[]')
    ${payload}    Create Dictionary    Product=${data}    ListUnitPriceBookDetail=${data1}
    log    ${payload}
    create session        ss1    https://fnb.kiotviet.vn/api    headers=${headers}
    ${response}    post request    ss1    ${uri}        files=${payload}
    log    ${response.text}
    log    ${response.json()}
    Log    ${response.cookies}
    Should Be Equal As Strings    ${response.status_code}    200
