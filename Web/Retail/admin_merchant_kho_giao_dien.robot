*** Settings ***
Resource    ../../Common/Lib/import.robot
Resource    ../../Api/import_api.robot
*** Keywords ***
Click button xem thử đầu tiên trong kho giao diện
    wait element and click                  ${button_xem_thu_dau_tien}

Click theme đầu tiên trong kho giao diện
    wait element and click                  ${theme_dau_tien_trong_cho_giao_dien}

Click theme chưa áp dụng đầu tiên trong kho giao diện
    wait element and click                  ${theme_chua_ap_dung_dau_tien}

Click button xem thử
    wait element and click                  ${button_xem_thu}

Click button áp dụng giao diện
    wait element and click                  ${button_ap_dung_giao_dien}

Click link breadcrum kho giao diện
    wait element and click                  ${breadcrum_cho_giao_dien}

Click theme đang áp dụng
    wait element and click                  ${theme_dang_ap_dung}

Click button chỉnh sửa giao diện
    wait element and click                  ${button_chinh_sua_giao_dien}

Click button preview máy tính
    wait element and click                  ${button_preview_may_tinh}

Click button preview điện thoại
    wait element and click                  ${button_preview_dien_thoai}

Click button khám phá thêm
    wait element and click                  ${button_kham_pha_them}

Kiểm tra đúng luồng theme đã áp dụng
    page should contain element    ${button_dang_ap_dung}
    scroll element into view       ${theme_dang_ap_dung}
    wait element and click         ${theme_dang_ap_dung}
    wait until element is visible  ${text_thong_tin_chi_tiet}
    page should contain element    ${button_tuy_chinh_giao_dien}

Kiểm tra đúng luồng theme chưa áp dụng
    wait element and click         ${button_xem_thu_dau_tien}
    @{windows}                     get window handles
    switch window                  ${windows}[1]
    wait until page finish loading
    page should contain element    ${button_ap_dung_giao_dien}
#    page should contain element    ${button_may_tinh}
#    page should contain element    ${button_dien_thoai}
    ${check}    run keyword and return status    page should contain element       ${button_danh_muc_san_pham}
    run keyword if      '${check}'=='false'     wait until element is visible  ${button_danh_muc_san_pham}

Kiểm tra đúng luồng áp dụng giao diện
    wait element and click         ${button_ap_dung_giao_dien}
    wait until element is visible  ${popup_ap_dung_giao_dien_thanh_cong}

Kiểm tra hiển thị đủ theme trên kho giao diện
    ${list_theme_name}    run keyword if    '${platform}'=='retail'     set variable    ${list_theme_name_retail}
    ...  ELSE IF    '${platform}'=='booking'    set variable    ${list_theme_name_salon}
    ...  ELSE IF    '${platform}'=='hotel'      set variable    ${list_theme_name_hotel}
    ${length}    get length    ${list_theme_name}
    FOR    ${i}    IN RANGE    ${length}
        page should contain element     //p[text()='${list_theme_name}[${i}]']
    END

Kiểm tra các theme trên kho giao diện hiển thị ở đúng ngành hàng
    run keyword if    '${platform}'=='retail'     Kiểm tra các theme trên kho giao diện Retail hiển thị ở đúng ngành hàng
    ...  ELSE IF    '${platform}'=='booking'    set variable    ${list_theme_name_salon}
    ...  ELSE IF    '${platform}'=='hotel'      set variable    ${list_theme_name_hotel}

Kiểm tra các theme trên kho giao diện Retail hiển thị ở đúng ngành hàng
    ${length}    get length    ${list_theme_tap_hoa_retail}
    FOR    ${i}    IN RANGE    ${length}
        page should contain element     //p[text()='Tạp hoá']/following-sibling::div//p[text()='${list_theme_tap_hoa_retail}[${i}]']
    END
    ${length}    get length    ${list_theme_thoi_trang_retail}
    FOR    ${i}    IN RANGE    ${length}
        page should contain element     //p[text()='Thời trang']/following-sibling::div//p[text()='${list_theme_thoi_trang_retail}[${i}]']
    END
    ${length}    get length    ${list_theme_my_pham_retail}
    FOR    ${i}    IN RANGE    ${length}
        page should contain element     //p[text()='Mỹ phẩm']/following-sibling::div//p[text()='${list_theme_my_pham_retail}[${i}]']
    END
    ${length}    get length    ${list_theme_dien_may_retail}
    FOR    ${i}    IN RANGE    ${length}
        page should contain element     //p[text()='Điện máy']/following-sibling::div//p[text()='${list_theme_dien_may_retail}[${i}]']
    END
    ${length}    get length    ${list_theme_nha_thuoc_retail}
    FOR    ${i}    IN RANGE    ${length}
        page should contain element     //p[text()='Nhà thuốc']/following-sibling::div//p[text()='${list_theme_nha_thuoc_retail}[${i}]']
    END

