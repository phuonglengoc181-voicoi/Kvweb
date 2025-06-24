*** Settings ***
Resource    ../../../Common/Lib/import.robot
Resource    ../../../Api/import_api.robot
Resource    ../../../Api/Fnb/api_access_fnb.robot
Resource    ../../../Web/Fnb/Admin_merchant/admin_merchant_fnb.robot
Resource    ../../../Web/Fnb/Emenu/emenu.robot
Resource    ../../../Web/Fnb/Emenu/emenu_thong_tin_cua_hang.robot
Resource    ../../../Web/Fnb/Emenu/emenu_man_home.robot
Resource    ../../../Web/Fnb/Emenu/emenu_tim_kiem_san_pham.robot
Resource    ../../../Web/Fnb/Admin_merchant/fnb_ngon_ngu_va_tien_te.robot
Suite Setup        run keyword    Get accessToken login by FnB as suite variable    admin

*** Variables ***
${ten_danh_muc}                             BIA & THUỐC LÁ
${ten_hh_kv}                                Thuốc lá Vinataba
*** Test Cases ***
Check truy cập theme emenu
    [Tags]    emenu     emenu_00    FnB    dev    staging    live    smoke
    Mở e-menu       ${e_menu}       ${browser}
    Kiểm tra màn home emenu hiển thị đúng UI
    [Teardown]    close all browsers

Consumer thông tin cửa hàng - Check tên cửa hàng + địa chỉ < 2 dòng
    [Tags]    emenu     emenu_01    emenu_06    emenu_10    FnB    dev    staging    live
    Lấy thông tin liên hệ của cửa hàng
    Mở e-menu       ${e_menu}       ${browser}
    Kiểm tra thông tin cửa hàng trên emenu hiển thị đúng thông tin đã thiết lập      ${ten_cua_hang}    ${dia_chi}
    Kiểm tra màn home emenu hiển thị đúng UI
    [Teardown]    close all browsers

Consumer tìm kiếm - Màn tìm kiếm sản phẩm - Check hiển thị - Không có kết quả phù hợp
    [Tags]    emenu     emenu_02    FnB    dev    staging    live
    Mở e-menu       ${e_menu}       ${browser}
    Tìm kiếm sản phẩm không tồn tại và kiểm tra hiển thị đúng UI
    [Teardown]    close all browsers

Consumer tìm kiếm - Màn tìm kiếm sản phẩm - Check hiển thị - Hiển thị đúng kết quả tìm kiếm theo luồng tìm kiếm hiện có
    [Tags]    emenu     emenu_03    FnB    dev    staging    live
    Mở e-menu       ${e_menu}       ${browser}
    Tìm kiếm sản phẩm và kiểm tra hiển thị đúng kết quả                         ${ten_hh_kv}
    Mở e-menu       ${e_menu}       ${browser}
    Tìm kiếm sản phẩm theo tên danh mục và kiểm tra hiển thị đúng kết quả       ${ten_danh_muc}       ${ten_hh_kv}
    [Teardown]    close all browsers

Consumer tìm kiếm - Màn tìm kiếm sản phẩm - Check hiển thị - click card sản phẩm và kiểm tra hiển thị đúng luồng chọn mua
    [Tags]    emenu     emenu_04     FnB    dev    staging    live
    Mở e-menu       ${e_menu}       ${browser}
    Tìm kiếm sản phẩm và kiểm tra hiển thị đúng kết quả                         ${ten_hh_kv}
    Click card sản phẩm tìm kiếm và kiểm tra hiển thị popup chi tiết món        ${ten_hh_kv}
    Click thêm món tại popup chi tiết món và kiểm tra hiển thị toast đã thêm thành công, quay trở lại trang chủ      ${ten_hh_kv}
    [Teardown]    close all browsers

Check đổi ngôn ngữ trên theme
    [Tags]    emenu     emenu_05    FnB    dev    staging    live
    Chọn ngôn ngữ và tiền tệ    en
    Mở e-menu       ${e_menu}       ${browser}
    Click button ngôn ngữ trên eMenu
    Chọn ngôn ngữ English trên eMenu
    Kiểm tra đổi ngôn ngữ thì trên eMenu ăn luôn theo đúng ngôn ngữ đó
    [Teardown]      run keywords    close all browsers
...    AND    Chọn ngôn ngữ và tiền tệ

*** Keywords ***
Kiểm tra truy cập website thành công
    wait until page contains element        ${button_thuc_don}

Chọn ngôn ngữ English trên eMenu
    wait element and click                  ${ngon_ngu_english}

Kiểm tra đổi ngôn ngữ thì trên eMenu ăn luôn theo đúng ngôn ngữ đó
    wait until page contains element        ${title_you_are_seated_at_table}

*** Variables ***
${ngon_ngu_english}                                 //*[text()='English (US)']
${title_you_are_seated_at_table}                    //*[text()='You are seated at table']