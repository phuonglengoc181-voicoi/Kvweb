*** Settings ***
Resource    ../../Common/Lib/import.robot
Resource    ../Retail/theme.robot
Resource    ../Retail/kvpos.robot
Resource    page_builder.robot
*** Variables ***
${button_pb_topbanner_back}             //*[text()='Banner top']/preceding-sibling::button
${toggle_pb_topbanner_display}          //*[text()='Banner top']/parent::div/following-sibling::span
${button_xac_nhan_huy}                  //button[text()='Xác nhận hủy']
${title_popup_huy_chinh_sua}            //p[text()='Hủy chỉnh sửa']
${title_bo_cuc_hien_thi}                //p[text()='Bố cục hiển thị']
${button_dong}                          //button[text()='Đóng']
${button_thay_doi_bo_cuc_hien_thi}      //button[text()='Thay đổi']
${bo_cuc_banner_hinh_ảnh}               //*[text()='Banner hình ảnh']
${bo_cuc_banner_van_ban}                //*[text()='Banner văn bản']
${button_luu_nhap}                      //*[text()='Lưu nháp']/parent::button
${button_bat_noi_dung}                  //button[text()='Bật nội dung']
${toast_luu_nhap_thanh_cong}            //p[text()='Lưu nháp thành công']
${section_banner_top}                   //div[@id='section-banner-top']
${checkbox_chay_slide_checked}          //p[text()='Chạy slide']/preceding-sibling::span/input[@checked]
${checkbox_chay_slide}                  //p[text()='Chạy slide']/preceding-sibling::span/input
${button_chon_mau_nen}                  //p[text()='Màu nền']/following-sibling::div//button
${button_chon_mau_van_ban}              //p[text()='Màu văn bản']/following-sibling::div//button
${background_color}                     //div[@class="rcp-saturation"]
${con_tro_chon_mau_background}          //div[@class='rcp-saturation-cursor']
${mau_nen_banner_top}                   //p[text()='Màu nền']/following-sibling::div/div[1]
${mau_van_ban}                          //p[text()='Màu văn bản']/following-sibling::div/div[1]

*** Keywords ***
Click button top banner back
    wait element and click    ${button_pb_topbanner_back}

Click toggle top banner display
    wait element and click    ${toggle_pb_topbanner_display}

Kiểm tra hiển thị popup hủy chỉnh sửa và click button xác nhận hủy
    wait until page contains element    ${title_popup_huy_chinh_sua}
    wait element and click              ${button_xac_nhan_huy}

Kiểm tra hiển thị popup hủy chỉnh sửa và click button đóng
    wait until page contains element    ${title_popup_huy_chinh_sua}
    wait element and click              ${button_dong}

Click button thay đổi bố cục hiển thị
    wait element and click    ${button_thay_doi_bo_cuc_hien_thi}

Chọn bố cục hiển thị là banner hình ảnh
    Click button thay đổi bố cục hiển thị
    wait element and click    ${bo_cuc_banner_hinh_ảnh}

Chọn bố cục hiển thị là banner văn bản
    Click button thay đổi bố cục hiển thị
    wait element and click    ${bo_cuc_banner_van_ban}

Click button đổi màu nền
    wait element and click    ${button_chon_mau_nen}

Click button đổi màu văn bản
    wait element and click    ${button_chon_mau_van_ban}

Click button lưu
    wait element and click    ${button_luu_nhap}
    element should be visible    ${toast_luu_nhap_thanh_cong}

Đổi màu nền banner top
    wait element and click    ${button_chon_mau_nen}
    ${x}    Evaluate    random.sample(range(10, 30), 1)    random
    ${y}    Evaluate    random.sample(range(10, 30), 1)    random
    click element at coordinates    ${background_color}    ${x}[0]    ${y}[0]
    click element using js    ${title_bo_cuc_hien_thi}
    ${background_color_banner_top_pb}    Get CSS Property Value       ${mau_nen_banner_top}       background-color
    set test variable    ${background_color_banner_top_pb}    ${background_color_banner_top_pb}

Kiểm tra banner top đang bật thì click togger để tắt banner top
    ${check}    run keyword and return status    page should contain element    ${button_bat_noi_dung}
    run keyword if    '${check}'=='False'    Click toggle top banner display

Kiểm tra banner top đang tắt thì click togger để bật banner top
    ${check}    run keyword and return status    page should contain element    ${button_bat_noi_dung}
    run keyword if    '${check}'=='True'    Click toggle top banner display

Click button bật nội dung
    wait element and click    ${button_bat_noi_dung}

Kiểm tra tính năng chạy slide đang bật
    ${check}    run keyword and return status    page should contain element    ${checkbox_chay_slide_checked}
    run keyword if    '${check}'=='False'    click element      ${checkbox_chay_slide}
    run keyword if    '${check}'=='False'    Click button áp dụng trong page builder