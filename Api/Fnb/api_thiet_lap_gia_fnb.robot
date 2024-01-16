*** Settings ***
Library           Collections
Library           JSONLibrary
Library           RequestsLibrary
Library           String
Library           StringFormat
Library           BuiltIn
Library           DateTime
Resource          ../../Resources/Environment_Data/Env_Product/${env}.robot
Resource          api_hang_hoa_fnb.robot

*** Variables ***

*** Keywords ***
API tạo bảng giá
    [Arguments]    ${ten_bang_gia}=random
    ${random}     generate random string     10     [LETTERS][NUMBERS]
    ${ten_bang_gia}     set variable if        '${ten_bang_gia}'=='random'    ${random}       ${ten_bang_gia}
    ${headers1}=    Create Dictionary    Content-Type=application/json      Authorization=${bearertoken}     Retailer=${RETAILER_NAME}    Branchid=${BRANCH_ID}
    ${date}    Get Current Date
    ${EndDate}=    Add Time To Date    ${date}    30 days
    ${body}    set variable    {"PriceBook":{"Id":0,"Name":"${ten_bang_gia}","IsGlobal":true,"IsActive":true,"ForAllUser":true,"ForAllCusGroup":true,"ForAllTableAndRoom":true,"ForAllSaleChannel":true,"StartDate":"${date}Z","Type":"SC","EndDate":"${EndDate}Z","CustomTime":"{\\"Months\\":[],\\"Days\\":[],\\"DayOfWeeks\\":[],\\"WeekOfMonth\\":0,\\"TimeRanges\\":[]}","selectedUser":[],"selectedBranch":[],"selectedCustomerGroup":[],"selectedTableAndRoom":[],"selectedSaleChannel":[],"PriceBookCustomerGroups":[],"PriceBookUsers":[],"PriceBookBranches":[],"PriceBookTableAndRooms":[],"PriceBookDiningOptions":[],"PriceBookGroups":[]}}
    Create Session    ali    ${API_URL}    headers=${headers1}       timeout=${timeout}     max_retries=${max_retries}
    ${resp}=    Post Request    ali   /pricebook        headers=${headers1}    data=${body}
    log    ${body}
    Log    ${resp.text}
    Log    ${resp.json()}
    Should Be Equal As Strings    ${resp.status_code}    200
    [Return]    ${resp}

API xóa bảng giá
    [Arguments]    ${ten_bang_gia}
    ${id_bang_gia}    Get id bảng giá theo tên bảng giá trên weborder    ${ten_bang_gia}
    ${headers1}=    Create Dictionary   Accept=application/json      Authorization=${bearertoken}     Retailer=${RETAILER_NAME}    Branchid=${BRANCH_ID}
    Create Session    ali    ${API_URL}    headers=${headers1}       timeout=${timeout}     max_retries=${max_retries}
    ${resp}=    Delete Request    ali   /pricebook/${id_bang_gia}?CompareName=${ten_bang_gia}
    Log    ${resp.text}
    Log    ${resp.json()}
    Should Be Equal As Strings    ${resp.status_code}    200
    [Return]    ${resp}

API get danh sách bảng giá trên weborder
    ${headers1}=    Create Dictionary    Content-Type=application/json      Authorization=Bearer ${access_token}
    Create Session    ali    ${api_gateway_kvw}    headers=${headers1}       timeout=${timeout}     max_retries=${max_retries}
    ${resp}=    Get Request    ali    /v2/merchants/fnb/price-formula/list?type=web_order    headers=${headers1}
    Log    ${resp.text}
    Log    ${resp.json()}
    Should Be Equal As Strings    ${resp.status_code}    200
    [Return]    ${resp}

API get danh sách bảng giá trên emenu
    ${headers1}=    Create Dictionary    Content-Type=application/json      Authorization=Bearer ${access_token}
    Create Session    ali    ${api_gateway_kvw}    headers=${headers1}       timeout=${timeout}     max_retries=${max_retries}
    ${resp}=    Get Request    ali    /v2/merchants/fnb/price-formula/list?type=emenu    headers=${headers1}
    Log    ${resp.text}
    Log    ${resp.json()}
    Should Be Equal As Strings    ${resp.status_code}    200
    [Return]    ${resp}

Get id bảng giá theo tên bảng giá trên weborder
    [Arguments]    ${ten_bang_gia}
    ${resp}    API get danh sách bảng giá trên weborder
    ${id_bang_gia}    get value from json      ${resp.json()}    $..price_formulas[?(@.name=='${ten_bang_gia}')].id
    ${id_bang_gia}    set variable    ${id_bang_gia}[0]
    [Return]    ${id_bang_gia}

Get id bảng giá theo tên bảng giá trên emenu
    [Arguments]    ${ten_bang_gia}
    ${resp}    API get danh sách bảng giá trên emenu
    ${id_bang_gia}    get value from json      ${resp.json()}    $..price_formulas[?(@.name=='${ten_bang_gia}')].id
    ${id_bang_gia}    set variable    ${id_bang_gia}[0]
    [Return]    ${id_bang_gia}

