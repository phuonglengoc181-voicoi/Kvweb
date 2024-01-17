*** Settings ***
Resource    ../../../Common/Lib/import.robot
Resource    ../../../Api/import_api.robot
Resource    ../../../Api/Fnb/api_access_fnb.robot
Resource    ../../../Web/Fnb/Admin_merchant/admin_merchant_fnb.robot
Resource    ../../../Web/Fnb/Web_order/web_order.robot
Resource    ../../../Web/Fnb/Web_order/web_order_thong_tin_cua_hang.robot
Resource    ../../../Web/Fnb/Web_order/weborder_tim_kiem_san_pham.robot
Resource    ../../../Web/Fnb/Web_order/weborder_man_home.robot
Resource    ../../../Web/Fnb/Web_order/weborder_chi_tiet_mon.robot
Suite Setup        run keyword    Get accessToken login by FnB as suite variable    admin

*** Variables ***
${ten_danh_muc}                             CLASSIC COCKTAILS
${ten_hh_kv}                                MILANO
${ten_hh_thuoc_tinh}                        Coca chai 390ml
*** Test Cases ***
Consumer chọn sản phẩm - Màn home - Check luồng tìm kiếm - Hàng hóa có sku
    [Tags]    web_order     weborder_12     FnB    dev    staging    live
    Mở web-order    ${website}    ${browser}
    Tìm kiếm sản phẩm và kiểm tra hiển thị đúng kết quả                         ${ten_hh_thuoc_tinh}
    Click card sản phẩm tìm kiếm và kiểm tra hiển thị popup chi tiết món        ${ten_hh_thuoc_tinh}
    Kiểm tra hiển thị popup cho phép chọn thuộc tính màu sắc
    [Teardown]    close all browsers

Consumer chọn sản phẩm - Màn home - Check sản phẩm ở màn home - Hàng hóa còn hàng - Check hiển thị - chọn mua sản phẩm - click card sản phẩm
    [Tags]    web_order     weborder_15     weborder_16     weborder_18     FnB    dev    staging    live
    Mở web-order    ${website}    ${browser}
    Kiểm tra hiển thị đúng ui hàng hóa còn hàng      ${ten_hh_kv}
    Click chọn mua sản phẩm ở màn home               ${ten_hh_kv}
    Click button "+" số lượng sản phẩm ở màn home    ${ten_hh_kv}
    Get số lượng của sản phẩm đã thêm vào giỏ hàng ở màn home       ${ten_hh_kv}
    Click button giỏ hàng
    Kiểm tra hiển thị màn giỏ hàng đúng số lượng và thông tin sản phẩm đã được thêm vào     ${ten_hh_kv}        ${so_luong_sp}
    [Teardown]    close all browsers

Consumer chọn sản phẩm - Màn home - click card sản phẩm - Hiển thị màn detail sp còn hàng
    [Tags]    web_order     weborder_17     weborder_19     weborder_20     FnB    dev    staging    live
    Mở web-order    ${website}    ${browser}
    Click sản phẩm ở màn home theo tên sản phẩm    ${ten_hh_kv}
    Kiểm tra hiển thị đúng thông tin sản phẩm trong màn detail sản phẩm còn hàng    ${ten_hh_kv}
    [Teardown]    close all browsers

Consumer chọn sản phẩm - Màn chi tiết món - click card sản phẩm - Hiển thị màn detail sp còn hàng
    [Tags]    web_order     weborder_21     weborder_22    FnB    dev    staging    live
    Mở web-order    ${website}    ${browser}
    Click sản phẩm ở màn home theo tên sản phẩm    ${ten_hh_kv}
    Kiểm tra có thể click +, - số lượng sản phẩm trong popup chi tiết món
    Click button thêm sản phẩm vào giỏ hàng trong màn chi tiết món    ${ten_hh_kv}
    [Teardown]    close all browsers

Consumer chọn sản phẩm - Màn chi tiết món - Check thuộc tính
    [Tags]    web_order     weborder_23    FnB    dev    staging    live
    Mở web-order    ${website}    ${browser}
    Click sản phẩm ở màn home theo tên sản phẩm    ${ten_hh_thuoc_tinh}
    Kiểm tra popup chi tiết món hiển thị thuộc tính sản phẩm màu sắc đỏ và đen
    [Teardown]    close all browsers

Consumer chọn sản phẩm - Màn chi tiết món - check ghi chú
    [Tags]    web_order     weborder_24    FnB    dev    staging    live
    Mở web-order    ${website}    ${browser}
    Click sản phẩm ở màn home theo tên sản phẩm    ${ten_hh_kv}
    Kiểm tra ghi chú cho nhập tối đa 100 ký tự
    [Teardown]    close all browsers
