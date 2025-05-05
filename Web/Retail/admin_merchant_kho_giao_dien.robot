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
    wait until element is visible           ${button_xem_thu}
    click element at coordinates    ${button_xem_thu}    10    10      #button này phải click bằng tọa độ chứ click bằng JS ko ra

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
    ...  ELSE IF    '${platform}'=='booking'    Kiểm tra các theme trên kho giao diện Salon hiển thị ở đúng ngành hàng
    ...  ELSE IF    '${platform}'=='hotel'      Kiểm tra các theme trên kho giao diện Hotel hiển thị ở đúng ngành hàng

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

Kiểm tra các theme trên kho giao diện Salon hiển thị ở đúng ngành hàng
    ${length}    get length    ${list_theme_spa_salon}
    FOR    ${i}    IN RANGE    ${length}
        page should contain element     //p[text()='Spa']/following-sibling::div//p[text()='${list_theme_spa_salon}[${i}]']
    END
    ${length}    get length    ${list_theme_nails_mi_salon}
    FOR    ${i}    IN RANGE    ${length}
        page should contain element     //p[text()='Nails-Mi']/following-sibling::div//p[text()='${list_theme_nails_mi_salon}[${i}]']
    END
    ${length}    get length    ${@{list_theme_hair_salon_salon}}
    FOR    ${i}    IN RANGE    ${length}
        page should contain element     //p[text()='Hair salon']/following-sibling::div//p[text()='${@{list_theme_hair_salon_salon}}[${i}]']
    END

Kiểm tra các theme trên kho giao diện Hotel hiển thị ở đúng ngành hàng
    ${length}    get length    ${list_theme_name_hotel}
    FOR    ${i}    IN RANGE    ${length}
        page should contain element     //p[text()='Hotel']/following-sibling::div//p[text()='${list_theme_spa_salon}[${i}]']
    END

Click xem chi tiết 1 theme bất kỳ trong kho giao diện
    ${list_theme_name}    run keyword if    '${platform}'=='retail'     set variable    ${list_theme_name_retail}
    ...  ELSE IF    '${platform}'=='booking'    set variable    ${list_theme_name_salon}
    ...  ELSE IF    '${platform}'=='hotel'      set variable    ${list_theme_name_hotel}
    ${length}    get length    ${list_theme_name}
    ${length}    evaluate    ${length}-1
    ${i}    Evaluate    random.sample(range(0, ${length}), 1)    random
    ${i}    set variable    ${i}[0]
    ${theme_name}    set variable    ${list_theme_name}[${i}]
    scroll element into view    //p[text()='${theme_name}']
    wait element and click      //p[text()='${theme_name}']
    [Return]    ${theme_name}

kiểm tra theme thuộc ngành hàng retail
    [Arguments]    ${theme_name}
    ${check}    run keyword and return status    list should contain value    ${list_theme_tap_hoa_retail}    ${theme_name}
    ${ten_nganh_hang}    set variable if    ${check}    tạp hóa
    Run Keyword If    '${ten_nganh_hang}' != 'None'    Return From Keyword      ${ten_nganh_hang}
    ${check}    run keyword if      '${check}'=='False'    run keyword and return status    list should contain value    ${list_theme_thoi_trang_retail}    ${theme_name}
    ${ten_nganh_hang}    set variable if    ${check}    thời trang
    Run Keyword If    '${ten_nganh_hang}' != 'None'    Return From Keyword      ${ten_nganh_hang}
    ${check}    run keyword if      '${check}'=='False'    run keyword and return status    list should contain value    ${list_theme_my_pham_retail}    ${theme_name}
    ${ten_nganh_hang}    set variable if    ${check}    mỹ phẩm
    Run Keyword If    '${ten_nganh_hang}' != 'None'    Return From Keyword      ${ten_nganh_hang}
    ${check}    run keyword if      '${check}'=='False'    run keyword and return status    list should contain value    ${list_theme_dien_may_retail}    ${theme_name}
    ${ten_nganh_hang}    set variable if    ${check}    điện máy
    Run Keyword If    '${ten_nganh_hang}' != 'None'    Return From Keyword      ${ten_nganh_hang}
    ${check}    run keyword if      '${check}'=='False'    run keyword and return status    list should contain value    ${list_theme_nha_thuoc_retail}    ${theme_name}
    ${ten_nganh_hang}    set variable if    ${check}    nhà thuốc
    Run Keyword If    '${ten_nganh_hang}' != 'None'    Return From Keyword      ${ten_nganh_hang}

