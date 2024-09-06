*** Settings ***
Resource    ../../Common/Lib/import.robot
Resource    ../Retail/theme.robot
Resource    ../Retail/kvpos.robot
Resource    ../../Api/api_merchants.robot

*** Variables ***
${title_chon_mau_sac_chu_de}                    //*[text()='Chọn màu sắc chủ đề:']
${mau_chu_de_dau_tien}                          //*[text()='Chọn màu sắc chủ đề:']/following-sibling::*[1]/div[1]
${button_xem_truoc}                             //button[text()='Xem trước']
${button_xuat_ban}                              //button[text()='Xuất bản']
${button_ap_dung}                               //button[text()='Áp dụng']
${button_tiep_tuc_chinh_sua}                    //button[text()='Tiếp tục chỉnh sửa']
${button_PC}                                    //button[text()='Áp dụng']/ancestor::div[3]/div[2]//button[1]
${button_mobile}                                //button[text()='Áp dụng']/ancestor::div[3]/div[2]//button[2]
${title_chinh_sua_giao_dien}                    //p[text()='Chỉnh sửa giao diện']
${popup_ap_dung_thanh_cong}                     //*[text()='Áp dụng thành công']
${link_xem_website}                             //*[text()='Áp dụng thành công']/parent::*/following-sibling::*//a[@href="${website}"]
${button_close_popup_ap_dung_thanh_cong}        //*[text()='Áp dụng thành công']/parent::div/preceding-sibling::div/button
${menu_banner_top}                              //*[text()='Banner top']
${menu_dau_trang}                               //*[text()='Đầu trang']
${menu_banner_chinh}                            //*[text()='Banner chính']
${menu_dich_vu}                                 //*[text()='Dịch vụ']
${menu_nhom_hang_hoa}                           //*[text()='Nhóm hàng hóa']
${menu_hang_hoa}                                //*[text()='Hàng hóa']
${menu_gioi_thieu}                              //*[text()='Giới thiệu']
${menu_banner_phu}                              //*[text()='Banner phụ']
${menu_logo_thuong_hieu}                        //*[text()='Logo thương hiệu']
${menu_thu_vien_anh}                            //*[text()='Thư viện ảnh']
${menu_danh_gia}                                //*[text()='Đánh giá']
${menu_chan_trang}                              //*[text()='Chân trang']
${iframe_pb_preview}                            //iframe[@id='frameEle']
${button_xem_website}                           //button[text()='Xem Website']
${tab_kho_anh_mau}                              //button[text()='Kho ảnh mẫu']
${anh_unsplash_1}                               (//div[contains(@id,'unsplash')]//img)[1]
${button_su_dung_anh}                           //button[text()='Sử dụng ảnh']
${title_popup_cat_anh}                          //*[text()='Cắt ảnh']
${button_luu}                                   //*[text()='Lưu']
${button_huy}                                   //*[text()='Hủy']
${background_color}                             //div[@class="rcp-saturation"]
${mau_nen}                                      //*[text()='Chọn màu']/parent::div/preceding-sibling::div
${button_chon_mau_nen}                          //button[text()='Chọn màu']
${dropdown_button_mau_nen}                      //p[text()='Màu nền']/following-sibling::div/button
${button_pb_topbanner_back}                     //*[text()='Banner top']/preceding-sibling::button
${button_pb_header_back}                        //*[text()='Đầu trang']/preceding-sibling::button
${button_pb_banner_chinh_back}                  //*[text()='Banner chính']/preceding-sibling::button
${button_pb_subbanner_back}                     //*[text()='Banner phụ']/preceding-sibling::button
${button_pb_chan_trang_back}                    //*[text()='Chân trang']/preceding-sibling::button
${button_pb_dich_vu_back}                       //*[text()='Dịch vụ']/preceding-sibling::button
${button_pb_introduction_back}                  //*[text()='Giới thiệu']/preceding-sibling::button
${button_pb_productlist_back}                   //*[text()='Hàng hoá']/preceding-sibling::button
${button_pb_thuong_hieu_back}                   //*[text()='Thương hiệu']/preceding-sibling::button
${button_pb_nhom_hang_hoa_back}                 //*[text()='Nhóm hàng hoá']/preceding-sibling::button
${button_luu_nhap}                              //*[text()='Lưu nháp']/parent::button
${toast_luu_nhap_thanh_cong}                    //p[text()='Lưu nháp thành công']
${button_back_chon_bo_cuc}                      //*[text()='Chọn bố cục']/preceding-sibling::button
${button_pb_thu_vien_anh_back}                  //*[text()='Thư viện ảnh']/preceding-sibling::button
${button_pb_danh_gia_back}                      //*[text()='Đánh giá']/preceding-sibling::button
*** Keywords ***
Đi đến page builder
    ${token}    remove string    ${bearertoken}    Bearer    ${SPACE}
    ${current_theme_id}    Get current theme id
    ${theme_code}    Get current theme code
    ${merchant_id}    Get merchant id
    ${branch_id_theme}    Get branch id theme
    Mở website    ${URL_ADMIN_MERCHANT}/preview-v2/${current_theme_id}?platform=${platform}&preview=false&id=${current_theme_id}&code_theme=${theme_code}&access_token=${token}&merchantId=${merchant_id}&branchId=${branch_id_theme}&is_sample=false    ${browser}
    FOR     ${i}    IN RANGE    ${retry}
        ${check}    run keyword and return status    wait until element is visible    ${menu_gioi_thieu}
        run keyword if    '${check}'=='False'    reload page
        exit for loop if    ${check}
    END

Click màu sắc chủ đề đầu tiên
    wait element and click    ${mau_chu_de_dau_tien}

Click button xem trước
    wait element and click    ${button_xem_truoc}

Click button xuất bản
    wait element and click    ${button_xuat_ban}

Click menu banner top
    wait element and click           ${menu_banner_top}
    wait until element is visible    ${button_pb_topbanner_back}        30s

Click menu đầu trang
    wait element and click           ${menu_dau_trang}
    wait until element is visible    ${button_pb_header_back}           30s

Click menu banner chính
    wait element and click           ${menu_banner_chinh}
    wait until element is visible    ${button_pb_banner_chinh_back}     30s

Click menu nhóm hàng hóa
    wait element and click           ${menu_nhom_hang_hoa}
    wait until element is visible    ${button_pb_nhom_hang_hoa_back}    30s

Click menu hàng hóa
    wait element and click           ${menu_hang_hoa}
    wait until element is visible    ${button_pb_productlist_back}      30s

Click menu giới thiệu
    wait element and click           ${menu_gioi_thieu}
    wait until element is visible    ${button_pb_introduction_back}     30s

Click menu dịch vụ
    wait element and click           ${menu_dich_vu}
    wait until element is visible    ${button_pb_dich_vu_back}          30s

Click menu banner phụ
    wait element and click           ${menu_banner_phu}
    wait until element is visible    ${button_pb_subbanner_back}        30s

Click menu logo thương hiệu
    wait element and click           ${menu_logo_thuong_hieu}
    wait until element is visible    ${button_pb_thuong_hieu_back}      30s

Click menu thư viện ảnh
    wait element and click           ${menu_thu_vien_anh}
    wait until element is visible    ${button_pb_thu_vien_anh_back}      30s

Click menu đánh giá
    wait element and click           ${menu_danh_gia}
    wait until element is visible    ${button_pb_danh_gia_back}      30s

Click menu chân trang
    wait element and click           ${menu_chan_trang}
    wait until element is visible    ${button_pb_chan_trang_back}       30s

Click button back trong phần chọn bố cục
    wait element and click    ${button_back_chon_bo_cuc}

Click button lưu nháp
    ${check}    run keyword and return status    wait element and click           ${button_luu_nhap}
    run keyword if    ${check}      wait until element is visible        ${toast_luu_nhap_thanh_cong}
    run keyword if    ${check}      wait until element is visible        ${title_chon_mau_sac_chu_de}

Click button áp dụng trong page builder
    sleep    0.5s
    click element using js    ${button_ap_dung}
    wait until page contains element    ${popup_ap_dung_thanh_cong}    15s
    wait until page finish loading

Click button xem website sau khi áp dụng thành công
    Wait Element And Click      ${button_xem_website}

Tắt popup áp dụng thành công
    Wait Element And Click      ${button_close_popup_ap_dung_thanh_cong}
    wait until element is not visible    ${popup_ap_dung_thanh_cong}

Kiểm tra đang ở giao diện Page Builder
    page should contain element    ${title_chinh_sua_giao_dien}
    page should contain element    ${button_xem_truoc}
    page should contain element    ${button_ap_dung}

Kiểm tra tính năng xem trước có hoạt động
    page should contain element     ${button_tiep_tuc_chinh_sua}
    page should not contain element    ${title_chinh_sua_giao_dien}

Kiểm tra tính năng button preview page builder giao diện PC
    unselect frame
    wait element and click    ${button_PC}
    select frame    ${iframe_pb_preview}
    ${width_pc}    Get CSS Property Value      ${header_pattern}      width
    should contain    ${width_pc}    1566px

Kiểm tra tính năng button preview page builder giao diện Mobile
    unselect frame
    wait element and click    ${button_mobile}
    select frame    ${iframe_pb_preview}
    ${width_mobile}    Get CSS Property Value      ${header_pattern}      width
    should contain    ${width_mobile}    424px

Chọn và sử dụng ảnh unsplash 1 trong kho ảnh mẫu
    wait element and click               ${tab_kho_anh_mau}
    wait element and click               ${anh_unsplash_1}
    wait until element is enabled        ${button_su_dung_anh}
    wait element and click               ${button_su_dung_anh}
    wait until element is visible        ${title_popup_cat_anh}
    sleep    5s
    wait element and click               ${button_luu}
    FOR    ${i}    IN RANGE    ${retry}
        ${check}    run keyword and return status    wait until element is not visible    ${title_popup_cat_anh}    30s
        exit for loop if    ${check}
        wait element and click    ${button_huy}
        wait element and click               ${anh_unsplash_1}
        wait element and click               ${button_su_dung_anh}
        wait element and click               ${button_luu}
    END

Đổi màu nền
    ${check}    run keyword and return status    page should contain element    ${dropdown_button_mau_nen}
    ${value}    run keyword if    '${check}'    Get CSS Property Value      ${button_chon_mau_nen}    visibility
    run keyword if    '${value}'=='hidden'    wait element and click    ${dropdown_button_mau_nen}
    wait element and click    ${button_chon_mau_nen}
    ${x}    Evaluate    random.sample(range(10, 30), 1)    random
    ${y}    Evaluate    random.sample(range(10, 30), 1)    random
    click element at coordinates    ${background_color}    ${x}[0]    ${y}[0]
    ${background_color_pb}    Get CSS Property Value       ${mau_nen}       background-color
    Press Keys    None   ESC
    set test variable    ${background_color_pb}    ${background_color_pb}