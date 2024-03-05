*** Settings ***
Library           Collections
Library           JSONLibrary
Library           RequestsLibrary
Library           String
Library           StringFormat
Library           BuiltIn

*** Keywords ***
API lấy thông tin danh sách hàng hóa
    ${headers}     Create Dictionary        Authorization=${bearer_token}    Accept=application/json    Content-Type=application/json
    ${body}    set variable    {"filters":{},"perPage":100,"page":1}
    Create Session    API     ${api_gateway_kvw}     headers=${headers}    verify=True
    ${response}=     Post Request    API    /v2/merchants/retail/products       data=${body}
    log    ${response.text}
    Should Be Equal As Strings    ${response.status_code}    201
    [Return]      ${response}

API ẩn/hiện hàng hóa trong danh sách hàng hóa admin merchant
    [Documentation]         ${status}=true : hiển thị hàng hóa       /      ${status}=false : ẩn hàng hóa
    [Arguments]     ${ten_hang_hoa}     ${status}
    ${response}    API lấy thông tin danh sách hàng hóa
    ${sku_id}    get value from json    ${response.json()}     $..listProductSKU[?(@.long_name=='${ten_hang_hoa}')]._id
    ${sku_id}    set variable    ${sku_id}[0]
    ${headers}     Create Dictionary        Authorization=${bearer_token}    Accept=application/json    Content-Type=application/json
    ${body}    set variable    {"arrayId":["${sku_id}"],"isDisplayed":${status}}
    Create Session    API     ${api_gateway_kvw}     headers=${headers}    verify=True
    ${response}=     Put Request    API    v2/merchants/retail/products/update-is-displayed       data=${body}
    log    ${response.text}
    Should Be Equal As Strings    ${response.status_code}    200
    [Return]      ${response}

API hiển thị giá bán
    [Arguments]    ${ten_hang_hoa}
    ${response}    API lấy thông tin danh sách hàng hóa
    ${sku_id}    get value from json    ${response.json()}     $..listProductSKU[?(@.long_name=='${ten_hang_hoa}')]._id
    ${sku_id}    set variable    ${sku_id}[0]
    ${headers}     Create Dictionary        Authorization=${bearer_token}    Accept=application/json    Content-Type=application/json
    ${body}    set variable    {"arrayId":["${sku_id}"],"isPriceContact":false}
    Create Session    API     ${api_gateway_kvw}     headers=${headers}    verify=True
    ${response}=     Put Request    API    v2/merchants/retail/products/is-price-contact       data=${body}
    log    ${response.text}
    Should Be Equal As Strings    ${response.status_code}    200
    [Return]      ${response}

API hiển thị giá liên hệ
    [Arguments]    ${ten_hang_hoa}
    ${response}    API lấy thông tin danh sách hàng hóa
    ${sku_id}    get value from json    ${response.json()}     $..listProductSKU[?(@.long_name=='${ten_hang_hoa}')]._id
    ${sku_id}    set variable    ${sku_id}[0]
    ${headers}     Create Dictionary        Authorization=${bearer_token}    Accept=application/json    Content-Type=application/json
    ${body}    set variable    {"arrayId":["${sku_id}"],"isPriceContact":true}
    Create Session    API     ${api_gateway_kvw}     headers=${headers}    verify=True
    ${response}=     Put Request    API    v2/merchants/retail/products/is-price-contact       data=${body}
    log    ${response.text}
    Should Be Equal As Strings    ${response.status_code}    200
    [Return]      ${response}



