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
Resource    ../../../Web/Fnb/Emenu/emenu_man_cac_mon_dang_goi.robot
Suite Setup        run keyword    Get accessToken login by FnB as suite variable    admin

*** Variables ***
${ten_danh_muc}                             CLASSIC COCKTAILS
${ten_hh_kv}                                MILANO
${ten_hh_thuoc_tinh}                        Coca chai 390ml

*** Test Cases ***
Consumer chọn sản phẩm - Màn các món đang chọn - Check hiển thị
    [Tags]    emenu     emenu_22    emenu_23    FnB    dev    staging    live
    Mở e-menu       ${e_menu}       ${browser}
    Click chọn mua sản phẩm ở màn home emenu               ${ten_hh_kv}
    Click chọn mua sản phẩm ở màn home emenu               ${ten_hh_kv}
    Click button gọi món
    Kiểm tra hiển thị màn các món đang chọn đúng thông tin sản phẩm, thông tin bàn, địa chỉ, thông tin thanh toán tổng tiền hàng
    Kiểm tra button Gửi yêu cầu gọi món Enable bằng việc click button gửi yêu cầu gọi món
    [Teardown]    close all browsers

Consumer chọn sản phẩm - Màn các món đang chọn - Check hiển thị
    [Tags]    emenu     emenu_24    FnB    dev    staging    live
    Mở e-menu       ${e_menu}       ${browser}
    Click chọn mua sản phẩm ở màn home emenu               ${ten_hh_kv}
    Click button gọi món
    Thay đổi giá sản phẩm       ${ten_hh_kv}