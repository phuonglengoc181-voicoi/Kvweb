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
${toggle_bat_tat_dich_vu}               //input[contains(@class,"PrivateSwitchBase-input")]/following-sibling::span[1]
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

Kiểm tra banner top đang tắt và click togger để tắt banner top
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

Kiểm tra toggle dịch vụ đang tắt và click button bật nội dung
    sleep    3s
    ${check}    run keyword and return status    page should contain element    ${button_bat_noi_dung}
    run keyword if    ${check}    wait element and click    ${button_bat_noi_dung}
    run keyword if   '${check}'=='False'    Click Toggle bật/tắt dịch vụ
    run keyword if   '${check}'=='False'    wait element and click    ${button_bat_noi_dung}

Click Toggle bật/tắt dịch vụ
    wait element and click    ${toggle_bat_tat_dich_vu}