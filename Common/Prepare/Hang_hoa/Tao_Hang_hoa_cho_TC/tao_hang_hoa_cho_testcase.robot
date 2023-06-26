*** Settings ***
Suite Setup       Get BearerToken as suite variable    admin
Force Tags        INIT
Resource          ../Sources/hanghoa.robot
Resource          ../../../config/env_product/envi.robot

*** Test Cases ***
Tạo thư mục auto test cho shop
    [Documentation]    note: CHỈ CHẠY 1 LẦN Ở shop mới chưa có sản phẩm, nếu đã có sản phẩm trên shop đó rồi TC sẽ fail vì không tạo đc hàng hoá
    [Tags]    Prepare    dev    live
    [Template]                   Add categories thr API
    auto_test

Tạo mới hàng hoá thường trên KV case mapping hàng hoá 4 sàn
    [Documentation]    note: CHỈ CHẠY 1 LẦN Ở shop mới chưa có sản phẩm, nếu đã có sản phẩm trên shop đó rồi TC sẽ fail vì không tạo đc hàng hoá
    [Tags]    Prepare    dev    live
    [Template]    Tạo hàng hoá KV trên trang Danh mục qua API
#   mã hh                               tên sp                                          nhóm         giá bán        giá vốn         tồn kho
    automaphhcase1_shopee               Auto mapping hh case cho shopee                 auto_test    20000          10000           999          #shopee
    automaphhcase1 songchet             Auto mapping hh bánh ngọt xinh xinh đẹp         auto_test    20000          10000           999          #lazada
    automaphhcase1TIKI                  Auto mapping hh case cho Tiki                   auto_test    20000          10000           999          #tiki
    automaphhcase1_songchet_sendo       Auto mapping hh case cho sendo                  auto_test    20000          10000           999          #sendo

Tạo mới hàng hoá thường trên KV case đồng bộ tồn kho và giá
    [Documentation]    note: CHỈ CHẠY 1 LẦN Ở shop mới chưa có sản phẩm, nếu đã có sản phẩm trên shop đó rồi TC sẽ fail vì không tạo đc hàng hoá
    [Tags]    Prepare    dev    live
    [Template]    Tạo hàng hoá KV trên trang Danh mục qua API
#   mã hh               tên sp                          nhóm                giá bán       giá vốn         tồn kho
    SP3534597           AUTOTLGBcase1                   auto_test           71000         0               200
    SP3534596           AUTOinventoryCase1              auto_test           99939         0               129
    SP909887672         AUTOinventoryCaseLazada         auto_test           314938        0               303
    SP909887671         AUTOTLGBcaseLazada              auto_test           131000        0               220
    SP909887675         AUTOinventoryCaseSendo          auto_test           250000        0               250
    SP909887676         AUTOTLGBcaseSendo               auto_test           250000        0               260
    SP909887673         AUTOinventoryCaseTiki           auto_test           249953        0               282
    SP909887674         AUTOTLGBcaseTiki                auto_test           297000        0               550

Tạo mới hàng hoá imei trên KV case tạo đơn hàng và hoá đơn
    [Documentation]    note: CHỈ CHẠY 1 LẦN Ở shop mới chưa có sản phẩm, nếu đã có sản phẩm trên shop đó rồi TC sẽ fail vì không tạo đc hàng hoá
    ...       do số lượng Imei cần tạo quá lớn, mà API nay chỉ tạo đc sản phẩm Imei mới với số lượng là 1, cần lên trên sàn nhập = tay
    [Tags]    Prepare    dev    live
    [Template]    create serial in dev env
#   Ma SP                 Ten sp                                           Nhom hang      Gia ban       Gia nhap    Serial     Total num
    hangimei4788          tạo đơn hàng imei auto case oder hoặc invoces    auto_test      25000         20000       LL0001     1    #SHOPEE
    shopeeImeiErorr478    shopee tạo đơn đặt hàng lỗi với hàng Imei        auto_test      22000         18000       sjaoh      1

Tạo mới hàng hoá lodate trên KV case tạo đơn hàng và hoá đơn
    [Tags]    Prepare    dev    live
    [Template]    create serial in dev env
    lodateInvoices47884a    Auto lodate tạo hoá đơn lỗi 47891d       auto_test    8000     5000     10078    lo 1
    lodateCreateOder457     Tạo đơn hàng lodate shopee sản phẩm 1    auto_test    30000    20000    10000    LO 1    #SHOPEE

Tạo mới hàng hoá thường trên KV case tạo đơn hàng và hoá đơn
    [Tags]    Prepare    dev    live
    [Template]    Tạo hàng hoá KV trên trang Danh mục qua API
    #shopee
    oderInvoces47885           auto sp KV đồng bộ đơn hàng lỗi cho case oder invoce    auto_test    10000     5000     456562
    autoXNdonChuyenHoan123     tự động xác nhận đơn đã chuyển hoàn auto case 124       auto_test    10000     5000     456562
    taoDonHangShopee147        auto create_oder_shopee_case1 son moi                   auto_test    100000    80000    478521
    TP142                      Bộ Kem Chống Nắng Không Gây Nhờn Rít La                 auto_test    150000    100000   546647
    SPT002                     Auto oder erorr case nước hoa                           auto_test    100000    80000    548756

*** Keywords ***
create serial in live env
    [Arguments]    ${ui_product_code}    ${ten_sp}    ${ten_nhom}    ${gia_ban}    ${gia}    ${serialnums}    ${total_nums}
    ${get_product_id}    Add imei product thr API    ${ui_product_code}    ${ten_sp}    ${ten_nhom}    ${gia_ban}
    ${get_user_id}    Get User ID
    Import serial numbers    ${get_product_id}    ${ui_product_code}    ${serialnums}    ${total_nums}    ${get_user_id}

create serial in dev env
    [Arguments]    ${ui_product_code}    ${ten_sp}    ${ten_nhom}    ${gia_ban}    ${gia}    ${serialnums}    ${total_nums}
    ${get_product_id}    Add imei product thr API    ${ui_product_code}    ${ten_sp}    ${ten_nhom}    ${gia_ban}
    Import serial numbers in dev env    ${get_product_id}    ${gia}    ${serialnums}    ${total_nums}

create hh lodate
    [Arguments]    ${ui_product_code}    ${tensp}    ${tennhom}    ${giaban}    ${gianhap}    ${sum_soluong}    ${tenlo}
    ${get_product_id}    Add lodate product thr API    ${ui_product_code}    ${tensp}    ${tennhom}    ${giaban}
    ${get_user_id}    Get User ID
    ${date}    Get Current Date
    ${hsd}=    Add Time To Date    ${date}    30 days
    import Lot for prd    ${get_product_id}    ${sum_soluong}    ${tenlo}    ${hsd}    ${gianhap}    ${get_user_id}