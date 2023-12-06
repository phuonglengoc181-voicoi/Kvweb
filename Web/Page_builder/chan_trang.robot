*** Settings ***
Resource    ../../Common/Lib/import.robot
Resource    ../Retail/theme.robot
Resource    ../Retail/kvpos.robot
Resource    ../../Web/Kiot_viet/thiet_lap_website.robot
*** Variables ***
${button_pb_chan_trang_back}            //*[text()='Chân trang']/preceding-sibling::button
${button_back_chon_bo_cuc}              //*[text()='Chọn bố cục']/preceding-sibling::button
${button_thay_doi_bo_cuc_hien_thi}      //button[text()='Thay đổi']
${button_luu_nhap}                      //*[text()='Lưu nháp']/parent::button
${toggle_bat_tat_logo_thuong_hieu}      //input[contains(@class,"PrivateSwitchBase-input")]/parent::span/parent::span
${popup_huy_chinh_sua}                  //*[text()='Hủy chỉnh sửa']
${button_dong}                          //button[text()='Đóng']
${button_xac_nhan_huy}                  //button[text()='Xác nhận hủy']
${checkbox_hien_thi_mo_ta_dich_vu}      //*[text()='Hiển thị mô tả dịch vụ']/preceding-sibling::span/input
${button_bat_noi_dung}                  //*[text()='Bật nội dung']
${button_chon_anh}                      //button[text()='Chọn ảnh']
${chan_trang_kieu_1}                    //*[text()='Chân trang kiểu 1']
${chan_trang_kieu_2}                    //*[text()='Chân trang kiểu 2']
${button_back_chon_bo_cuc}              //*[text()='Chọn bố cục']/preceding-sibling::button
${chan_trang_kieu_1_checked}            //*[text()='Chân trang kiểu 1']/parent::div/following-sibling::div//input[@checked]
${iframe_ban_quyen}                     //iframe[@id="content-blog_ifr"]
${input_textbox_ban_quyen}              //*[@class="mce-content-body "]/p
${button_mo_rong_ban_quyen}             //*[text()='Bản quyền']/following-sibling::button
*** Keywords ***
Click button back chân trang
    wait element and click    ${button_pb_chan_trang_back}

Chờ trang page-builder chân trang nhận data trả về
    sleep    3s

Click button đóng trong popup hủy chỉnh sửa
    ${check}  run keyword and return status    page should contain element    ${popup_huy_chinh_sua}
    run keyword if    ${check}    wait element and click    ${button_dong}

Click button xác nhận hủy trong popup hủy chỉnh sửa
    ${check}  run keyword and return status    page should contain element    ${popup_huy_chinh_sua}
    run keyword if    ${check}    wait element and click    ${button_xac_nhan_huy}

Click button chọn ảnh 1
    wait element and click    ${button_chon_anh_1}

Click button lưu nháp
    wait element and click    ${button_luu_nhap}

Click button thay đổi bố cục hiển thị
    wait element and click    ${button_thay_doi_bo_cuc_hien_thi}

Chọn bố cục hiển thị là chân trang kiểu 1
    run keyword and ignore error    Click button thay đổi bố cục hiển thị
    wait element and click     ${chan_trang_kieu_1}

Chọn bố cục hiển thị là chân trang kiểu 2
    run keyword and ignore error    Click button thay đổi bố cục hiển thị
    wait element and click     ${chan_trang_kieu_2}

Click button back chọn bố cục
    wait element and click    ${button_back_chon_bo_cuc}

Click button chọn ảnh
    wait element and click    ${button_chon_anh}

Chọn 1 bố cục khác với bố cục đang sử dụng
    ${check}    run keyword and return status     page should contain element      ${chan_trang_kieu_1_checked}
    run keyword if    ${check}    wait element and click    ${chan_trang_kieu_2}
    run keyword if    '${check}'=='False'    wait element and click    ${chan_trang_kieu_1}

Click input textbox bản quyền
    Kiểm tra textbox bản quyền đang ẩn và ấn button mở textbox bản quyền
    Select iframe       ${iframe_ban_quyen}
    wait element and click    ${input_textbox_ban_quyen}

Kiểm tra textbox bản quyền đang ẩn và ấn button mở textbox bản quyền
    ${check}    run keyword and return status    page should contain element    //div[contains(@class,'MuiCollapse-hidden')]
    run keyword if    '${check}'=='True'       wait element and click    ${button_mo_rong_ban_quyen}

