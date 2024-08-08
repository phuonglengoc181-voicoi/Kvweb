*** Settings ***
Resource    ../../Common/Lib/import.robot
Resource    ../Retail/theme.robot
Resource    ../Retail/kvpos.robot
*** Variables ***
${button_bat_noi_dung}                          //button[text()='Bật nội dung']
${toggle_pb_gioi_thieu_display}                 //*[text()='Giới thiệu']/parent::div/following-sibling::span
${button_thay_doi_pb_gioi_thieu}                //button[text()='Thay đổi']
${bo_cuc_loai_1}                                //p[text()='Bố cục loại 1']
${bo_cuc_loai_2}                                //p[text()='Bố cục loại 2']
${bo_cuc_loai_3}                                //p[text()='Bố cục loại 3']
${bo_cuc_loai_4}                                //p[text()='Bố cục loại 4']
${bo_cuc_loai_5}                                //p[text()='Bố cục loại 5']
${dropdown_button_chon_mau_nen}                 //p[text()='Màu nền']/following-sibling::div//button
${dropdown_button_mo_ta}                        //p[text()='Mô tả']/following-sibling::div//button
${dropdown_button_hinh_anh}                     //p[text()='Hình ảnh']/following-sibling::div//button
${button_chon_mau}                              //p[text()='Màu nền']/parent::div/following-sibling::div//button
${background_color}                             //div[@class="rcp-saturation"]
${mau_nen_pattern_gioi_thieu}                   //p[text()='Màu nền']/parent::div/following-sibling::div//button/parent::div/preceding-sibling::div
${input_textbox_tieu_de_gioi_thieu}             //input[@name='introductionSettings.title']
${input_textbox_mo_ta_gioi_thieu}               //textarea[@name='introductionSettings.description']
${button_chon_anh}                              (//button[text()='Chọn ảnh'])[1]
${tab_kho_anh_mau}                              //button[text()='Kho ảnh mẫu']
${anh_unsplash_1}                               (//div[contains(@id,'unsplash')]//img)[1]
${button_su_dung_anh}                           //button[text()='Sử dụng ảnh']
${title_popup_cat_anh}                          //*[text()='Cắt ảnh']
${button_luu}                                   //*[text()='Lưu']
${button_huy}                                   //*[text()='Hủy']
${anh_avar_introduction_1}                      //img[@alt='Introduction 1']
${toast_luu_nhap_thanh_cong}                    //p[text()='Lưu nháp thành công']
${button_luu_nhap}                              //*[text()='Lưu nháp']/parent::button
*** Keywords ***
Kiểm tra pattern giới thiệu đang bật thì click togger để tắt pattern giới thiệu
    ${check}    run keyword and return status    page should contain element    ${button_bat_noi_dung}
    run keyword if    '${check}'=='False'    Click toggle bật tắt pattern giới thiệu

Kiểm tra pattern giới thiệu đang tắt thì click togger để bật pattern giới thiệu
    ${check}    run keyword and return status    page should contain element    ${button_bat_noi_dung}
    run keyword if    '${check}'=='True'    Click toggle bật tắt pattern giới thiệu

Click button bật nội dung
    wait element and click    ${button_bat_noi_dung}

Click toggle bật tắt pattern giới thiệu
    wait element and click    ${toggle_pb_gioi_thieu_display}

Click button thay đổi bố cục hiển thị
    wait element and click    ${button_thay_doi_pb_gioi_thieu}

Chọn bố cục là pattern giới thiệu 1
    run keyword and ignore error    Click button thay đổi bố cục hiển thị
    wait element and click    ${bo_cuc_loai_1}

Chọn bố cục là pattern giới thiệu 2
    run keyword and ignore error    Click button thay đổi bố cục hiển thị
    wait element and click    ${bo_cuc_loai_2}

Chọn bố cục là pattern giới thiệu 3
    run keyword and ignore error    Click button thay đổi bố cục hiển thị
    wait element and click    ${bo_cuc_loai_3}

Chọn bố cục là pattern giới thiệu 4
    run keyword and ignore error    Click button thay đổi bố cục hiển thị
    wait element and click    ${bo_cuc_loai_4}

Chọn bố cục là pattern giới thiệu 5
    run keyword and ignore error    Click button thay đổi bố cục hiển thị
    wait element and click    ${bo_cuc_loai_5}

Đổi màu nền pattern giới thiệu
    ${value}    Get CSS Property Value      ${button_chon_mau}    visibility
    run keyword if    '${value}'=='hidden'    wait element and click    ${dropdown_button_chon_mau_nen}
    wait element and click    ${button_chon_mau}
    ${x}    Evaluate    random.sample(range(10, 30), 1)    random
    ${y}    Evaluate    random.sample(range(10, 30), 1)    random
    click element at coordinates    ${background_color}    ${x}[0]    ${y}[0]
    ${background_color_pb_gioi_thieu}    Get CSS Property Value       ${mau_nen_pattern_gioi_thieu}       background-color
    ${background_color_pb_gioi_thieu}    replace string    ${background_color_pb_gioi_thieu}    rgba     rgb
    ${background_color_pb_gioi_thieu}    replace string    ${background_color_pb_gioi_thieu}    , 1)     )
    Press Keys    None   ESC
    set test variable    ${background_color_pb_gioi_thieu}    ${background_color_pb_gioi_thieu}

