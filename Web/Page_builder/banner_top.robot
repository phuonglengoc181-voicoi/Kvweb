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
${button_dong}                          //button[text()='Đóng']
${button_thay_doi_bo_cuc_hien_thi}      //button[text()='Thay đổi']
${button_doi_mau_nen}                   (//button[text()='Đổi màu'])[1]
${button_doi_mau_van_ban}               (//button[text()='Đổi màu'])[last()]
${bo_cuc_banner_hinh_ảnh}               //*[text()='Banner hình ảnh']
${bo_cuc_banner_van_ban}                //*[text()='Banner văn bản']
${button_luu_nhap}                      //*[text()='Lưu nháp']/parent::button
${button_bat_noi_dung}                  //button[text()='Bật nội dung']
${toast_luu_nhap_thanh_cong}            //p[text()='Lưu nháp thành công']
${section_banner_top}                   //div[@id='section-banner-top']
${checkbox_chay_slide_checked}          //p[text()='Chạy slide']/preceding-sibling::span/input[@checked]
${checkbox_chay_slide}                  //p[text()='Chạy slide']/preceding-sibling::span/input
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
    wait element and click    ${button_doi_mau_nen}

Click button lưu
    wait element and click    ${button_luu_nhap}
    element should be visible    ${toast_luu_nhap_thanh_cong}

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