kiểm tra theme thuộc ngành hàng hotel
    [Arguments]    ${theme_name}
    ${check}    run keyword and return status    list should contain value    @{list_theme_hotel_hotel}    ${theme_name}
    ${ten_nganh_hang}    set variable if    ${check}    Hotel
    Run Keyword If    '${ten_nganh_hang}' != 'None'    Return From Keyword      ${ten_nganh_hang}
    ${check}    run keyword and return status    list should contain value    @{list_theme_homestay_hotel}    ${theme_name}
    ${ten_nganh_hang}    set variable if    ${check}    Homestay
    Run Keyword If    '${ten_nganh_hang}' != 'None'    Return From Keyword      ${ten_nganh_hang}

kiểm tra theme thuộc ngành hàng salon
    [Arguments]    ${theme_name}
    ${check}    run keyword and return status    list should contain value    ${list_theme_spa_salon}    ${theme_name}
    ${ten_nganh_hang}    set variable if    ${check}    Spa
    Run Keyword If    '${ten_nganh_hang}' != 'None'    Return From Keyword      ${ten_nganh_hang}
    ${check}    run keyword and return status    list should contain value    ${list_theme_nails_mi_salon}    ${theme_name}
    ${ten_nganh_hang}    set variable if    ${check}    Nails-Mi
    Run Keyword If    '${ten_nganh_hang}' != 'None'    Return From Keyword      ${ten_nganh_hang}
    ${check}    run keyword and return status    list should contain value    ${list_theme_hair_salon_salon}    ${theme_name}
    ${ten_nganh_hang}    set variable if    ${check}    Hair salon
    Run Keyword If    '${ten_nganh_hang}' != 'None'    Return From Keyword      ${ten_nganh_hang}

Kiểm tra hiển thị đúng thông tin quảng cáo theme ở màn chi tiết theme trong chợ giao diện
    ${theme_name}    Click xem chi tiết 1 theme bất kỳ trong kho giao diện
    ${ten_nganh_hang}    run keyword if    '${platform}'=='retail'     kiểm tra theme thuộc ngành hàng retail    ${theme_name}
    ...  ELSE IF    '${platform}'=='booking'    kiểm tra theme thuộc ngành hàng salon   ${theme_name}
    ...  ELSE IF    '${platform}'=='hotel'      kiểm tra theme thuộc ngành hàng hotel    ${theme_name}
    page should contain element    ${button_ap_dung_giao_dien}
    page should contain element    ${button_xem_thu}
    page should contain element    ${text_giao_dien_duoc_phat_trien_boi_kiotviet}
    page should contain element    ${title_cai_dat_nhanh}
    page should contain element    ${text_cac_buoc_cai_dat}
    page should contain element    ${title_toi_uu_hoa_hanh_trinh_mua_sam}
    page should contain element    ${text_mua_ban_sp_duoc_toi_uu_hoa}
    page should contain element    ${title_toc_do_tai_trang_cao}
    page should contain element    ${text_toc_do_tai_trang}
    page should contain element    ${title_thiet_ke_trai_nghiem_tot}
    page should contain element    ${text_thiet_ke_trai_nghiem_tot}
    page should contain element    ${title_gia_tang_chuyen_doi}
    page should contain element    ${text_gia_tang_chuyen_doi}
    page should contain element    ${button_tong_dai_cshk}
    run keyword if    '${platform}'=='retail'     Kiểm tra hiển thị đúng thông tin chi tiết ngành hàng phù hợp với theme Retail    ${ten_nganh_hang}
    ...  ELSE IF    '${platform}'=='booking'    Kiểm tra hiển thị đúng thông tin chi tiết ngành hàng phù hợp với theme Salon   ${ten_nganh_hang}
    ...  ELSE IF    '${platform}'=='hotel'      Kiểm tra hiển thị đúng thông tin chi tiết ngành hàng phù hợp với theme Hotel    ${ten_nganh_hang}