Sửa tiêu đề pattern giới thiệu
    [Arguments]    ${noi_dung}=random
    ${text}                  generate random string      20    [LETTERS][NUMBERS]
    ${noi_dung}    set variable if     '${noi_dung}'!='random'      ${noi_dung}     ${text}
    set test variable           ${tieu_de}     ${noi_dung}
    wait until element is visible    ${input_textbox_tieu_de_gioi_thieu}
    Press Keys      ${input_textbox_tieu_de_gioi_thieu}      CTRL+a
    sleep    0.5s
    press keys    None    BACKSPACE
    wait element and input text    ${input_textbox_tieu_de_gioi_thieu}    ${tieu_de}

Sửa mô tả pattern giới thiệu
    [Arguments]    ${noi_dung}=random
    ${text}                  generate random string      20    [LETTERS][NUMBERS]
    ${noi_dung}    set variable if     '${noi_dung}'!='random'      ${noi_dung}     ${text}
    set test variable           ${mo_ta}     ${noi_dung}
    ${value}    Get CSS Property Value      ${input_textbox_mo_ta_gioi_thieu}    visibility
    run keyword if    '${value}'=='hidden'    wait element and click    ${dropdown_button_mo_ta}
    sleep    0.5s
    Press Keys      ${input_textbox_mo_ta_gioi_thieu}      CTRL+a
    sleep    0.5s
    press keys    None    BACKSPACE
    wait element and input text    ${input_textbox_mo_ta_gioi_thieu}    ${mo_ta}

Thay ảnh giới thiệu
    ${value}    Get CSS Property Value      ${button_chon_anh}    visibility
    run keyword if    '${value}'=='hidden'    wait element and click    ${dropdown_button_hinh_anh}
    wait element and click    ${button_chon_anh}
    wait until element is visible    ${tab_kho_anh_mau}

Chọn và sử dụng ảnh unsplash 1 trong kho ảnh mẫu
    wait element and click               ${tab_kho_anh_mau}
    wait element and click               ${anh_unsplash_1}
    wait until element is enabled        ${button_su_dung_anh}
    wait element and click               ${button_su_dung_anh}
    wait until element is visible        ${title_popup_cat_anh}
    sleep    5s
    wait element and click               ${button_luu}
    FOR    ${i}    IN RANGE    ${retry}
        ${check}    run keyword and return status    wait until element is not visible    ${title_popup_cat_anh}    30s
        exit for loop if    ${check}
        wait element and click    ${button_huy}
        wait element and click               ${anh_unsplash_1}
        wait element and click               ${button_su_dung_anh}
        wait element and click               ${button_luu}
    END



Lấy link hình ảnh introduction 1 trong page builder
    ${link}     get element attribute    ${anh_avar_introduction_1}     src
    set test variable       ${link}      ${link}

Click button lưu
    wait element and click    ${button_luu_nhap}
    element should be visible    ${toast_luu_nhap_thanh_cong}
