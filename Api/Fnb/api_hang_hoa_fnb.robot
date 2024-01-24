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

Lấy category hàng hóa theo tên hàng hóa
    [Arguments]    ${ten_hang_hoa}
    ${resp}    API get thông tin hàng hóa theo tên hàng hóa     ${ten_hang_hoa}
    ${category_id}    get value from json      ${resp.json()}    $..CategoryId
    ${category_id}    set variable            ${category_id}[0]
    [Return]    ${category_id}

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
    [Arguments]    ${ten_hang_hoa}          ${price}=random
    ${ramdom}      generate random string      2    12345
    ${price}    set variable if     '${price}'!='random'     ${price}    ${ramdom}
    set test variable           ${price}     ${price}000
    ${id_hang_hoa}    Lấy id hàng hóa theo tên hàng hóa    ${ten_hang_hoa}
    ${category_id}    Lấy category hàng hóa theo tên hàng hóa     ${ten_hang_hoa}
    ${ma_hang_hoa}    Lấy mã hàng hóa theo tên hàng hóa     ${ten_hang_hoa}
    ${mo_ta}    Get mô tả sản phẩm     ${ten_hang_hoa}
    ${headers}    Create Dictionary    accept=application/json, text/plain, /    branchid=${BRANCH_ID}    retailer=${RETAILER_NAME}    authorization=${bearertoken}
    ${uri}     set variable    /products/photo
    ${format_data}    catenate    "Id":${id_hang_hoa},"ProductGroup":3,"ProductType":2,"IsProcessedGoods":false,"CategoryId":${category_id},"CategoryName":"","isActive":true,"HasVariants":false,"AllowsSale":true,"isDeleted":false,"Name":"${ten_hang_hoa}","FullName":"${ten_hang_hoa}","Code":"${ma_hang_hoa}","Description":"${mo_ta}","BasePrice":${price},"Cost":15000,"LatestPurchasePrice":0,"OnHand":1009,"OnHandCompareMin":0,"OnHandCompareMax":0,"CompareOnHand":1009,"CompareCost":15000,"CompareBasePrice":${price},"CompareCode":"${ma_hang_hoa}","CompareName":"${ten_hang_hoa}","CompareUnit":"","CompareProductShelves":[],"CompareProductGroup":3,"Reserved":0,"MinQuantity":0,"MaxQuantity":1000,"CustomId":0,"CustomValue":0,"Unit":"","ConversionValue":1,"ProductAttributes":[],"ProductShelves":[],"ProductUnits":[],"NotAllowSaleBranch":[],"ListBranchHasPrivilege":[${BRANCH_ID}],"IsLotSerialControl":false,"IsRewardPoint":false,"HaveProcessedGoodsChild":false,"AllowSaleForBranch":true,"InventoryTrackingIgnore":false,"TaxIds":[0],"MasterCode":"","TaxId":null,"ProductFormulas":[],"ProductImages":[],"ListPriceBookDetail":[]
    ${data}    Evaluate    (None, '{${format_data}}')
    ${data1}    Evaluate    (None, '[]')
    ${payload}    Create Dictionary    Product=${data}    ListUnitPriceBookDetail=${data1}
    log    ${payload}
    create session        ss1    ${API_URL}    headers=${headers}
    ${response}    post request    ss1    ${uri}        files=${payload}
    log    ${response.text}
    log    ${response.json()}
    Log    ${response.cookies}
    Should Be Equal As Strings    ${response.status_code}    200
