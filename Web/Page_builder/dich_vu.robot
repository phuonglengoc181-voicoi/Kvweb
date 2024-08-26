*** Settings ***
Resource    ../../Common/Lib/import.robot
Resource    ../Retail/theme.robot
Resource    ../Retail/kvpos.robot
*** Variables ***
${button_pb_dich_vu_back}                           //*[text()='Dịch vụ']/preceding-sibling::button
${button_back_chon_bo_cuc}                          //*[text()='Chọn bố cục']/preceding-sibling::button
${button_thay_doi_bo_cuc_hien_thi}                  //button[text()='Thay đổi']
${button_luu_nhap}                                  //*[text()='Lưu nháp']/parent::button
${toggle_bat_tat_dich_vu}                           //input[@name="serviceSettings.isActive"]
${popup_huy_chinh_sua}                              //*[text()='Hủy chỉnh sửa']
${button_dong}                                      //button[text()='Đóng']
${button_xac_nhan_huy}                              //button[text()='Xác nhận hủy']
${checkbox_hien_thi_mo_ta_dich_vu}                  //*[text()='Hiển thị mô tả dịch vụ']/preceding-sibling::span/input
${button_bat_noi_dung}                              //*[text()='Bật nội dung']
${dich_vu_kieu_1}                                   //p[text()='Dịch vụ kiểu 1']
${dich_vu_kieu_2}                                   //p[text()='Dịch vụ kiểu 2']
${checkbox_hien_thi_mo_ta_dich_vu_checked}          //p[text()='Hiển thị mô tả dịch vụ']/parent::div//input[@checked]
${input_textbox_mo_ta_dich_vu_1}                    //textarea[@name='serviceSettings.blocks.0.subTitle']
${input_textbox_tieu_de_dich_vu_1}                  //input[@name='serviceSettings.blocks.0.title']
${dropdown_dich_vu_1}                               //p[text()='Dịch vụ 1']/following-sibling::div//button
${button_chon_mau}                                  //p[text()='Màu nền']/parent::div/following-sibling::div//button
${dropdown_button_chon_mau_nen}                     //p[text()='Màu nền']/following-sibling::div//button
${background_color}                                 //div[@class="rcp-saturation"]
${mau_nen_pattern_gioi_thieu}                       //p[text()='Màu nền']/parent::div/following-sibling::div//button/parent::div/preceding-sibling::div

*** Keywords ***
Click button back dịch vụ
    wait element and click    ${button_pb_dich_vu_back}

Click button đóng trong popup hủy chỉnh sửa
    ${check}  run keyword and return status    page should contain element    ${popup_huy_chinh_sua}
    run keyword if    ${check}    wait element and click    ${button_dong}

Click button xác nhận hủy trong popup hủy chỉnh sửa
    ${check}  run keyword and return status    page should contain element    ${popup_huy_chinh_sua}
    run keyword if    ${check}    wait element and click    ${button_xac_nhan_huy}

Click button thay đổi bố cục hiển thị
    wait element and click    ${button_thay_doi_bo_cuc_hien_thi}

Click button lưu nháp
    wait element and click    ${button_luu_nhap}

Click Toggle bật/tắt dịch vụ
    click element    ${toggle_bat_tat_dich_vu}
    sleep    2s

Click checkbox hiển thị mô tả dịch vụ
    click element using js    ${checkbox_hien_thi_mo_ta_dich_vu}

Kiểm tra toggle dịch vụ đang tắt và click button bật nội dung
    sleep    3s
    ${check}    run keyword and return status    page should contain element    ${button_bat_noi_dung}
    run keyword if    ${check}    wait element and click    ${button_bat_noi_dung}
    run keyword if   '${check}'=='False'    Click Toggle bật/tắt dịch vụ
    run keyword if   '${check}'=='False'    wait element and click    ${button_bat_noi_dung}

Kiểm tra pattern dịch vụ đang bật thì click togger để tắt pattern dịch vụ
    ${check}    run keyword and return status    page should contain element    ${button_bat_noi_dung}
    run keyword if    '${check}'=='False'    Click Toggle bật/tắt dịch vụ

