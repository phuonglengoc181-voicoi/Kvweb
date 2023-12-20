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

*** Test Cases ***
kvw_setting_domain_chage
    [Tags]    GA    merchant    live     kvw_ten_mien    kvw_setting_domain_chage
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       kvw_setting_domain_chage
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Đi đến màn hình admin merchant      ${bearertoken}
    Click menu tên miền
    Kiểm tra click Thay đổi tên miền
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     kvw_setting_domain_chage        ${event_count_1}
    [Teardown]    close all browsers

kvw_setting_domain_copy
    [Tags]    GA    merchant    live     kvw_ten_mien    kvw_setting_domain_copy
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       kvw_setting_domain_copy
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Đi đến màn hình admin merchant      ${bearertoken}
    Click menu tên miền
    Kiểm tra click copy tên miền
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     kvw_setting_domain_copy        ${event_count_1}
    [Teardown]    close all browsers

kvw_setting_domain_hdsd
    [Tags]    GA    merchant    live     kvw_ten_mien    kvw_setting_domain_hdsd
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       kvw_setting_domain_hdsd
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Đi đến màn hình admin merchant      ${bearertoken}
    Click menu tên miền
    Kiểm tra click hdsd
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     kvw_setting_domain_hdsd        ${event_count_1}
    [Teardown]    close all browsers

kvw_setting_domain_name
    [Tags]    GA    merchant    live     kvw_ten_mien    kvw_setting_domain_name
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       kvw_setting_domain_name
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Đi đến màn hình admin merchant      ${bearertoken}
    Click menu tên miền
    wait element and click              ${input_nhap_ten_mien_cua_ban}
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     kvw_setting_domain_name        ${event_count_1}
    [Teardown]    close all browsers

kvw_setting_domain_name_next
    [Tags]    GA    merchant    live     kvw_ten_mien    kvw_setting_domain_name_next
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       kvw_setting_domain_name_next
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Đi đến màn hình admin merchant      ${bearertoken}
    Click menu tên miền
    Thay đổi tên miền
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     kvw_setting_domain_name_next        ${event_count_1}
    [Teardown]    close all browsers

mc_domain
    [Tags]    GA    merchant    live     kvw_ten_mien    mc_domain
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       mc_domain
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Đi đến màn hình admin merchant      ${bearertoken}
    Click menu tên miền
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     mc_domain        ${event_count_1}
    [Teardown]    close all browsers


*** Keywords ***
Kiểm tra click Thay đổi tên miền
    ${check}    run keyword and return status    wait element and click    ${button_thay_doi_ten_mien_hien_tai}
    run keyword if    '${check}'=='False'   Nhập tên miền và click tiếp tục
    run keyword if    '${check}'=='False'   wait element and click    ${button_thay_doi_ten_mien_hien_tai}

Nhập tên miền và click tiếp tục
    ${ten_mien}    Random tên miền
    wait element and input text         ${input_nhap_ten_mien_cua_ban}      ${ten_mien}
    wait element and click              ${button_tiep_tuc}

Kiểm tra click copy tên miền
    ${check}    run keyword and return status    wait element and click    ${button_sao_chep}
    run keyword if    '${check}'=='False'   Nhập tên miền và click tiếp tục
    run keyword if    '${check}'=='False'   wait element and click    ${button_sao_chep}
    run keyword if    '${check}'=='False'   page should contain element    ${popup_sao_chep_ip_thanh_cong}


Kiểm tra click hdsd
    ${check}    run keyword and return status    wait element and click    ${hdsd_xem_chi_tiet_matbao.vn}
    run keyword if    '${check}'=='False'   Nhập tên miền và click tiếp tục
    run keyword if    '${check}'=='False'   wait element and click     ${hdsd_xem_chi_tiet_matbao.vn}