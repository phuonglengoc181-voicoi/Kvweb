*** Settings ***
Resource    ../../../Common/Lib/import.robot
Resource    ../../../Api/import_api.robot
Resource    ../../../Web/Retail/kvpos.robot
Resource    ../../../Web/Retail/admin_merchant_danh_muc_san_pham_noi_bat.robot
Suite Setup        run keywords    Get BearerToken as suite variable    admin
...                AND    Áp dụng giao diện Tạp hóa MINIMARK
*** Variables ***
${ten_nhom_hang_thuoc_la}                   Thuốc lá
${ten_nhom_hang_nuoc_ngot}                  Nước ngọt
${ma_hh_kv}                                 coca390
${ten_hh_kv}                                Coca chai 390ml
${ma_hh_het_hang}                           pepsi390
${ten_hh_het_hang}                          Pepsi chai 390ml
*** Test Cases ***
Tạo - Sửa - Xóa danh mục nổi bật
#    [Tags]    kvpos     Pos_38      retail    dev    staging    live
    Đi đến màn hình admin merchant
    Click menu danh mục sản phẩm nổi bật

*** Keywords ***