Kiểm tra hiển thị đúng thông tin chi tiết ngành hàng phù hợp với theme Retail
    [Arguments]    ${ten_nganh_hang}
    run keyword if      '${ten_nganh_hang}'=='điện máy'      page should contain element    ${text_giao_dien...dien_tu_dien_may}
    run keyword if      '${ten_nganh_hang}'=='điện máy'      page should contain element    ${chu_de_dien_tu_dien_may}
    run keyword if      '${ten_nganh_hang}'=='điện máy'      page should contain element    ${title_phu_hop_nganh_dien_may}
    run keyword if      '${ten_nganh_hang}'=='điện máy'      page should contain element    ${text_phu_hop_nganh_dien_may}
    run keyword if      '${ten_nganh_hang}'=='tạp hóa'       page should contain element    ${text_giao_dien...tap_hoa}
    run keyword if      '${ten_nganh_hang}'=='tạp hóa'       page should contain element    ${chu_de_tap_hoa}
    run keyword if      '${ten_nganh_hang}'=='tạp hóa'       page should contain element    ${title_phu_hop_nganh_tap_hoa}
    run keyword if      '${ten_nganh_hang}'=='tạp hóa'       page should contain element    ${text_phu_hop_nganh_tap_hoa}
    run keyword if      '${ten_nganh_hang}'=='thời trang'    page should contain element    ${text_giao_dien...thoi_trang}
    run keyword if      '${ten_nganh_hang}'=='thời trang'    page should contain element    ${chu_de_thoi_trang}
    run keyword if      '${ten_nganh_hang}'=='thời trang'    page should contain element    ${title_phu_hop_nganh_thoi_trang}
    run keyword if      '${ten_nganh_hang}'=='thời trang'    page should contain element    ${text_phu_hop_nganh_thoi_trang}
    run keyword if      '${ten_nganh_hang}'=='mỹ phẩm'       page should contain element    ${text_giao_dien...my_pham}
    run keyword if      '${ten_nganh_hang}'=='mỹ phẩm'       page should contain element    ${chu_de_my_pham}
    run keyword if      '${ten_nganh_hang}'=='mỹ phẩm'       page should contain element    ${title_phu_hop_nganh_my_pham}
    run keyword if      '${ten_nganh_hang}'=='mỹ phẩm'       page should contain element    ${text_phu_hop_nganh_my_pham}
    run keyword if      '${ten_nganh_hang}'=='nhà thuốc'     page should contain element    ${chu_de_nha_thuoc}

Kiểm tra hiển thị đúng thông tin chi tiết ngành hàng phù hợp với theme Hotel
    [Arguments]    ${ten_nganh_hang}
    run keyword if      '${ten_nganh_hang}'=='Hotel'      page should contain element    ${text_giao_dien...Hotel}
    run keyword if      '${ten_nganh_hang}'=='Hotel'      page should contain element    ${chu_de_Hotel}
    run keyword if      '${ten_nganh_hang}'=='Hotel'      page should contain element    ${title_phu_hop_nganh_Hotel}
    run keyword if      '${ten_nganh_hang}'=='Hotel'      page should contain element    ${text_phu_hop_nganh_Hotel}
    run keyword if      '${ten_nganh_hang}'=='Homestay'   page should contain element    ${text_giao_dien...Homestay}
    run keyword if      '${ten_nganh_hang}'=='Homestay'   page should contain element    ${chu_de_Homestay}
    run keyword if      '${ten_nganh_hang}'=='Homestay'   page should contain element    ${title_phu_hop_nganh_Homestay}
    run keyword if      '${ten_nganh_hang}'=='Homestay'   page should contain element    ${text_phu_hop_nganh_Homestay}


