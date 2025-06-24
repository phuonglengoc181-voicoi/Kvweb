*** Settings ***
Resource    ../../../Common/Lib/import.robot
Resource    ../../../Api/import_api.robot
Resource    ../../../Api/Fnb/api_access_fnb.robot
Resource    ../../../Web/Fnb/Admin_merchant/admin_merchant_fnb.robot
Resource    ../../../Web/Fnb/Emenu/emenu.robot
Resource    ../../../Web/Fnb/Emenu/emenu_thong_tin_cua_hang.robot
Resource    ../../../Web/Fnb/Emenu/emenu_man_home.robot
Resource    ../../../Web/Fnb/Emenu/emenu_tim_kiem_san_pham.robot
Resource    ../../../Web/Fnb/Emenu/emenu_chi_tiet_mon.robot
Suite Setup        run keyword    Get accessToken login by FnB as suite variable    admin

*** Variables ***
${ten_danh_muc}                             BIA & THUỐC LÁ
${ten_hh_kv}                                Thuốc lá Vinataba
${ten_hh_thuoc_tinh}                        Coca chai 390ml

*** Test Cases ***
Consumer chọn sản phẩm - Màn chi tiết món - check hiển thị thông tin sản phẩm
    [Tags]    emenu     emenu_18    emenu_19    FnB    dev    staging    live
    Mở e-menu       ${e_menu}       ${browser}
    Click sản phẩm ở màn home theo tên sản phẩm    ${ten_hh_kv}
    Kiểm tra có thể click +, - số lượng sản phẩm trong popup chi tiết món
    Click button thêm sản phẩm vào giỏ hàng trong màn chi tiết món    ${ten_hh_kv}
    [Teardown]    close all browsers

Consumer chọn sản phẩm - Màn chi tiết món - Check thuộc tính
    [Tags]    emenu     emenu_20    FnB    dev    staging    live
    Mở e-menu       ${e_menu}       ${browser}
    Click sản phẩm ở màn home theo tên sản phẩm    ${ten_hh_thuoc_tinh}
    Kiểm tra popup chi tiết món hiển thị thuộc tính sản phẩm màu sắc đỏ và đen
    [Teardown]    close all browsers

Consumer chọn sản phẩm - Màn chi tiết món - check ghi chú
    [Tags]    emenu     emenu_21    FnB    dev    staging    live
    Mở e-menu       ${e_menu}       ${browser}
    Click sản phẩm ở màn home theo tên sản phẩm    ${ten_hh_kv}
    Kiểm tra ghi chú cho nhập tối đa 100 ký tự
    [Teardown]    close all browsers