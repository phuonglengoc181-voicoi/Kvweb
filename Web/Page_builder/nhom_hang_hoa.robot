*** Settings ***
Resource    ../../Common/Lib/import.robot
Resource    ../Retail/theme.robot
Resource    ../Retail/kvpos.robot
Resource    page_builder.robot
*** Variables ***
${parttern_nhom_hang_hoa_theme_on}              //div[contains(@data-section-name,'Catalog') and @data-section-active="true"]
${parttern_nhom_hang_hoa_theme_off}             //div[contains(@data-section-name,'Catalog') and @data-section-active="false"]
${button_pb_nhom_hang_hoa_back}                 //*[text()='Nhóm hàng hóa']/preceding-sibling::button
${button_luu_nhap}                              //*[text()='Lưu nháp']/parent::button
${toggle_bat_tat_nhom_hang_hoa}                 //p[text()='Nhóm hàng hóa']/parent::span/parent::div/parent::div/following-sibling::div
${toggle_nhom_hang_hoa_in_menu}                 //p[text()='Nhóm hàng hóa']/parent::div/following-sibling::span
${toast_thao_tac_thanh_cong}                    //p[text()='Thao tác thành công']
${button_bat_noi_dung}                          //*[text()='Bật nội dung']
${button_thiet_lap_nhom_hang_hoa}               //button[text()='Thiết lập nhóm hàng hóa']
${dropdown_button_chon_mau_nen}                 //p[text()='Màu nền']/following-sibling::div//button
${button_chon_mau}                              //p[text()='Màu nền']/parent::div/following-sibling::div//button
${background_color}                             //div[@class="rcp-saturation"]
${mau_nen_banner_chinh}                         //p[text()='Màu nền']/parent::div/following-sibling::div//button/parent::div/preceding-sibling::div
${button_chon_anh_nhom_hang_1}                  (//button[text()='Chọn ảnh'])[1]
${anh_avar_nhom_hang_1}                         (//button[text()='Chọn ảnh'])[1]/preceding-sibling::div/img
${dropdown_nhom_hang_hoa_1}                     (//div[@id="category-images"])[1]/div[1]//button
${tab_kho_anh_mau}                              //button[text()='Kho ảnh mẫu']
${anh_unsplash_1}                               (//div[contains(@id,'unsplash')]//img)[1]
${button_su_dung_anh}                           //button[text()='Sử dụng ảnh']
${title_popup_cat_anh}                          //*[text()='Cắt ảnh']
${button_luu}                                   //*[text()='Lưu']
${button_thay_doi_bo_cuc_hien_thi}              //button[text()='Thay đổi']
${button_bo_cuc_loai_1}                         //*[text()='Bố cục loại 1']
${button_bo_cuc_loai_2}                         //*[text()='Bố cục loại 2']
${nhom_hh_thu_2_trong_left_menu}                //*[text()='Danh sách nhóm hàng']/following-sibling::div[2]/div[2]
${button_chon_anh_trong_nhom_hh_thu_2}          //*[text()='Danh sách nhóm hàng']/following-sibling::div[2]/div[2]//button[text()='Chọn ảnh']

*** Keywords ***
Click button back nhóm hàng hóa
    wait element and click    ${button_pb_nhom_hang_hoa_back}

Click toggle bật/tắt nhóm hàng hóa tại màn hình cài đặt nội dung page builder
    mouse over                      ${toggle_bat_tat_nhom_hang_hoa}
    sleep                           0.5s
    wait element and click          ${toggle_bat_tat_nhom_hang_hoa}

Click button thiết lập nhóm hàng hóa
    wait element and click          ${button_thiet_lap_nhom_hang_hoa}

Bật nhóm hàng hóa tại màn hình cài đặt nội dung page builder
    select frame    ${iframe_pb_preview}
    ${check}    run keyword and return status    page should contain element    ${parttern_nhom_hang_hoa_theme_off}
    unselect frame
    run keyword if    ${check}    Click toggle bật tắt nhóm hàng hóa và kiểm tra toast xác nhận thao tác thành công

Click toggle bật tắt nhóm hàng hóa và kiểm tra toast xác nhận thao tác thành công
    mouse over    ${toggle_bat_tat_nhom_hang_hoa}
    wait element and click    ${toggle_bat_tat_nhom_hang_hoa}
    wait until element is visible    ${toast_thao_tac_thanh_cong}

Tắt nhóm hàng hóa tại màn hình cài đặt nội dung page builder
    select frame    ${iframe_pb_preview}
    ${check}    run keyword and return status    page should not contain element    ${parttern_nhom_hang_hoa_theme_on}
    unselect frame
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

Thay ảnh nhóm hàng hóa đầu tiên bằng ảnh trong kho ảnh mẫu
    ${value}    Get CSS Property Value      ${button_chon_anh_nhom_hang_1}    visibility
    run keyword if    '${value}'=='hidden'    wait element and click    ${dropdown_nhom_hang_hoa_1}
    wait element and click    ${button_chon_anh_nhom_hang_1}
    wait until element is visible    ${tab_kho_anh_mau}

Lấy link hình ảnh nhóm hàng hóa đầu tiên trong page builder
    ${link}     get element attribute    ${anh_avar_nhom_hang_1}     src
    set test variable       ${link}      ${link}

Click button thay đổi bố cục
    wait element and click    ${button_thay_doi_bo_cuc_hien_thi}

Kiểm tra hiển thị danh sách 2 kiểu bố cục
    wait until page contains element    ${button_bo_cuc_loai_1}
    wait until page contains element    ${button_bo_cuc_loai_2}

Click chọn bố cục nhóm hàng hóa loại 1
    wait element and click    ${button_bo_cuc_loai_1}

Click chọn bố cục nhóm hàng hóa loại 2
    wait element and click    ${button_bo_cuc_loai_2}

Click vào danh mục nhóm hàng hóa bất kỳ hiển thị ra button Chọn ảnh
    [Documentation]    click vào nhóm hh thứ 2 vì nhóm đầu tiên mặc định show button chọn ảnh
    ${property_value}    Get CSS Property Value    ${button_chon_anh_trong_nhom_hh_thu_2}    visibility
    should be equal   ${property_value}    hidden
    wait element and click    ${nhom_hh_thu_2_trong_left_menu}
    page should contain element    ${button_chon_anh_trong_nhom_hh_thu_2}
    ${property_value}    Get CSS Property Value    ${button_chon_anh_trong_nhom_hh_thu_2}    visibility
    should be equal   ${property_value}    visible

Click button chọn ảnh vừa hiển thị
    wait element and click    ${button_chon_anh_trong_nhom_hh_thu_2}