*** Settings ***
Resource    ../../../Common/Lib/import.robot
Resource    ../../../Api/import_api.robot
Resource    ../../../Web/Retail/kvpos.robot
Resource    ../../../Web/Retail/theme.robot
Resource    ../../../Web/Kiot_viet/thiet_lap_website.robot
Resource    ../../../Web/Retail/gio_hang.robot
Resource    ../../../Web/Google_Analytics/realtime_report.robot
Resource    ../../../Web/Google_Analytics/dang_nhap_GA.robot
Suite Setup       Get BearerToken as suite variable    admin


*** Variables ***
${FnB_production}           Fnb [Production]
${Retail_production}        Retail [Production]

*** Test Cases ***
kv_mk_setting_product_type _ producttypeId: "Hanghoacombo"
    [Tags]    GA    live     kvpos_thiet_lap    kv_mk_setting_product_type    producttypeId: "Hanghoacombo"
    #Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${Retail_production}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       kv_mk_setting_product_type
    Tạo biến thứ tự cho event count     ${event_count}      1
#thao tác trên KV
    Đi đến iframe 'Thiết lập website'   ${RETAILER_NAME}     ${retailer_id}     ${bearertoken}
    wait element and click              ${checkbox_hang_hoa_combo}
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${Retail_production}
    Vào menu Realtime
    sleep    ${time_wait_GA}
    Get event count by event name       kv_mk_setting_product_type
    Tạo biến thứ tự cho event count     ${event_count}      2
    [Teardown]    close all browsers

kv_mk_setting_product
    [Tags]    GA    live     kvpos_thiet_lap    kv_mk_setting_product
    #Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${Retail_production}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       kv_mk_setting_product
    Tạo biến thứ tự cho event count     ${event_count}      1
#thao tác trên KV
    Đi đến iframe 'Thiết lập website'   ${RETAILER_NAME}     ${retailer_id}     ${bearertoken}
    Tắt thiết lập cho phép đặt hàng khi hết tồn kho
    wait element and click              ${radio_btn_con_hang_trong_kho}
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${Retail_production}
    Vào menu Realtime
    sleep    ${time_wait_GA}
    Get event count by event name       kv_mk_setting_product
    Tạo biến thứ tự cho event count     ${event_count}      2
    [Teardown]    close all browsers

kv_mk_setting_quality
    [Tags]    GA    live     kvpos_thiet_lap    kv_mk_setting_quality
    #Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${Retail_production}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       kv_mk_setting_quality
    Tạo biến thứ tự cho event count     ${event_count}      1
#thao tác trên KV
    Đi đến iframe 'Thiết lập website'   ${RETAILER_NAME}     ${retailer_id}     ${bearertoken}
    wait element and click              ${radio_btn_cho_phep_dat_hang_khi_het_ton_kho}
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${Retail_production}
    Vào menu Realtime
    sleep    ${time_wait_GA}
    Get event count by event name       kv_mk_setting_quality
    Tạo biến thứ tự cho event count     ${event_count}      2
    [Teardown]    close all browsers

*** Keywords ***
Tạo biến thứ tự cho event count
    [Documentation]    gán biến thứ tự cho event count
    [Arguments]    ${event_count}       ${number}
    set test variable    ${event_count_${number}}      ${event_count}

Kiểm tra số event count thay đổi
    [Arguments]    ${event_count_1}     ${event_count_2}
    should be true    ${event_count_1} =! ${event_count_2}