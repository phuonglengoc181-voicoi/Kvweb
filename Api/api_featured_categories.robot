*** Settings ***
Library           Collections
Library           JSONLibrary
Library           RequestsLibrary
Library           String
Library           StringFormat
Library           BuiltIn

*** Keywords ***
API get danh sách tất cả các danh mục nổi bật
    ${headers}     Create Dictionary        Authorization=${bearer_token}    Accept=application/json
    Create Session    API     ${api_gateway_url}     headers=${headers}    verify=True
    ${response}=     Get Request    API    /v2/merchants/featured-categories?page=1&limit=1000
    log    ${response.text}
    Should Be Equal As Strings    ${response.status_code}    200
    [Return]      ${response}

API get products list
    [Arguments]    ${perPage}=100
    ${headers}     Create Dictionary        Authorization=${bearer_token}    Content-Type=application/json
    ${body}    set variable    {"filters":{},"perPage":${perPage},"page":1}
    Create Session    API     ${api_gateway_url}     headers=${headers}    verify=True
    ${response}=     Post Request    API    /v2/merchants/retail/products    data=${body}
    log    ${response.text}
    Should Be Equal As Strings    ${response.status_code}    201
    [Return]      ${response}

API tạo mới một danh mục nổi bật
    [Arguments]    ${ten_hang_hoa_them_vao_danh_muc}        ${ten_danh_muc}=random
    ${random}     generate random string     10     [LETTERS][NUMBERS]
    ${ten_danh_muc}     set variable if        '${ten_danh_muc}'=='random'    ${random}       ${ten_danh_muc}
    ${response}    API get products list
    ${product_id}    get value from json    ${response.json()}    $..data.products[?(@.name=="${ten_hang_hoa_them_vao_danh_muc}")].listProductSKU..id
    ${product_id}    set variable    ${product_id}[0]
    ${ref_master_id}    get value from json    ${response.json()}    $..data.products[?(@.name=="${ten_hang_hoa_them_vao_danh_muc}")].listProductSKU..ref_master_id
    ${ref_master_id}    set variable    ${ref_master_id}[0]
    ${headers}     Create Dictionary        Authorization=${bearer_token}    Accept=application/json, text/plain, */*       Content-Type=application/json
    ${body}    catenate    {"name": "${ten_danh_muc}", "product_list": [{"ref_master_id": "${ref_master_id}", "children_ids": ["${product_id}"]}]}
    Create Session    API     ${api_gateway_url}     headers=${headers}    verify=True
    ${response}=     Post Request    API    /v2/merchants/featured-categories       data=${body}
    log    ${response.text}
    Should Be Equal As Strings    ${response.status_code}    201
    set test variable    ${ten_danh_muc}    ${ten_danh_muc}
    [Return]      ${response}

API get chi tiết danh mục nổi bật
    [Arguments]    ${ten_danh_muc}
    ${response}     API get danh sách tất cả các danh mục nổi bật
    ${id_danh_muc}    get value from json    ${response.json()}     $..data[?(@.name=="${ten_danh_muc}")]._id
    ${id_danh_muc}    set variable    ${id_danh_muc}[0]
    ${headers}     Create Dictionary        Authorization=${bearer_token}    Accept=application/json
    Create Session    API     ${api_gateway_url}     headers=${headers}    verify=True
    ${response}=     Get Request    API    /v2/merchants/featured-categories/${id_danh_muc}
    log    ${response.text}
    Should Be Equal As Strings    ${response.status_code}    200
    [Return]      ${response}

API cập nhật thêm sản phẩm vào danh mục nổi bật
    [Documentation]    thêm hàng hóa vào danh mục nổi bật
    [Arguments]    ${ten_danh_muc}      ${ten_hang_hoa_them_vao_danh_muc}
    ${response}     API get danh sách tất cả các danh mục nổi bật
    ${id_danh_muc}    get value from json    ${response.json()}     $..data[?(@.name=="${ten_danh_muc}")]._id
    ${id_danh_muc}    set variable    ${id_danh_muc}[0]
    ${response}    API get products list
    ${product_id}    get value from json    ${response.json()}    $..data.products[?(@.name=="${ten_hang_hoa_them_vao_danh_muc}")].listProductSKU..id
    ${product_id}    set variable    ${product_id}[0]
    ${ref_master_id}    get value from json    ${response.json()}    $..data.products[?(@.name=="${ten_hang_hoa_them_vao_danh_muc}")].listProductSKU..ref_master_id
    ${ref_master_id}    set variable    ${ref_master_id}[0]
    ${headers}     Create Dictionary        Authorization=${bearer_token}    Accept=*/*            Content-Type=application/json
    ${body}    catenate    {"name": "${ten_danh_muc}", "product_list": [{"ref_master_id": "${ref_master_id}", "children_ids": ["${product_id}"]}]}
    Create Session    API     ${api_gateway_url}     headers=${headers}    verify=True
    ${response}=     Put Request    API    /v2/merchants/featured-categories/${id_danh_muc}     data=${body}
    log    ${response.text}
    Should Be Equal As Strings    ${response.status_code}    200
    [Return]      ${response}