Thiết lập bảng giá bán tại cửa hàng (emenu}
    [Arguments]     ${ten_bang_gia}
    ${id_bang_gia}    Get id bảng giá theo tên bảng giá trên emenu    ${ten_bang_gia}
    ${headers1}=    Create Dictionary    Content-Type=application/json      Authorization=${bearertoken}     Retailer=${RETAILER_NAME}    Branchid=${BRANCH_ID}
    ${body}    set variable    {"emenu_price_formula_id":${id_bang_gia},"emenu_price_formula_name":"${ten_bang_gia}"}
    Create Session    ali    ${api_gateway_kvw}    headers=${headers1}       timeout=${timeout}     max_retries=${max_retries}
    ${resp}=    Post Request    ali   /v2/merchants/fnb/price-formula/update       headers=${headers1}    data=${body}
    log    ${body}
    Log    ${resp.text}
    Log    ${resp.json()}
    Should Be Equal As Strings    ${resp.status_code}    201
    [Return]    ${resp}

Thiết lập bảng giá bán trực tuyến (weborder)
    [Arguments]     ${ten_bang_gia}
    ${id_bang_gia}    Get id bảng giá theo tên bảng giá trên weborder    ${ten_bang_gia}
    ${headers1}=    Create Dictionary    Content-Type=application/json      Authorization=${bearertoken}     Retailer=${RETAILER_NAME}    Branchid=${BRANCH_ID}
    ${body}    set variable    {"web_order_price_formula_id":${id_bang_gia},"web_order_price_formula_name":"${ten_bang_gia}"}
    Create Session    ali    ${api_gateway_kvw}    headers=${headers1}       timeout=${timeout}     max_retries=${max_retries}
    ${resp}=    Post Request    ali   /v2/merchants/fnb/price-formula/update       headers=${headers1}    data=${body}
    log    ${body}
    Log    ${resp.text}
    Log    ${resp.json()}
    Should Be Equal As Strings    ${resp.status_code}    201
    [Return]    ${resp}

Add sản phẩm vào bảng giá
    [Arguments]    ${ten_hang_hoa}      ${ten_bang_gia}
    ${gia_hang_hoa}    Lấy giá hàng hóa theo tên hàng hóa    ${ten_hang_hoa}
    ${gia_hang_hoa}    remove string    ${gia_hang_hoa}    .0
    ${id_hang_hoa}    Lấy id hàng hóa theo tên hàng hóa    ${ten_hang_hoa}
    ${id_bang_gia}    Get id bảng giá theo tên bảng giá trên weborder    ${ten_bang_gia}
    ${headers1}=    Create Dictionary    Content-Type=application/json      Authorization=${bearertoken}     Retailer=${RETAILER_NAME}    Branchid=${BRANCH_ID}
    ${body}    set variable    {"ProductId":${id_hang_hoa},"PriceBookId":${id_bang_gia},"PriceBookName":"${ten_bang_gia}","Price":${gia_hang_hoa}}
    Create Session    ali    ${API_URL}    headers=${headers1}       timeout=${timeout}     max_retries=${max_retries}
    ${resp}=    Post Request    ali   /pricebook/additems       headers=${headers1}    data=${body}
    log    ${body}
    Log    ${resp.text}
    Log    ${resp.json()}
    Should Be Equal As Strings    ${resp.status_code}    200
    [Return]    ${resp}

Update giá sản phẩm trong bảng giá
    [Arguments]    ${ten_hang_hoa}      ${ten_bang_gia}     ${gia_khuyen_mai}
    ${gia_hang_hoa}    Lấy giá hàng hóa theo tên hàng hóa    ${ten_hang_hoa}
    ${gia_hang_hoa}    remove string    ${gia_hang_hoa}    .0
    ${id_hang_hoa}    Lấy id hàng hóa theo tên hàng hóa    ${ten_hang_hoa}
    ${ma_hang_hoa}    Lấy mã hàng hóa theo tên hàng hóa    ${ten_hang_hoa}
    ${id_bang_gia}    Get id bảng giá theo tên bảng giá trên weborder    ${ten_bang_gia}
    ${headers1}=    Create Dictionary    Content-Type=application/json      Authorization=${bearertoken}     Retailer=${RETAILER_NAME}    Branchid=${BRANCH_ID}
    ${body}    set variable    {"ProductId":${id_hang_hoa},"PriceBookId":${id_bang_gia},"CompareName":"${ten_bang_gia}","Price":${gia_khuyen_mai},"ComparePrice":${gia_hang_hoa},"CompareCode":"${ma_hang_hoa}"}
    Create Session    ali    ${API_URL}    headers=${headers1}       timeout=${timeout}     max_retries=${max_retries}
    ${resp}=    Post Request    ali   /pricebook/updateitems       headers=${headers1}    data=${body}
    log    ${body}
    Log    ${resp.text}
    Log    ${resp.json()}
    Should Be Equal As Strings    ${resp.status_code}    200
    [Return]    ${resp}