Kiểm tra hiển thị đúng thông tin chi tiết ngành hàng phù hợp với theme Salon
    [Arguments]    ${ten_nganh_hang}
    run keyword if      '${ten_nganh_hang}'=='Spa'          page should contain element    ${text_giao_dien...Spa}
    run keyword if      '${ten_nganh_hang}'=='Spa'          page should contain element    ${chu_de_Spa}
    run keyword if      '${ten_nganh_hang}'=='Spa'          page should contain element    ${title_phu_hop_nganh_Spa}
    run keyword if      '${ten_nganh_hang}'=='Spa'          page should contain element    ${text_phu_hop_nganh_Spa}
    run keyword if      '${ten_nganh_hang}'=='Hair salon'   page should contain element    ${text_giao_dien...Hair_Salon}
    run keyword if      '${ten_nganh_hang}'=='Hair salon'   page should contain element    ${chu_de_Hair_Salon}
    run keyword if      '${ten_nganh_hang}'=='Hair salon'   page should contain element    ${title_phu_hop_nganh_Hair_Salon}
    run keyword if      '${ten_nganh_hang}'=='Hair salon'   page should contain element    ${text_phu_hop_nganh_Hair_Salon}
    run keyword if      '${ten_nganh_hang}'=='Nails-Mi'     page should contain element    ${text_giao_dien...Nails_Mi}
    run keyword if      '${ten_nganh_hang}'=='Nails-Mi'     page should contain element    ${chu_de_Nails_Mi}
    run keyword if      '${ten_nganh_hang}'=='Nails-Mi'     page should contain element    ${title_phu_hop_nganh_Nails_Mi}
    run keyword if      '${ten_nganh_hang}'=='Nails-Mi'     page should contain element    ${text_phu_hop_nganh_Nails_Mi}


