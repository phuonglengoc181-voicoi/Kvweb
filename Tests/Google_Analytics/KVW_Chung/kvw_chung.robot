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
kvw_setting_viewweb
    [Tags]    GA    merchant    live     kvw_chung    kvw_setting_viewweb
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${Retail_production}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       kvw_setting_viewweb
    Tạo biến thứ tự cho event count     ${event_count}      1
#thao tác trên KV
    Đi đến màn hình admin merchant      ${bearertoken}
    Click button xem website
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${Retail_production}
    Vào menu Realtime
    sleep    ${time_wait_GA}
    Get event count by event name       kvw_setting_viewweb
    Tạo biến thứ tự cho event count     ${event_count}      2
    Kiểm tra số event count thay đổi    ${event_count_1}    ${event_count_2}
    [Teardown]    close all browsers

kvw_setting_sync
    [Tags]    GA    merchant    live     kvw_chung    kvw_setting_sync
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${Retail_production}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       kvw_setting_sync
    Tạo biến thứ tự cho event count     ${event_count}      1
#thao tác trên KV
    Đi đến màn hình admin merchant      ${bearertoken}
    wait element and click         ${button_dong_bo_san_pham}
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${Retail_production}
    Vào menu Realtime
    sleep    ${time_wait_GA}
    Get event count by event name       kvw_setting_sync
    Tạo biến thứ tự cho event count     ${event_count}      2
    Kiểm tra số event count thay đổi    ${event_count_1}    ${event_count_2}
    [Teardown]    close all browsers

kvw_setting_share
    [Tags]    GA    merchant    live     kvw_chung    kvw_setting_share
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${Retail_production}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       kvw_setting_share
    Tạo biến thứ tự cho event count     ${event_count}      1
#thao tác trên KV
    Đi đến màn hình admin merchant      ${bearertoken}
    wait element and click              ${button_chia_se_website}
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${Retail_production}
    Vào menu Realtime
    sleep    ${time_wait_GA}
    Get event count by event name       kvw_setting_share
    Tạo biến thứ tự cho event count     ${event_count}      2
    Kiểm tra số event count thay đổi    ${event_count_1}    ${event_count_2}
    [Teardown]    close all browsers

kvw_setting_public
    [Tags]    GA    merchant    merchant    live     kvw_chung    kvw_setting_public
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${Retail_production}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       kvw_setting_public
    Tạo biến thứ tự cho event count     ${event_count}      1
#thao tác trên KV
    Đi đến iframe 'Thiết lập website'    ${RETAILER_NAME}     ${retailer_id}     ${bearertoken}
    Ngừng xuất bản website
    Đi đến màn hình admin merchant      ${bearertoken}
    Xuất bản website
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${Retail_production}
    Vào menu Realtime
    sleep    ${time_wait_GA}
    Get event count by event name       kvw_setting_public
    Tạo biến thứ tự cho event count     ${event_count}      2
    Kiểm tra số event count thay đổi    ${event_count_1}    ${event_count_2}
    [Teardown]    close all browsers