API xóa danh mục nổi bật
    [Arguments]    ${ten_danh_muc}
    ${response}     API get danh sách tất cả các danh mục nổi bật
    ${id_danh_muc}    get value from json    ${response.json()}     $..data[?(@.name=="${ten_danh_muc}")]._id
    ${id_danh_muc}    set variable    ${id_danh_muc}[0]
    ${headers}     Create Dictionary        Authorization=${bearer_token}    Accept=*/*            Content-Type=application/json; charset=utf-8
    Create Session    API     ${api_gateway_url}     headers=${headers}    verify=True
    ${response}=     Delete Request    API    /v2/merchants/featured-categories/${id_danh_muc}
    log    ${response.text}
    Should Be Equal As Strings    ${response.status_code}    200
    [Return]      ${response}

API bật tắt danh mục nổi bật
    [Documentation]    true = bật, false = tắt
    [Arguments]    ${ten_danh_muc}      ${status}=true
    ${response}     API get danh sách tất cả các danh mục nổi bật
    ${id_danh_muc}    get value from json    ${response.json()}     $..data[?(@.name=="${ten_danh_muc}")]._id
    ${id_danh_muc}    set variable    ${id_danh_muc}[0]
    ${headers}     Create Dictionary        Authorization=${bearer_token}    Accept=*/*            Content-Type=application/json
    ${body}    catenate    { "enable": ${status} }
    Create Session    API     ${api_gateway_url}     headers=${headers}    verify=True
    ${response}=     Put Request    API    /v2/merchants/featured-categories/${id_danh_muc}/show-or-hide     data=${body}
    log    ${response.text}
    Should Be Equal As Strings    ${response.status_code}    200
    [Return]      ${response}

API thay đổi thứ tự hiển thị của các danh mục nổi bật
    [Documentation]    API này đưa danh mục lên đầu các danh mục nổi bật
    [Arguments]    ${ten_danh_muc}
    ${response}     API get danh sách tất cả các danh mục nổi bật
    ${id_danh_muc}    get value from json    ${response.json()}     $..data[?(@.name=="${ten_danh_muc}")]._id
    ${id_danh_muc}    set variable    ${id_danh_muc}[0]
    ${list_id}    get value from json    ${response.json()}     $..data.._id
    remove values from list      ${list_id}    ${id_danh_muc}
    log    ${list_id}
    ${length}    get length    ${list_id}
    ${list_categories_id}    create list    ${id_danh_muc}
    FOR    ${i}    IN RANGE    ${length}
        append to list     ${list_categories_id}     ${list_id}[${i}]
    END
    ${list_categories_id}    convert to string    ${list_categories_id}
    ${list_categories_id}    replace string    ${list_categories_id}    '    "
    log    ${list_categories_id}
    ${headers}     Create Dictionary        Authorization=${bearer_token}    Accept=*/*            Content-Type=application/json
    ${body}    catenate    {"featured_product_category":${list_categories_id},"page":"homepage"}
    log    ${body}
    Create Session    API     ${api_gateway_url}     headers=${headers}    verify=True
    ${response}=     Put Request    API    /v2/merchants/featured-categories/re-order     data=${body}
    log    ${response.text}
    Should Be Equal As Strings    ${response.status_code}    200
    [Return]      ${response}