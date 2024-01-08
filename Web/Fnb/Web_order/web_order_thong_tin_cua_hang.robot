*** Settings ***
Resource    ../../../Common/Lib/import.robot
Resource    ../../../Api/import_api.robot
Resource    ../../../Api/Fnb/api_thong_tin_cua_hang_fnb.robot
*** Variables ***
${element_ten_cua_hang}             ((//*[text()='Đơn hàng'])[last()]/parent::div/parent::div/following-sibling::div//p)[1]
${element_ten_chi_nhanh}            ((//*[text()='Đơn hàng'])[last()]/parent::div/parent::div/following-sibling::div//p)[2]
${element_dia_chi}                  ((//*[text()='Đơn hàng'])[last()]/parent::div/parent::div/following-sibling::div//p)[3]
${element_so_dien_thoai}            (//*[text()='Đơn hàng'])[last()]/parent::div/parent::div/following-sibling::div//a
*** Keywords ***
Get thông tin liên hệ của cửa hàng
    ${resp}    Get thông tin cửa hàng trên theme FnB
    ${ten_cua_hang}    get value from json  ${resp.json()}    $..data.merchant.name
    ${ten_chi_nhanh}    get value from json  ${resp.json()}    $..data.branch.name
    ${dia_chi}    get value from json  ${resp.json()}    $..data.branch.address
    ${so_dien_thoai}    get value from json  ${resp.json()}    $..data.branch.phone
    set test variable    ${ten_cua_hang}    ${ten_cua_hang}[0]
    set test variable    ${ten_chi_nhanh}    ${ten_chi_nhanh}[0]
    set test variable    ${so_dien_thoai}    ${so_dien_thoai}[0]
    set test variable    ${dia_chi}    ${dia_chi}[0]

Kiểm tra thông tin cửa hàng trên weborder hiển thị đúng thông tin đã thiết lập
    [Arguments]    ${ten_cua_hang}    ${ten_chi_nhanh}    ${dia_chi}    ${so_dien_thoai}
    ${text_element_ten_cua_hang}    get text    ${element_ten_cua_hang}
    ${text_element_ten_chi_nhanh}   get text    ${element_ten_chi_nhanh}
    ${text_element_dia_chi}         get text    ${element_dia_chi}
    ${text_element_so_dien_thoai}   get text    ${element_so_dien_thoai}
    ${text_element_so_dien_thoai}      replace string    ${text_element_so_dien_thoai}    ${space}   ${empty}
    ${lowercase_text_element_ten_cua_hang}    convert to lower case    ${text_element_ten_cua_hang}
    ${lowercase_ten_cua_hang}    convert to lower case    ${ten_cua_hang}
    should be equal as strings     ${lowercase_text_element_ten_cua_hang}     ${lowercase_ten_cua_hang}
    should be equal as strings     ${text_element_ten_chi_nhanh}     ${ten_chi_nhanh}
    should be equal as strings     ${text_element_dia_chi}     ${dia_chi}
    should be equal as strings     ${text_element_so_dien_thoai}     ${so_dien_thoai}
    #check CSS hiển thị đúng ...
    ${property_value}    Get CSS Property Value      ${element_ten_chi_nhanh}        overflow
    should be equal    ${property_value}    hidden
    ${property_value}    Get CSS Property Value      ${element_ten_chi_nhanh}        white-space
    should be equal    ${property_value}    nowrap
    ${property_value}    Get CSS Property Value      ${element_ten_chi_nhanh}        text-overflow
    should be equal    ${property_value}    ellipsis
    ${property_value}    Get CSS Property Value      ${element_dia_chi}        overflow
    should be equal    ${property_value}    hidden
    ${property_value}    Get CSS Property Value      ${element_dia_chi}        white-space
    should be equal    ${property_value}    normal
    ${property_value}    Get CSS Property Value      ${element_dia_chi}        text-overflow
    should be equal    ${property_value}    ellipsis
    ${property_value}    Get CSS Property Value      ${element_so_dien_thoai}        overflow
    should be equal    ${property_value}    hidden
    ${property_value}    Get CSS Property Value      ${element_so_dien_thoai}        white-space
    should be equal    ${property_value}    normal
    ${property_value}    Get CSS Property Value      ${element_so_dien_thoai}        text-overflow
    should be equal    ${property_value}    ellipsis

