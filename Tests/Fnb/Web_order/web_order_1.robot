*** Settings ***
Resource    ../../../Common/Lib/import.robot
Resource    ../../../Api/import_api.robot
Resource    ../../../Api/Fnb/api_access_fnb.robot
Resource    ../../../Web/Fnb/Admin_merchant/admin_merchant_fnb.robot
Resource    ../../../Web/Fnb/Web_order/web_order.robot
Resource    ../../../Web/Fnb/Web_order/web_order_thong_tin_cua_hang.robot
Resource    ../../../Web/Fnb/Web_order/weborder_tim_kiem_san_pham.robot
Resource    ../../../Web/Fnb/Web_order/weborder_man_home.robot
Suite Setup        run keyword    Get accessToken login by FnB as suite variable    admin

*** Variables ***
${ten_danh_muc}                             CLASSIC COCKTAILS
${ten_hh_kv}                                MILANO
*** Test Cases ***
Consumer thông tin cửa hàng - Check tên cửa hàng + tên chi nhánh + địa chỉ + sdt < 2 dòng
    [Tags]    web_order     weborder_01     weborder_03     weborder_08     weborder_14    FnB    dev    staging    live
    Get thông tin liên hệ của cửa hàng
    Mở web-order    ${website}    ${browser}
    Kiểm tra thông tin cửa hàng trên weborder hiển thị đúng thông tin đã thiết lập      ${ten_cua_hang}    ${ten_chi_nhanh}    ${dia_chi}    ${so_dien_thoai}
    Kiểm tra màn home hiển thị đúng UI
    [Teardown]    close all browsers

Consumer tìm kiếm - Màn tìm kiếm sản phẩm - Check hiển thị - Không có kết quả phù hợp
    [Tags]    web_order     weborder_04    FnB    dev    staging    live
    Mở web-order    ${website}    ${browser}
    Tìm kiếm sản phẩm không tồn tại và kiểm tra hiển thị đúng UI
    [Teardown]    close all browsers

Consumer tìm kiếm - Màn tìm kiếm sản phẩm - Check hiển thị - Hiển thị đúng kết quả tìm kiếm theo luồng tìm kiếm hiện có
    [Tags]    web_order     weborder_05    FnB    dev    staging    live
    Mở web-order    ${website}    ${browser}
    Tìm kiếm sản phẩm và kiểm tra hiển thị đúng kết quả                         ${ten_hh_kv}
    Mở web-order    ${website}    ${browser}
    Tìm kiếm sản phẩm theo tên danh mục và kiểm tra hiển thị đúng kết quả       ${ten_danh_muc}       ${ten_hh_kv}
    [Teardown]    close all browsers

Consumer tìm kiếm - Màn tìm kiếm sản phẩm - Check hiển thị - click card sản phẩm và kiểm tra hiển thị đúng luồng chọn mua
    [Tags]    web_order     weborder_06     weborder_07     weborder_13    FnB    dev    staging    live
    Mở web-order    ${website}    ${browser}
    Tìm kiếm sản phẩm và kiểm tra hiển thị đúng kết quả                         ${ten_hh_kv}
    Click card sản phẩm tìm kiếm và kiểm tra hiển thị popup chi tiết món        ${ten_hh_kv}
    Click thêm món tại popup chi tiết món và kiểm tra hiển thị toast đã thêm thành công, quay trở lại trang chủ      ${ten_hh_kv}
    [Teardown]    close all browsers

Consumer chọn sản phẩm - Màn home - Check luồng tìm kiếm - Check tìm kiếm gần đây
    [Tags]    web_order     weborder_11     FnB    dev    staging    live
    Mở web-order    ${website}    ${browser}
    Tìm kiếm sản phẩm và kiểm tra hiển thị đúng kết quả                         ${ten_hh_kv}
    Click button back màn tìm kiếm
    Click textbox tìm kiếm sản phẩm
    Kiểm tra tồn tại sản phẩm vừa tìm kiếm trong 'Tìm kiếm gần đây'             ${ten_hh_kv}
    [Teardown]    close all browsers

