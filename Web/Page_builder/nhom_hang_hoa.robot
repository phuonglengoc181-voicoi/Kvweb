*** Settings ***
Resource    ../../Common/Lib/import.robot
Resource    ../Retail/theme.robot
Resource    ../Retail/kvpos.robot
*** Variables ***
${button_pb_nhom_hang_hoa_back}                 //*[text()='Nhóm hàng hoá']/preceding-sibling::button
${button_luu_nhap}                              //*[text()='Lưu nháp']/parent::button
${tooltip_bat_noi_dung_nhom_hang_hoa}           //p[text()='Nhóm hàng hóa']/parent::span/parent::div/parent::div/following-sibling::div/div[@aria-label="Bật nội dung"]
${toggle_bat_tat_nhom_hang_hoa}                 //p[text()='Nhóm hàng hóa']/parent::span/parent::div/parent::div/following-sibling::div
${toggle_nhom_hang_hoa_in_menu}                 //p[text()='Nhóm hàng hoá']/parent::div/following-sibling::span
${toast_thao_tac_thanh_cong}                    //p[text()='Thao tác thành công']
${button_bat_noi_dung}                          //*[text()='Bật nội dung']
${button_thiet_lap_nhom_hang_hoa}               //button[text()=' Thiết lập nhóm hàng hoá']
${dropdown_button_chon_mau_nen}                 //p[text()='Màu nền']/following-sibling::div//button
${button_chon_mau}                              //p[text()='Màu nền']/parent::div/following-sibling::div//button
${background_color}                             //div[@class="rcp-saturation"]
${mau_nen_banner_chinh}                         //p[text()='Màu nền']/parent::div/following-sibling::div//button/parent::div/preceding-sibling::div
*** Keywords ***
Click button back nhóm hàng hóa
    wait element and click    ${button_pb_nhom_hang_hoa_back}

Click button lưu nháp
    wait element and click    ${button_luu_nhap}

Click toggle bật/tắt nhóm hàng hóa tại màn hình cài đặt nội dung page builder
    mouse over                      ${toggle_bat_tat_nhom_hang_hoa}
    sleep                           0.5s
    wait element and click          ${toggle_bat_tat_nhom_hang_hoa}

Click button thiết lập nhóm hàng hóa
    wait element and click          ${button_thiet_lap_nhom_hang_hoa}

Bật nhóm hàng hóa tại màn hình cài đặt nội dung page builder
    ${check}    run keyword and return status    page should contain element    ${tooltip_bat_noi_dung_nhom_hang_hoa}
    run keyword if    ${check}    Click toggle bật tắt nhóm hàng hóa và kiểm tra toast xác nhận thao tác thành công

Click toggle bật tắt nhóm hàng hóa và kiểm tra toast xác nhận thao tác thành công
    mouse over    ${toggle_bat_tat_nhom_hang_hoa}
    wait element and click    ${toggle_bat_tat_nhom_hang_hoa}
    wait until element is visible    ${toast_thao_tac_thanh_cong}

Tắt nhóm hàng hóa tại màn hình cài đặt nội dung page builder
    ${check}    run keyword and return status    page should not contain element    ${tooltip_bat_noi_dung_nhom_hang_hoa}
    run keyword if    ${check}      Click toggle bật tắt nhóm hàng hóa và kiểm tra toast xác nhận thao tác thành công

Click Toggle bật/tắt nhóm hàng hóa trong màn hình menu nhóm hàng hóa
    wait element and click    ${toggle_nhom_hang_hoa_in_menu}

Bật nhóm hàng hóa trong màn hình menu nhóm hàng hóa
    ${check}    run keyword and return status    page should contain element    ${button_bat_noi_dung}
    run keyword if    ${check}    wait element and click    ${button_bat_noi_dung}

Tắt nhóm hàng hóa trong màn hình menu nhóm hàng hóa
    ${check}    run keyword and return status    page should not contain element    ${button_bat_noi_dung}
    run keyword if    ${check}    Click Toggle bật/tắt nhóm hàng hóa trong màn hình menu nhóm hàng hóa

Đổi màu nền banner chính
    ${value}    Get CSS Property Value      ${button_chon_mau}    visibility
    run keyword if    '${value}'=='hidden'    wait element and click    ${dropdown_button_chon_mau_nen}
    wait element and click    ${button_chon_mau}
    ${x}    Evaluate    random.sample(range(10, 30), 1)    random
    ${y}    Evaluate    random.sample(range(10, 30), 1)    random
    click element at coordinates    ${background_color}    ${x}[0]    ${y}[0]
    ${background_color_nhom_hang_hoa_pb}    Get CSS Property Value       ${mau_nen_banner_chinh}       background-color
    Press Keys    None   ESC
    set test variable    ${background_color_nhom_hang_hoa_pb}    ${background_color_nhom_hang_hoa_pb}