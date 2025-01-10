*** Settings ***
Resource    ../../../Common/Lib/import.robot
Resource    ../../../Api/import_api.robot
Resource    ../../../Api/Fnb/api_access_fnb.robot
Resource    ../../../Web/Fnb/Admin_merchant/admin_merchant_fnb.robot
Resource    ../../../Web/Fnb/Web_order_v2/web_order_v2_1.robot
Resource    ../../../Web/Fnb/Web_order/web_order_thong_tin_cua_hang.robot
Resource    ../../../Web/Fnb/Web_order/weborder_tim_kiem_san_pham.robot
Resource    ../../../Web/Fnb/Web_order/weborder_man_home.robot
Suite Setup        run keyword    Get accessToken login by FnB as suite variable    admin

*** Test Cases ***
Check truy cập theme weborder
    [Tags]    web_order_v2     web_order_v2_01     FnB    dev    staging    live     smoke     system
    Mở web-order v2    ${website}    ${browser}
    Kiểm tra truy cập website thành công
    [Teardown]    close all browsers

Check icon đổi chi nhánh trên header
    [Tags]    web_order_v2     web_order_v2_02     FnB    dev    staging    live     system
    Mở web-order v2    ${website}    ${browser}
    Click button chi nhánh
    Kiểm tra hiển thị danh sách chi nhánh đang kích hoạt web
    Chọn chi nhánh Yết Kiêu
    Kiểm tra vào đúng màn thực đơn của chi nhánh đó
    [Teardown]    close all browsers

*** Keywords ***
Kiểm tra truy cập website thành công
    wait until page contains element        ${button_thuc_don}

Kiểm tra hiển thị danh sách chi nhánh đang kích hoạt web
    wait until page contains element        ${title_danh_sach_chi_nhanh}

Chọn chi nhánh Yết Kiêu
    wait element and click                  ${chi_nhanh_yet_kieu_trong_ds_chi_nhanh}

Kiểm tra vào đúng màn thực đơn của chi nhánh đó
    wait element and click                  ${button_thuc_don}
    wait until page contains element        (//*[text()='${hh_chi_nhanh_yet_kieu}'])[last()]
*** Variables ***
${title_danh_sach_chi_nhanh}                        //*[text()='Danh sách chi nhánh']
${chi_nhanh_yet_kieu_trong_ds_chi_nhanh}            //*[text()='Danh sách chi nhánh']/following-sibling::*//*[text()='Chi nhánh Yết Kiêu']
${hh_chi_nhanh_yet_kieu}                            Hàng hóa chi nhánh Yết Kiêu