*** Variables ***
#theme Retail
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
#theme Hotel
@{list_theme_name_hotel}       Sun Pacific       The AURA Hotel     Desert Co       JALCY Hotel         The Filmore Hotel
...    Soho Homestay    Rosehouse       Nghỉ dưỡng Homestay     Emai resort
@{list_theme_hotel_hotel}       Sun Pacific       The AURA Hotel     Desert Co       JALCY Hotel         The Filmore Hotel
@{list_theme_homestay_hotel}    Soho Homestay    Rosehouse       Nghỉ dưỡng Homestay     Emai resort
#theme Salon
@{list_theme_name_salon}       Sofia Spa       Xinh Spa         Spa Khai Tâm        Wellness Spa        Cream Spa       Renata Spa      30’Luxcut       Nails-Mi
@{list_theme_spa_salon}       Sofia Spa       Xinh Spa         Spa Khai Tâm        Wellness Spa        Cream Spa       Renata Spa
@{list_theme_nails_mi_salon}        Nails-Mi
@{list_theme_hair_salon_salon}          30’Luxcut
${button_xem_thu}                                   //button[text()='Xem thử']
${menu_giao_dien_cua_hang}                          //*[text()="QUẢN LÝ CỬA HÀNG"]/following-sibling::div[1]//*[text()="Giao diện cửa hàng"]
${button_xem_thu_dau_tien}                          (//button[text()="Xem thử"])[1]
${theme_chua_ap_dung_dau_tien}                      (//button[text()="Xem thử"])[1]/parent::*/preceding-sibling::*
${theme_dau_tien_trong_cho_giao_dien}               (//*[@alt="theme item"])[1]
${button_ap_dung_giao_dien}                         //button[text()="Áp dụng giao diện"]
${breadcrum_cho_giao_dien}                          //a[text()="kho giao diện"]
${theme_dang_ap_dung}                               (//button[text()="Đang áp dụng"])[1]/parent::*/preceding-sibling::*
${button_chinh_sua_giao_dien}                       //button[text()="Chỉnh sửa giao diện"]
${button_preview_may_tinh}                          //button[text()="Máy tính"]
${button_preview_dien_thoai}                        //button[text()="Máy tính"]
${button_kham_pha_them}                             //button[text()="Khám phá thêm"]
${button_dang_ap_dung}                              //button[text()="Đang áp dụng"]
${text_thong_tin_chi_tiet}                          //p[text()="Thông tin chi tiết"]
${button_tuy_chinh_giao_dien}                       //button[text()="Tùy chỉnh giao diện"]
${button_danh_muc_san_pham}                         //*[text()="Danh mục sản phẩm"]
${popup_ap_dung_giao_dien_thanh_cong}               //p[text()="Áp dụng giao diện thành công"]

${text_giao_dien_duoc_phat_trien_boi_kiotviet}      //p[contains(text(),'Giao diện được phát triển bởi')]
${title_cai_dat_nhanh}                              //p[text()='Cài đặt nhanh']
${text_cac_buoc_cai_dat}                            //div[text()='Các bước cài đặt chủ đề là tối thiểu để cho phép khởi chạy nhanh']
${title_toi_uu_hoa_hanh_trinh_mua_sam}              //p[text()='Tối ưu hóa hành trình mua sắm ']
${text_mua_ban_sp_duoc_toi_uu_hoa}                  //div[text()='Mua bán sản phẩm được tối ưu hóa và việc đảm bảo hiệu suất tải nhanh cùng sự duy trì ổn định là yếu tố quan trọng']
${title_toc_do_tai_trang_cao}                       //p[text()='Tốc độ tải trang cao']
${text_toc_do_tai_trang}                            //p[text()='Chúng tôi tin tốc độ tải trang không chỉ là điểm số mà còn là thời gian tải trang thực tế.']
${title_thiet_ke_trai_nghiem_tot}                   //p[text()='Thiết kế trải nghiệm tốt']
${text_thiet_ke_trai_nghiem_tot}                    //p[text()='Giao diện được thiết kế trải nghiệm trên di động mượt mà, tối ưu như trên máy tính, điện thoại']
${title_gia_tang_chuyen_doi}                        //p[text()='Gia tăng chuyển đổi']
${text_gia_tang_chuyen_doi}                         //p[text()='Hàng trăm tính năng hỗ trợ up/cross selling và kích thích khách hàng mua hàng hiệu quả']
${button_tong_dai_cshk}                             //button[text()='Tổng đài CSKH: 1900 6522']

#Retail
${text_giao_dien...dien_tu_dien_may}                //p[text()='Giao diện được thiết kế để phục vụ cho các trang web liên quan đến kinh doanh và bán lẻ các sản phẩm điện tử và điện máy.']
${chu_de_dien_tu_dien_may}                          //p[text()='Điện tử, điện máy']
${title_phu_hop_nganh_dien_may}                     //p[text()='Phù hợp ngành điện máy']
${text_phu_hop_nganh_dien_may}                      //div[text()='Giúp cho các chủ trang web bán hàng điện máy và điện tử có thể tiếp cận khách hàng một cách dễ dàng và nhanh chóng, đồng thời tạo điều kiện thuận lợi cho khách hàng đặt hàng và mua sắm các sản phẩm điện máy trực tuyến.']

${text_giao_dien...tap_hoa}                         //p[text()='Giao diện được thiết kế để phục vụ cho các trang web liên quan đến tạp hóa, cửa hàng tạp hóa hoặc siêu thị mini.']
${chu_de_tap_hoa}                                   //p[text()='Tạp hóa']
${title_phu_hop_nganh_tap_hoa}                      //p[text()='Phù hợp ngành tạp hóa']
${text_phu_hop_nganh_tap_hoa}                       //div[text()='Giải pháp tiết kiệm thời gian và chi phí cho các cửa hàng tạp hóa muốn bán hàng trực tuyến một cách hiệu quả.']

${text_giao_dien...thoi_trang}                      //p[text()='Giao diện được thiết kế để phục vụ cho các trang web bán lẻ các sản phẩm thời trang và phụ kiện.']
${chu_de_thoi_trang}                                //p[text()='Thời trang']
${title_phu_hop_nganh_thoi_trang}                   //p[text()='Phù hợp ngành thời trang']
${text_phu_hop_nganh_thoi_trang}                    //div[text()='Giúp cho các chủ trang web bán hàng thời trang và phụ kiện có thể tiếp cận khách hàng một cách dễ dàng và nhanh chóng, đồng thời tạo điều kiện thuận lợi cho khách hàng đặt hàng và mua sắm các sản phẩm thời trang và phụ kiện trực tuyến.']

${text_giao_dien...my_pham}                         //p[text()='Giao diện được thiết kế sẵn để sử dụng cho các trang web kinh doanh mỹ phẩm.']
${chu_de_my_pham}                                   //p[text()='Mỹ phẩm']
${title_phu_hop_nganh_my_pham}                      //p[text()='Phù hợp ngành mỹ phẩm']
${text_phu_hop_nganh_my_pham}                       //div[text()='Nhiều lựa chọn về màu sắc, phong cách thiết kế và cách hiển thị sản phẩm để phù hợp với nhu cầu của từng chủ doanh nghiệp. Một số theme được thiết kế đặc biệt cho các dòng sản phẩm mỹ phẩm nhất định như trang điểm, dưỡng da hay chăm sóc tóc.']

${chu_de_nha_thuoc}                                 //p[text()='Nhà Thuốc']

#Hotel
${text_giao_dien...Hotel}                           //p[text()='Giao diện được thiết kế để phục vụ cho các trang web liên quan đến kinh doanh dịch vụ hotel.']
${chu_de_Hotel}                                     //p[text()='Hotel']
${title_phu_hop_nganh_Hotel}                        //p[text()='Phù hợp ngành Hotel']
${text_phu_hop_nganh_Hotel}                         //div[text()='Tiếp cận khách hàng một cách dễ dàng và nhanh chóng, đặt hàng và mua sắm các dịch vụ trực tuyến.']

${text_giao_dien...Homestay}                        //p[text()='Giao diện được thiết kế để phục vụ cho các trang web liên quan đến kinh doanh dịch vụ hotel.']
${chu_de_Homestay}                                  //p[text()='Homestay']
${title_phu_hop_nganh_Homestay}                     //p[text()='Phù hợp ngành Hotel']
${text_phu_hop_nganh_Homestay}                      //div[text()='Tiếp cận khách hàng một cách dễ dàng và nhanh chóng, đặt hàng và mua sắm các dịch vụ trực tuyến.']

#Salon
${text_giao_dien...Spa}                             //p[text()='Giao diện được thiết kế để phục vụ cho các trang web liên quan đến kinh doanh dịch vụ Spa.']
${chu_de_Spa}                                       //p[text()='Spa']
${title_phu_hop_nganh_Spa}                          //p[text()='Phù hợp ngành Spa']
${text_phu_hop_nganh_Spa}                           //div[text()='Tiếp cận khách hàng một cách dễ dàng và nhanh chóng, đặt hàng và mua sắm các dịch vụ trực tuyến.']

${text_giao_dien...Hair_Salon}                      //p[text()='Giao diện được thiết kế để phục vụ cho các trang web liên quan đến kinh doanh dịch vụ Spa.']
${chu_de_Hair_Salon}                                //p[text()='Hair Salon']
${title_phu_hop_nganh_Hair_Salon}                   //p[text()='Phù hợp ngành Salon']
${text_phu_hop_nganh_Hair_Salon}                    //div[text()='Tiếp cận khách hàng một cách dễ dàng và nhanh chóng, đặt hàng và mua sắm các dịch vụ trực tuyến.']

${text_giao_dien...Nails_Mi}                        //p[text()='Giao diện được thiết kế để phục vụ cho các trang web liên quan đến kinh doanh dịch vụ Spa.']
${chu_de_Nails_Mi}                                  //p[text()='Nails-Mi']
${title_phu_hop_nganh_Nails_Mi}                     //p[text()='Phù hợp ngành Salon']
${text_phu_hop_nganh_Nails_Mi}                      //div[text()='Tiếp cận khách hàng một cách dễ dàng và nhanh chóng, đặt hàng và mua sắm các dịch vụ trực tuyến.']