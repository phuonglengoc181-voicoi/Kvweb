*** Settings ***
Resource    ../../Common/Lib/import.robot
Resource    ../Retail/theme.robot
Resource    ../Retail/kvpos.robot
*** Variables ***
${button_pb_thuong_hieu_back}           //*[text()='Thương hiệu']/preceding-sibling::button
${button_back_chon_bo_cuc}              //*[text()='Chọn bố cục']/preceding-sibling::button
${button_luu_nhap}                      //*[text()='Lưu nháp']/parent::button
${toggle_bat_tat_logo_thuong_hieu}      //input[contains(@class,"PrivateSwitchBase-input")]/parent::span/parent::span
${popup_huy_chinh_sua}                  //*[text()='Hủy chỉnh sửa']
${button_dong}                          //button[text()='Đóng']
${button_xac_nhan_huy}                  //button[text()='Xác nhận hủy']
${checkbox_hien_thi_mo_ta_dich_vu}      //*[text()='Hiển thị mô tả dịch vụ']/preceding-sibling::span/input
${button_bat_noi_dung}                  //*[text()='Bật nội dung']
${button_chon_anh_1}                    (//button[text()='Chọn ảnh'])[1]
*** Keywords ***
Click button back logo thương hiệu
    wait element and click    ${button_pb_thuong_hieu_back}

Chờ trang page-builder logo thương hiệu nhận data trả về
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

Click Toggle bật/tắt logo thương hiệu
    wait element and click    ${toggle_bat_tat_logo_thuong_hieu}

Kiểm tra toggle thương hiệu đang tắt và click button bật nội dung
    sleep    3s
    ${check}    run keyword and return status    page should contain element    ${button_bat_noi_dung}
    run keyword if    ${check}    wait element and click    ${button_bat_noi_dung}
    run keyword if   '${check}'=='False'    Click Toggle bật/tắt logo thương hiệu
    run keyword if   '${check}'=='False'    wait element and click    ${button_bat_noi_dung}