Kiểm tra pattern giới thiệu đang tắt thì click togger để bật pattern dịch vụ
    ${check}    run keyword and return status    page should contain element    ${button_bat_noi_dung}
    run keyword if    '${check}'=='True'    wait element and click    ${button_bat_noi_dung}

Chọn bố cục là pattern dịch vụ 1
    run keyword and ignore error    Click button thay đổi bố cục hiển thị
    wait element and click      ${dich_vu_kieu_1}

Chọn bố cục là pattern dịch vụ 2
    run keyword and ignore error    Click button thay đổi bố cục hiển thị
    wait element and click      ${dich_vu_kieu_2}

Tích chọn bật checkbox hiển thị mô tả dịch vụ
    ${check}    run keyword and return status    page should contain element    ${checkbox_hien_thi_mo_ta_dich_vu_checked}
    run keyword if    '${check}'=='False'       Click checkbox hiển thị mô tả dịch vụ

Bỏ tích chọn checkbox hiển thị mô tả dịch vụ
    ${check}    run keyword and return status    page should contain element    ${checkbox_hien_thi_mo_ta_dich_vu_checked}
    run keyword if    ${check}     Click element using JS    ${checkbox_hien_thi_mo_ta_dich_vu}

Sửa mô tả đầu tiên trong pattern dịch vụ
    [Arguments]    ${noi_dung}=random
    ${text}                  generate random string      20    [LETTERS][NUMBERS]
    ${noi_dung}    set variable if     '${noi_dung}'!='random'      ${noi_dung}     ${text}
    set test variable           ${mo_ta}     ${noi_dung}
    ${value}    Get CSS Property Value      ${input_textbox_mo_ta_dich_vu_1}          visibility
    run keyword if    '${value}'=='hidden'    wait element and click    ${dropdown_dich_vu_1}
    sleep    0.5s
    Press Keys      ${input_textbox_mo_ta_dich_vu_1}      CTRL+a
    sleep    0.5s
    press keys    None    BACKSPACE
    wait element and input text    ${input_textbox_mo_ta_dich_vu_1}    ${mo_ta}

Sửa tiêu đề đầu tiên trong pattern dịch vụ
    [Arguments]    ${noi_dung}=random
    ${text}                  generate random string      20    [LETTERS][NUMBERS]
    ${noi_dung}    set variable if     '${noi_dung}'!='random'      ${noi_dung}     ${text}
    set test variable           ${tieu_de}     ${noi_dung}
    ${value}    Get CSS Property Value      ${input_textbox_tieu_de_dich_vu_1}          visibility
    run keyword if    '${value}'=='hidden'    wait element and click    ${dropdown_dich_vu_1}
    sleep    0.5s
    Press Keys      ${input_textbox_tieu_de_dich_vu_1}      CTRL+a
    sleep    0.5s
    press keys    None    BACKSPACE
    wait element and input text    ${input_textbox_tieu_de_dich_vu_1}    ${tieu_de}

#Đổi màu nền pattern dịch vụ
#    ${value}    Get CSS Property Value      ${button_chon_mau}    visibility
#    run keyword if    '${value}'=='hidden'    wait element and click    ${dropdown_button_chon_mau_nen}
#    wait element and click    ${button_chon_mau}
#    ${x}    Evaluate    random.sample(range(10, 30), 1)    random
#    ${y}    Evaluate    random.sample(range(10, 30), 1)    random
#    click element at coordinates    ${background_color}    ${x}[0]    ${y}[0]
#    ${background_color_pb_dich_vu}    Get CSS Property Value       ${mau_nen_pattern_gioi_thieu}       background-color
#    ${background_color_pb_dich_vu}    replace string    ${background_color_pb_dich_vu}    rgba     rgb
#    ${background_color_pb_dich_vu}    replace string    ${background_color_pb_dich_vu}    , 1)     )
#    Press Keys    None   ESC
#    set test variable    ${background_color_pb_dich_vu}    ${background_color_pb_dich_vu}