*** Settings ***
Resource    ../../../Common/Lib/import.robot
Resource    ../../../Api/import_api.robot
Resource    ../../../Api/Fnb/api_access_fnb.robot
Resource    ../../../Web/Fnb/Admin_merchant/admin_merchant_fnb.robot
Resource    ../../../Web/Fnb/Web_order_v2/web_order_v2_1.robot
Resource    ../../../Web/Fnb/Admin_merchant/fnb_ngon_ngu_va_tien_te.robot
Resource    ../../../Web/Fnb/Web_order/weborder_man_xac_nhan_don_hang.robot
Resource    ../../../Web/Fnb/Web_order_v2/tra_cuu_don_hang.robot
Resource    ../../../Web/Fnb/Web_order/weborder_man_chi_tiet_don_hang.robot
Resource    ../../../Web/Fnb/Web_order_v2/menu_v2.robot
Suite Setup        run keyword    Get accessToken login by FnB as suite variable    admin

*** Variables ***
${ten_hh_kv}                 test 123
*** Test Cases ***
Check truy cập theme weborder
    [Tags]    web_order_v2     web_order_v2_01     FnB    dev    staging    live     smoke     system
    Mở web-order v2    ${website}    ${browser}
    Kiểm tra truy cập website thành công
    [Teardown]    close all browsers

Check icon đổi chi nhánh trên header + ấn thực đơn
    [Tags]    web_order_v2     web_order_v2_02     FnB    dev    staging    live     system
    Mở web-order v2    ${website}    ${browser}
    Click button chi nhánh trên theme v2
    Kiểm tra hiển thị danh sách chi nhánh đang kích hoạt web
    Chọn chi nhánh Yết Kiêu
    Kiểm tra vào đúng màn thực đơn của chi nhánh đó
    [Teardown]    close all browsers

Check đổi ngôn ngữ trên theme
    [Tags]    web_order_v2     web_order_v2_03     FnB    dev    staging    live     system
    Chọn ngôn ngữ và tiền tệ    en
    Mở web-order v2    ${website}    ${browser}
    Click button ngôn ngữ trên theme v2
    Chọn ngôn ngữ English
    Kiểm tra đổi ngôn ngữ thì trên theme ăn luôn theo đúng ngôn ngữ đó
    [Teardown]      run keywords    close all browsers
...    AND    Chọn ngôn ngữ và tiền tệ

Check ấn icon tra cứu đơn
    [Tags]    web_order_v2     web_order_v2_04     FnB    dev    staging    live     system
    Mở web-order v2    ${website}    ${browser}
    Click button thực đơn trên theme v2
    Thêm hàng hóa vào giỏ hàng và click button xác nhận đơn để đi đến màn xác nhận đơn hàng     ${ten_hh_kv}
    Cập nhật thông tin nhận hàng
    Click button Đặt giao hàng và kiểm tra màn hình chuyển sang màn chi tiết đơn hàng
    Get thời gian đặt đơn hàng trên màn chi tiết đơn hàng
    Click button tra cứu đơn trên theme v2
    Nhập số điện thoại đặt hàng và click button tra cứu                 ${sdt}
    Kiểm tra tra cứu đơn thành công + trả về đúng kết quả đơn hàng đã đặt theo thời gian      ${order_time}
    [Teardown]    close all browsers

Check tìm kiếm
    [Tags]    web_order_v2     web_order_v2_05     FnB    dev    staging    live     system
    Mở web-order v2    ${website}    ${browser}
    Click button thực đơn trên theme v2
    Tìm kiếm sản phẩm trên Weborder V2      ${ten_hh_kv}

Check ấn icon thực đơn màu đen
    [Tags]    web_order_v2     web_order_v2_06     FnB    dev    staging    live     system
    Mở web-order v2    ${website}    ${browser}
    Click button thực đơn trên theme v2
    Click icon thực đơn và kiểm tra hiển thị popup danh mục sản phẩm + đủ số danh mục

Check ấn icon chat social
    [Tags]    web_order_v2     web_order_v2_07     FnB    dev    staging    live     system
    Mở web-order v2    ${website}    ${browser}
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

Chọn ngôn ngữ English
    wait element and click                  ${ngon_ngu_english}

Kiểm tra đổi ngôn ngữ thì trên theme ăn luôn theo đúng ngôn ngữ đó
    wait until page contains element        ${button_menu}

Kiểm tra tra cứu đơn thành công + trả về đúng kết quả đơn hàng đã đặt theo thời gian
    [Documentation]    truyền vào thời gian đặt hàng đã get đc, ví dụ 16:10
    [Arguments]    ${time}
    wait until page contains element        //p[text()='Đơn hàng của bạn']/following-sibling::*//p[text()='${time}']
*** Variables ***
${title_danh_sach_chi_nhanh}                        //*[text()='Danh sách chi nhánh']
${chi_nhanh_yet_kieu_trong_ds_chi_nhanh}            //*[text()='Danh sách chi nhánh']/following-sibling::*//*[text()='Chi nhánh Yết Kiêu']
${hh_chi_nhanh_yet_kieu}                            Hàng hóa chi nhánh Yết Kiêu
${ngon_ngu_english}                                 //*[text()='English (US)']
${button_menu}                                      //a[text()='Menu']
${xpath_don_hang_cho_xac_nhan}                      //p[text()='Đơn hàng của bạn']/following-sibling::*//p[text()='Chờ xác nhận']