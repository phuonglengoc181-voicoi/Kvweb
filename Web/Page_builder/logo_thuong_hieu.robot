*** Settings ***
Resource    ../../Common/Lib/import.robot
Resource    ../Retail/theme.robot
Resource    ../Retail/kvpos.robot
Resource    page_builder.robot
*** Variables ***
${button_pb_thuong_hieu_back}           //*[text()='Thương hiệu']/preceding-sibling::button
${button_back_chon_bo_cuc}              //*[text()='Chọn bố cục']/preceding-sibling::button
${toggle_bat_tat_logo_thuong_hieu}      //input[contains(@class,"PrivateSwitchBase-input")]/parent::span/parent::span
${popup_huy_chinh_sua}                  //*[text()='Hủy chỉnh sửa']
${button_dong}                          //button[text()='Đóng']
${button_xac_nhan_huy}                  //button[text()='Xác nhận hủy']
${checkbox_hien_thi_mo_ta_dich_vu}      //*[text()='Hiển thị mô tả dịch vụ']/preceding-sibling::span/input
${button_chon_anh_1}                    (//button[text()='Chọn ảnh'])[1]
${button_chon_mau_nen}                  //button[text()='Chọn màu']
${dropdown_button_mau_nen}              //p[text()='Màu nền']/following-sibling::div/button
${background_color}                     //div[@class="rcp-saturation"]
${mau_nen_logo_thuong_hieu}             //*[text()='Chọn màu']/parent::div/preceding-sibling::div
${button_chon_anh_brand_1}              (//button[text()='Chọn ảnh'])[1]
${dropdown_button_banner_brand_6/6}     //p[text()='Banner brand 6/6']/following-sibling::div/button
${tab_kho_anh_mau}                      //button[text()='Kho ảnh mẫu']
${anh_avar_banner_1}                    //p[contains(normalize-space(), 'Ảnh') and contains(normalize-space(), '1')]/following-sibling::div//img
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

Click Toggle bật/tắt logo thương hiệu
    wait element and click    ${toggle_bat_tat_logo_thuong_hieu}

Kiểm tra logo thương hiệu đang bật thì click togger để tắt logo thương hiệu
    ${check}    run keyword and return status    Element Should Be Visible    ${button_bat_noi_dung}
    run keyword if    '${check}'=='False'    Click Toggle bật/tắt logo thương hiệu

Kiểm tra logo thương hiệu đang tắt thì click togger để bật logo thương hiệu
    ${check}    run keyword and return status    Element Should Be Visible    ${button_bat_noi_dung}
    run keyword if    '${check}'=='True'    Click button bật nội dung

Thay ảnh 1 logo thương hiệu
    ${value}    Get CSS Property Value      ${button_chon_anh_1}    visibility
    run keyword if    '${value}'=='hidden'    wait element and click    ${dropdown_button_banner_brand_6/6}
    wait element and click    ${button_chon_anh_1}
    wait until element is visible    ${tab_kho_anh_mau}

Lấy link hình ảnh 1 của pattern logo thương hiệu trong page builder
    ${link}     get element attribute    ${anh_avar_banner_1}     src
    set test variable       ${link}      ${link}

