*** Settings ***
Resource    ../../Common/Lib/import.robot
Resource    ../Retail/theme.robot
Resource    ../Retail/kvpos.robot
Resource    page_builder.robot
*** Variables ***
${toggle_pb_subbanner_display}          //*[text()='Banner phụ']/parent::div/following-sibling::span
${button_xac_nhan_huy}                  //button[text()='Xác nhận hủy']
${title_popup_huy_chinh_sua}            //p[text()='Hủy chỉnh sửa']
${button_dong}                          //button[text()='Đóng']
${button_thay_doi_bo_cuc_hien_thi}      //button[text()='Thay đổi']
${button_luu_nhap}                      //*[text()='Lưu nháp']/parent::button
${banner_phu_kieu_1}                    //*[text()='Sub banner style 1']
${banner_phu_kieu_1_hotel}              //*[text()='Banner phụ kiểu 1']
${banner_phu_kieu_2}                    //*[text()='Sub banner style 2']
${banner_phu_kieu_2_hotel}              //*[text()='Banner phụ kiểu 2']
${banner_phu_kieu_3}                    //*[text()='Sub banner style 3']
${banner_phu_kieu_3_hotel}              //*[text()='Banner phụ kiểu 3']
${banner_phu_kieu_4}                    //*[text()='Sub banner style 4']
${banner_phu_kieu_4_hotel}              //*[text()='Banner phụ kiểu 4']
${button_back_chon_bo_cuc}              //*[text()='Chọn bố cục']/preceding-sibling::button
${button_chon_anh_1_banner_4/4}         //*[text()='Ảnh 1']/parent::div/following-sibling::div//button[text()='Chọn ảnh']
${banner_phu_kieu_1_checked}            //*[text()='Sub banner style 1']/parent::div/following-sibling::div//input[@checked]
${toggle_bat_tat_dich_vu}               //input[contains(@class,"PrivateSwitchBase-input")]
${button_chon_anh}                      (//button[text()='Chọn ảnh'])[1]
${dropdown_button_noi_dung_chinh_sua}   //div[@id="extra-banner-section"]/div/div/button
${anh_avar_banner_phu_1}                //img[@alt="Banner phụ 1"]
${toast_luu_nhap_thanh_cong}            //p[text()='Lưu nháp thành công']
${tab_kho_anh_mau}                      //button[text()='Kho ảnh mẫu']
${button_pb_subbanner_back}             //*[text()='Banner phụ']/preceding-sibling::button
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
    run keyword if    '${platform}'=='hotel'    wait element and click     ${banner_phu_kieu_1_hotel}
...  ELSE    wait element and click    ${banner_phu_kieu_1}

Chọn bố cục hiển thị là banner phụ kiểu 2
    run keyword if    '${platform}'=='hotel'    wait element and click     ${banner_phu_kieu_2_hotel}
...  ELSE    wait element and click    ${banner_phu_kieu_2}

Chọn bố cục hiển thị là banner phụ kiểu 3
    run keyword if    '${platform}'=='hotel'    wait element and click     ${banner_phu_kieu_3_hotel}
...  ELSE    wait element and click    ${banner_phu_kieu_3}

Chọn bố cục hiển thị là banner phụ kiểu 4
    run keyword if    '${platform}'=='hotel'    wait element and click     ${banner_phu_kieu_4_hotel}
...  ELSE    wait element and click    ${banner_phu_kieu_4}

Click button back chọn bố cục
    wait element and click    ${button_back_chon_bo_cuc}

Kiểm tra banner phụ đang tắt và click togger để tắt banner top
    ${check}    run keyword and return status    Element Should Be Visible    ${button_bat_noi_dung}
    run keyword if    '${check}'=='False'    Click toggle top banner display

Click button chọn ảnh banner 4/4
    wait element and click    ${button_chon_anh_1_banner_4/4}

Chọn 1 bố cục khác với bố cục đang sử dụng
    ${check}    run keyword and return status     page should contain element      ${banner_phu_kieu_1_checked}
    run keyword if    ${check}    wait element and click    ${banner_phu_kieu_2}
    run keyword if    '${check}'=='False'    wait element and click    ${banner_phu_kieu_1}

Kiểm tra banner phụ đang bật thì click togger để tắt banner phụ
    ${check}    run keyword and return status    Element Should Be Visible    ${button_bat_noi_dung}
    run keyword if    '${check}'=='False'    Click toggle sub banner display

Kiểm tra banner phụ đang tắt thì click togger để bật banner phụ
    ${check}    run keyword and return status    Element Should Be Visible    ${button_bat_noi_dung}
    run keyword if    '${check}'=='True'    Click button bật nội dung

Thay ảnh banner phụ
    ${value}    Get CSS Property Value      ${button_chon_anh}    visibility
    run keyword if    '${value}'=='hidden'    wait element and click    ${dropdown_button_noi_dung_chinh_sua}
    wait element and click    ${button_chon_anh}
    wait until element is visible    ${tab_kho_anh_mau}

Lấy link hình ảnh banner phụ 1 trong page builder
    ${link}     get element attribute    ${anh_avar_banner_phu_1}     src
    set test variable       ${link}      ${link}

Click button lưu
    wait element and click    ${button_luu_nhap}
    element should be visible    ${toast_luu_nhap_thanh_cong}