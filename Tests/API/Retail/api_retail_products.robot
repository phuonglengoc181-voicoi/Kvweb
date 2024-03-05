*** Settings ***
Resource    ../../../Api/api_retail_products.robot
Resource    ../../../Api/import_api.robot
Suite Setup        run keyword    Get BearerToken as suite variable    admin

*** Variables ***
${ten_hh_kv}            Coca chai 390ml

*** Test Cases ***
Lấy thông tin danh sách hàng hóa
    [Tags]      api_retail_products_01      api_retail_products   api    retail    dev    staging    live
    API lấy thông tin danh sách hàng hóa

Ẩn hiện hàng hóa trong danh sách hàng hóa
    [Tags]      api_retail_products_02      api_retail_products   api    retail    dev    staging    live
    API ẩn/hiện hàng hóa trong danh sách hàng hóa admin merchant      ${ten_hh_kv}     false
    [Teardown]    API ẩn/hiện hàng hóa trong danh sách hàng hóa admin merchant      ${ten_hh_kv}     true

Hiển thị giá liên hệ hoặc giá bán
    [Tags]      api_retail_products_03      api_retail_products   api    retail    dev    staging    live
    API hiển thị giá liên hệ     ${ten_hh_kv}
    [Teardown]    API hiển thị giá bán    ${ten_hh_kv}
