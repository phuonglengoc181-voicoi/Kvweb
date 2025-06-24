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
${category_sup}                             SÚP
${hh_co_topping}                            trà sữa auto
${topping}                                  trân châu
*** Test Cases ***
Consumer chọn sản phẩm - Màn home - Check luồng tìm kiếm - Hàng hóa có sku
    [Tags]    emenu     emenu_07    FnB    dev    staging    live
    Mở e-menu       ${e_menu}       ${browser}
    Tìm kiếm sản phẩm và kiểm tra hiển thị đúng kết quả                         ${ten_hh_thuoc_tinh}
    Click card sản phẩm tìm kiếm và kiểm tra hiển thị popup chi tiết món        ${ten_hh_thuoc_tinh}
    Kiểm tra hiển thị popup cho phép chọn thuộc tính màu sắc
    Click thêm món tại popup chi tiết món và kiểm tra hiển thị toast đã thêm thành công, quay trở lại trang chủ      ${ten_hh_thuoc_tinh}
    [Teardown]    close all browsers

Consumer chọn sản phẩm - Màn home - Check xem chi tiết sản phẩm - Hàng có topping
    [Tags]    emenu     emenu_08    emenu_09     FnB    dev    staging    live
    Mở e-menu       ${e_menu}       ${browser}
    Tìm kiếm sản phẩm và kiểm tra hiển thị đúng kết quả                         ${hh_co_topping}
    Click thêm món nhanh sau khi tìm kiếm sản phẩm
    Kiểm tra hiển thị toast đã thêm sản phẩm sau khi click button thêm món nhanh ở màn tìm kiếm sản phẩm    ${hh_co_topping}
    Click card sản phẩm tìm kiếm và kiểm tra hiển thị popup chi tiết món        ${hh_co_topping}
    Kiểm tra hiển thị đúng chi tiết sản phẩm hàng có topping
    [Teardown]    close all browsers

Consumer chọn sản phẩm - Màn home - Check sản phẩm ở màn home
    [Tags]    emenu     emenu_12    emenu_13    emenu_15    FnB    dev    staging    live
    Mở e-menu       ${e_menu}       ${browser}
    Kiểm tra hiển thị đúng ui hàng hóa còn hàng trên emenu    ${ten_hh_kv}
    Click chọn mua sản phẩm ở màn home emenu               ${ten_hh_kv}
    Click chọn mua sản phẩm ở màn home emenu               ${ten_hh_kv}
    Get số lượng của sản phẩm đã thêm vào giỏ hàng ở màn home emenu       ${ten_hh_kv}
    Click button gọi món
    Kiểm tra hiển thị màn gọi món đúng số lượng và thông tin sản phẩm đã được thêm vào     ${ten_hh_kv}        ${so_luong_sp}
    [Teardown]    close all browsers

Consumer chọn sản phẩm - Màn home - click card sản phẩm - Hiển thị màn detail sp còn hàng
    [Tags]    emenu     emenu_14    emenu_16    emenu_17    FnB    dev    staging    live
    Mở e-menu       ${e_menu}       ${browser}
    Click sản phẩm ở màn home theo tên sản phẩm    ${ten_hh_kv}
    Kiểm tra hiển thị đúng thông tin sản phẩm trong màn detail sản phẩm còn hàng    ${ten_hh_kv}
    [Teardown]    close all browsers