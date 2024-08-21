*** Settings ***
Resource    ../../Common/Lib/import.robot
Resource    ../Retail/theme.robot
Resource    ../Retail/kvpos.robot
*** Variables ***
${button_pb_subbanner_back}             //*[text()='Banner phụ']/preceding-sibling::button
${toggle_pb_subbanner_display}          //*[text()='Banner phụ']/parent::div/following-sibling::span
${button_xac_nhan_huy}                  //button[text()='Xác nhận hủy']
${title_popup_huy_chinh_sua}            //p[text()='Hủy chỉnh sửa']
${button_dong}                          //button[text()='Đóng']
${button_thay_doi_bo_cuc_hien_thi}      //button[text()='Thay đổi']
${button_luu_nhap}                      //*[text()='Lưu nháp']/parent::button
${button_bat_noi_dung}                  //button[text()='Bật nội dung']
${banner_phu_kieu_1}                    //*[text()='Banner phụ kiểu 1']
${banner_phu_kieu_2}                    //*[text()='Banner phụ kiểu 2']
${banner_phu_kieu_3}                    //*[text()='Banner phụ kiểu 3']
${button_back_chon_bo_cuc}              //*[text()='Chọn bố cục']/preceding-sibling::button
${button_chon_anh_1_banner_4/4}         //*[text()='Ảnh 1']/parent::div/following-sibling::div//button[text()='Chọn ảnh']
${banner_phu_kieu_1_checked}            //*[text()='Banner phụ kiểu 1']/parent::div/following-sibling::div//input[@checked]
${toggle_bat_tat_dich_vu}               //input[contains(@class,"PrivateSwitchBase-input")]
${button_chon_mau_nen}                  //p[text()='Màu nền']/following-sibling::div//button
${background_color}                     //div[@class="rcp-saturation"]
${mau_nen_banner_phu}                   //*[text()='Chọn màu']/parent::div/preceding-sibling::div
${button_chon_anh}                      (//button[text()='Chọn ảnh'])[1]
${dropdown_button_noi_dung_chinh_sua}   //div[@id="extra-banner-section"]/div/div/button
${tab_kho_anh_mau}                      //button[text()='Kho ảnh mẫu']
${anh_unsplash_1}                       (//div[contains(@id,'unsplash')]//img)[1]
${button_su_dung_anh}                   //button[text()='Sử dụng ảnh']
${title_popup_cat_anh}                  //*[text()='Cắt ảnh']
${button_luu}                           //*[text()='Lưu']
${button_huy}                           //*[text()='Hủy']
${anh_avar_introduction_1}              //img[@alt='Introduction 1']
${toast_luu_nhap_thanh_cong}            //p[text()='Lưu nháp thành công']
${button_luu_nhap}                      //*[text()='Lưu nháp']/parent::button
*** Keywords ***
Click button sub banner back
    wait element and click    ${button_pb_subbanner_back}

Click toggle sub banner display
    wait element and click    ${toggle_pb_subbanner_display}

Kiểm tra hiển thị popup hủy chỉnh sửa và click button xác nhận hủy
    wait until page contains element    ${title_popup_huy_chinh_sua}
    wait element and click              ${button_xac_nhan_huy}

Kiểm tra hiển thị popup hủy chỉnh sửa và click button đóng
    wait until page contains element    ${title_popup_huy_chinh_sua}
    wait element and click              ${button_dong}

Click button thay đổi bố cục hiển thị
    wait element and click    ${button_thay_doi_bo_cuc_hien_thi}

Chọn bố cục hiển thị là banner phụ kiểu 1
    run keyword and ignore error    Click button thay đổi bố cục hiển thị
    wait element and click    ${banner_phu_kieu_1}

Chọn bố cục hiển thị là banner phụ kiểu 2
    run keyword and ignore error    Click button thay đổi bố cục hiển thị
    wait element and click    ${banner_phu_kieu_2}

Chọn bố cục hiển thị là banner phụ kiểu 3
    run keyword and ignore error    Click button thay đổi bố cục hiển thị
    wait element and click    ${banner_phu_kieu_3}

Click button back chọn bố cục
    wait element and click    ${button_back_chon_bo_cuc}

Kiểm tra banner phụ đang tắt và click togger để tắt banner top
    ${check}    run keyword and return status    page should contain element    ${button_bat_noi_dung}
    run keyword if    '${check}'=='False'    Click toggle top banner display

Click button bật nội dung
    wait element and click    ${button_bat_noi_dung}

Click button chọn ảnh banner 4/4
    wait element and click    ${button_chon_anh_1_banner_4/4}

Chọn 1 bố cục khác với bố cục đang sử dụng
    ${check}    run keyword and return status     page should contain element      ${banner_phu_kieu_1_checked}
    run keyword if    ${check}    wait element and click    ${banner_phu_kieu_2}
    run keyword if    '${check}'=='False'    wait element and click    ${banner_phu_kieu_1}

Click button lưu nháp
    wait element and click    ${button_luu_nhap}

Kiểm tra banner phụ đang bật thì click togger để tắt banner phụ
    ${check}    run keyword and return status    page should contain element    ${button_bat_noi_dung}
    run keyword if    '${check}'=='False'    Click toggle sub banner display

Kiểm tra banner phụ đang tắt thì click togger để bật banner phụ
    ${check}    run keyword and return status    page should contain element    ${button_bat_noi_dung}
    run keyword if    '${check}'=='True'    Click toggle sub banner display

Đổi màu nền banner phụ
    wait element and click    ${button_chon_mau_nen}
    ${x}    Evaluate    random.sample(range(10, 30), 1)    random
    ${y}    Evaluate    random.sample(range(10, 30), 1)    random
    click element at coordinates    ${background_color}    ${x}[0]    ${y}[0]
    ${background_color_banner_top_pb}    Get CSS Property Value       ${mau_nen_banner_phu}       background-color
    Press Keys    None   ESC
    set test variable    ${background_color_banner_top_pb}    ${background_color_banner_top_pb}

Thay ảnh banner phụ
    ${value}    Get CSS Property Value      ${button_chon_anh}    visibility
    run keyword if    '${value}'=='hidden'    wait element and click    ${dropdown_button_noi_dung_chinh_sua}
    wait element and click    ${button_chon_anh}
    wait until element is visible    ${tab_kho_anh_mau}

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

Lấy link hình ảnh introduction 1 trong page builder
    ${link}     get element attribute    ${anh_avar_introduction_1}     src
    set test variable       ${link}      ${link}

Click button lưu
    wait element and click    ${button_luu_nhap}
    element should be visible    ${toast_luu_nhap_thanh_cong}