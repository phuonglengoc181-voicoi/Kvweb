*** Settings ***
Resource    ../../../Common/Lib/import.robot
Resource    ../../../Api/import_api.robot
Resource    ../../../Api/Fnb/api_access_fnb.robot
Resource    ../../../Web/Fnb/Admin_merchant/admin_merchant_fnb.robot
Resource    ../../../Web/Fnb/Web_order/web_order.robot
Resource    ../../../Web/Fnb/Web_order/web_order_thong_tin_cua_hang.robot
Resource    ../../../Web/Fnb/Web_order/weborder_tim_kiem_san_pham.robot
Suite Setup        run keyword    Get accessToken login by FnB as suite variable    admin

*** Variables ***

*** Test Cases ***
Consumer thông tin cửa hàng - Check tên cửa hàng + tên chi nhánh + địa chỉ + sdt < 2 dòng
    [Tags]    web_order     weborder_01     weborder_02    FnB    dev    staging    live
    Get thông tin liên hệ của cửa hàng
    Mở web-order    ${website}    ${browser}
    Kiểm tra thông tin cửa hàng trên weborder hiển thị đúng thông tin đã thiết lập      ${ten_cua_hang}    ${ten_chi_nhanh}    ${dia_chi}    ${so_dien_thoai}
    [Teardown]    close all browsers

Consumer tìm kiếm - Màn tìm kiếm sản phẩm - Check hiển thị - Không có kết quả phù hợp
    [Tags]    web_order     weborder_04    FnB    dev    staging    live
    Mở web-order    ${website}    ${browser}
    Tìm kiếm sản phẩm không tồn tại và kiểm tra hiển thị đúng UI
    [Teardown]    close all browsers