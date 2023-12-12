*** Settings ***
Resource    ../../../Common/Lib/import.robot
Resource    ../../../Api/import_api.robot
Resource    ../../../Web/Retail/kvpos.robot
Resource    ../../../Web/Retail/theme.robot
Resource    ../../../Web/Kiot_viet/thiet_lap_website.robot
Resource    ../../../Web/Retail/gio_hang.robot
Resource    ../../../Web/Google_Analytics/realtime_report.robot
Resource    ../../../Web/Google_Analytics/dang_nhap_GA.robot
Resource    ../../../Web/Retail/theme_blog.robot
Suite Setup       Get BearerToken as suite variable    admin

*** Variables ***
${ten_hh_kv}                Coca chai 390ml
${ten_hh_GA_thuoc_tinh}     Hh GA thuoc tinh

*** Test Cases ***
cons_blog_detail _ screen: home
    [Tags]    GA    merchant    live     cons_blog    cons_blog_detail _ screen: home
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       cons_blog_detail
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Mở website      ${website}    ${browser}
    Click xem chi tiết bài viết đầu tiên ở homepage
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     cons_blog_detail        ${event_count_1}
    [Teardown]    close all browsers

cons_blog_detail _ screen: blogcate
    [Tags]    GA    merchant    live     cons_blog    cons_blog_detail _ screen: blogcate
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       cons_blog_detail
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Mở website      ${website}    ${browser}
    Click button tất cả bài viết ở homepage
    Click xem chi tiết bài viết đầu tiên ở trang danh mục tất cả bài viết
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     cons_blog_detail        ${event_count_1}
    [Teardown]    close all browsers

cons_blog_detail _ screen: blogdetail
    [Tags]    GA    merchant    live     cons_blog    cons_blog_detail _ screen: blogdetail
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       cons_blog_detail
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Mở website      ${website}    ${browser}
    Click xem chi tiết bài viết đầu tiên ở homepage
    Click xem chi tiết bài viết đầu tiên trong phần bài viết liên quan
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     cons_blog_detail        ${event_count_1}
    [Teardown]    close all browsers

cons_blog_detail_share _ type: copylink
    [Tags]    GA    merchant    live     cons_blog    cons_blog_detail_share _ type: copylink
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       cons_blog_detail_share
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Mở website      ${website}    ${browser}
    Click xem chi tiết bài viết đầu tiên ở homepage
    Click button chia sẻ bài viết và sao chép link
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     cons_blog_detail_share        ${event_count_1}
    [Teardown]    close all browsers

cons_blog_detail_share _ type: facebook
    [Tags]    GA    merchant    live     cons_blog    cons_blog_detail_share _ type: facebook
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       cons_blog_detail_share
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Mở website      ${website}    ${browser}
    Click xem chi tiết bài viết đầu tiên ở homepage
    Click button chia sẻ bài viết và click button facebook
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     cons_blog_detail_share        ${event_count_1}
    [Teardown]    close all browsers

cons_blog_allcate
    [Tags]    GA    merchant    live     cons_blog    cons_blog_allcate
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       cons_blog_allcate
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Mở website      ${website}    ${browser}
    Click button tất cả bài viết ở homepage
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     cons_blog_allcate        ${event_count_1}
    [Teardown]    close all browsers

cons_blog_cate _ type: chip_blogcate
    [Tags]    GA    merchant    live     cons_blog    cons_blog_cate _ type: chip_blogcate
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       cons_blog_cate
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Mở website      ${website}    ${browser}
    Click button tất cả bài viết ở homepage
    Click danh mục bài viết cuối cùng trong chip danh mục (trang danh mục bài viết)
    Click button tất cả bài viết trong chip danh mục (trang danh mục bài viết)
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     cons_blog_cate        ${event_count_1}
    [Teardown]    close all browsers

cons_blog_cate _ type: chip_blogdetail
    [Tags]    GA    merchant    live     cons_blog    cons_blog_cate _ type: chip_blogdetail
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       cons_blog_cate
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Mở website      ${website}    ${browser}
    Click xem chi tiết bài viết đầu tiên ở homepage
    Click button danh mục bài viết đầu tiên trong chip danh mục (trang chi tiết bài viết)
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     cons_blog_cate        ${event_count_1}
    [Teardown]    close all browsers