*** Variables ***
@{list_theme_name_retail}      Tạp hóa Hoa Mai     Thực phẩm xanh    Tạp hóa Grown     Tạp hóa thiên nhiên    Tạp hóa MINIMARK    Trang sức KVJ    Men’s Underwear    Fashion-Street
...    PINEAPPLE MOON    Elessi.Kid    Young-Club     KV SPORT        Bikini sweet    Cửa hàng quần áo Beute    Cửa hàng thời trang Shin    Thời trang Shine
...    Thời trang D-Concept    The Faceshop    Beauty Cosmetic    PinkyCosmetic    Nature - Clean    Siêu thị mỹ phẩm Senko    Mỹ phẩm chính hãng Saki
...    Mỹ phẩm Delta    Mỹ phẩm Simpleaf    Bolt    Siêu thị điện máy Xanh    Điện máy Dunk    Điện máy Pro    Siêu thị điện máy FINTEX    BioPharma
@{list_theme_tap_hoa_retail}        Tạp hóa Hoa Mai     Thực phẩm xanh    Tạp hóa Grown     Tạp hóa thiên nhiên    Tạp hóa MINIMARK
@{list_theme_thoi_trang_retail}     Trang sức KVJ    Men’s Underwear    Fashion-Street
...    PINEAPPLE MOON    Elessi.Kid    Young-Club     KV SPORT        Bikini sweet    Cửa hàng quần áo Beute    Cửa hàng thời trang Shin    Thời trang Shine
...    Thời trang D-Concept
@{list_theme_my_pham_retail}        The Faceshop    Beauty Cosmetic    PinkyCosmetic    Nature - Clean    Siêu thị mỹ phẩm Senko    Mỹ phẩm chính hãng Saki
...    Mỹ phẩm Delta    Mỹ phẩm Simpleaf
@{list_theme_dien_may_retail}       Bolt    Siêu thị điện máy Xanh    Điện máy Dunk    Điện máy Pro    Siêu thị điện máy FINTEX
@{list_theme_nha_thuoc_retail}      BioPharma
@{list_theme_name_salon}       Sofia Spa       Xinh Spa         Spa Khai Tâm        Wellness Spa        Cream Spa       Renata Spa      30’Luxcut       Nails-Mi
@{list_theme_name_hotel}       Sun Pacific       The AURA Hotel     Desert Co       JALCY Hotel         The Filmore Hotel
${button_xem_thu}                           //button[text()="Xem thử"]
${menu_giao_dien_cua_hang}                  //*[text()="QUẢN LÝ CỬA HÀNG"]/following-sibling::div[1]//*[text()="Giao diện cửa hàng"]
${button_xem_thu_dau_tien}                  (//button[text()="Xem thử"])[1]
${theme_chua_ap_dung_dau_tien}              (//button[text()="Xem thử"])[1]/parent::*/preceding-sibling::*
${theme_dau_tien_trong_cho_giao_dien}       (//*[@alt="theme item"])[1]
${button_ap_dung_giao_dien}                 //button[text()="Áp dụng giao diện"]
${breadcrum_cho_giao_dien}                  //a[text()="kho giao diện"]
${theme_dang_ap_dung}                       (//button[text()="Đang áp dụng"])[1]/parent::*/preceding-sibling::*
${button_chinh_sua_giao_dien}               //button[text()="Chỉnh sửa giao diện"]
${button_preview_may_tinh}                  //button[text()="Máy tính"]
${button_preview_dien_thoai}                //button[text()="Máy tính"]
${button_kham_pha_them}                     //button[text()="Khám phá thêm"]
${button_dang_ap_dung}                      //button[text()="Đang áp dụng"]
${text_thong_tin_chi_tiet}                  //p[text()="Thông tin chi tiết"]
${button_tuy_chinh_giao_dien}               //button[text()="Tùy chỉnh giao diện"]
${button_danh_muc_san_pham}                 //*[text()="Danh mục sản phẩm"]
${popup_ap_dung_giao_dien_thanh_cong}       //p[text()="Áp dụng giao diện thành công"]