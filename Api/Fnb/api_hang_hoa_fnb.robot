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
    [Arguments]    ${ten_hang_hoa}
    ${body}    create dictionary    "Product"={\\"Id\\":4673157,\\"ProductGroup\\":3,\\"ProductType\\":2,\\"IsProcessedGoods\\":false,\\"CategoryId\\":574997,\\"CategoryName\\":\\"\\",\\"isActive\\":true,\\"HasVariants\\":false,\\"AllowsSale\\":true,\\"isDeleted\\":false,\\"Name\\":\\"MILANO\\",\\"FullName\\":\\"MILANO\\",\\"Code\\":\\"SP000001\\",\\"Description\\":\\"đây là mô tả cho sản phẩm MILANO\\",\\"BasePrice\\":33000,\\"Cost\\":15000,\\"LatestPurchasePrice\\":0,\\"OnHand\\":1009,\\"OnHandCompareMin\\":0,\\"OnHandCompareMax\\":0,\\"CompareOnHand\\":1009,\\"CompareCost\\":15000,\\"CompareBasePrice\\":10000,\\"CompareCode\\":\\"SP000001\\",\\"CompareName\\":\\"MILANO\\",\\"CompareUnit\\":\\"\\",\\"CompareProductShelves\\":[],\\"CompareProductGroup\\":3,\\"Reserved\\":0,\\"MinQuantity\\":0,\\"MaxQuantity\\":1000,\\"CustomId\\":0,\\"CustomValue\\":0,\\"Unit\\":\\"\\",\\"ConversionValue\\":1,\\"ProductAttributes\\":[],\\"ProductShelves\\":[],\\"ProductUnits\\":[],\\"NotAllowSaleBranch\\":[],\\"ListBranchHasPrivilege\\":[253965],\\"IsLotSerialControl\\":false,\\"IsRewardPoint\\":false,\\"HaveProcessedGoodsChild\\":false,\\"AllowSaleForBranch\\":true,\\"InventoryTrackingIgnore\\":false,\\"TaxIds\\":[0],\\"MasterCode\\":\\"\\",\\"TaxId\\":null,\\"ProductFormulas\\":[],\\"ProductImages\\":[],\\"ListPriceBookDetail\\":[]}        "ListUnitPriceBookDetail"=[]
    log    ${body}
    ${headers}    Create Dictionary    Retailer=${RETAILER_NAME}    Authorization=${bearertoken}    Content-Type=multipart/form-data
    Create Session    session1    ${API_URL}     headers=${headers}     verify=True   timeout=${timeout}     max_retries=${max_retries}
    ${response}    post request     session1    /products/photo    data=${body}
    log    ${response.json()}
    Should Be Equal As Strings    ${response.status_code}    200
