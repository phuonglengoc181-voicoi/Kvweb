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
${ten_hh_km}                                CUBA LIBRE
*** Test Cases ***
Consumer chọn sản phẩm - Màn các món đang chọn - Check hiển thị
    [Tags]    emenu     emenu_22    emenu_23    FnB    dev    staging    live
    Mở e-menu       ${e_menu}       ${browser}
    Click chọn mua sản phẩm ở màn home emenu               ${ten_hh_kv}
    Click chọn mua sản phẩm ở màn home emenu               ${ten_hh_kv}
    Click button gọi món
    Kiểm tra hiển thị màn các món đang chọn đúng thông tin sản phẩm, thông tin bàn, địa chỉ, thông tin thanh toán tổng tiền hàng    ${ten_hh_kv}      2
    Kiểm tra button Gửi yêu cầu gọi món Enable bằng việc click button gửi yêu cầu gọi món
    [Teardown]    close all browsers

Consumer chọn sản phẩm - Màn các món đang chọn - Check hiển thị
    [Tags]    emenu     emenu_24    FnB    dev    staging    live
    Mở e-menu       ${e_menu}       ${browser}
    Click chọn mua sản phẩm ở màn home emenu               ${ten_hh_kv}
    Click button gọi món
    Thay đổi giá sản phẩm       ${ten_hh_kv}
    Click button Gửi yêu cầu gọi món, kiểm tra hiển thị popup thông báo thay đổi và update sản phẩm về đúng thông tin đã thay đổi ở màn giỏ hàng    ${ten_hh_kv}    ${price}
    [Teardown]    close all browsers

Consumer chọn sản phẩm - Màn các món đang chọn - Check đồng bộ giá theo bảng giá chung
    [Tags]    emenu     emenu_25    FnB    dev    staging    live
    Kiểm tra bảng giá đang áp dụng trên emenu là bảng giá chung
    Mở e-menu       ${e_menu}       ${browser}
    Kiểm tra giá hàng hóa đồng bộ theo bảng giá chung    ${ten_hh_km}
    [Teardown]    close all browsers

Consumer chọn sản phẩm - Màn các món đang chọn - Check đồng bộ giá theo bảng giá thiết lập
    [Tags]    emenu     emenu_26    FnB    dev    staging    live
    Tạo bảng giá mới emenu
    Add sản phẩm vào bảng giá   ${ten_hh_km}     ${ten_bang_gia}
    Update giá sản phẩm trong bảng giá      ${ten_hh_km}       ${ten_bang_gia}     11111
    Thiết lập bảng giá bán tại cửa hàng (emenu}     ${ten_bang_gia}
    Mở e-menu       ${e_menu}       ${browser}
    Kiểm tra giá hàng hóa đồng bộ theo bảng giá thiết lập    ${ten_hh_km}     11111
    [Teardown]    run keywords      API xóa bảng giá    ${ten_bang_gia}
    ...     AND     close all browsers

Consumer chọn sản phẩm - Màn gửi yêu cầu gọi món
    [Tags]    emenu     emenu_27    emenu_28    FnB    dev    staging    live
    Mở e-menu       ${e_menu}       ${browser}
    Click chọn mua sản phẩm ở màn home emenu               ${ten_hh_kv}
    Click button gọi món
    Kiểm tra button Gửi yêu cầu gọi món Enable bằng việc click button gửi yêu cầu gọi món
    Click button Tiếp tục gọi món và kiểm tra màn hình back về màn home
    [Teardown]    close all browsers