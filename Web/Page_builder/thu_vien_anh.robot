*** Settings ***
Resource    ../../Common/Lib/import.robot
Resource    ../Retail/theme.robot
Resource    ../Retail/kvpos.robot
*** Variables ***
${button_pb_thu_vien_anh_back}                  //*[text()='Thư viện ảnh']/preceding-sibling::button
${button_bat_noi_dung}                          //*[text()='Bật nội dung']
${toggle_bat_tat_thu_vien_anh}                  //input[contains(@class,"PrivateSwitchBase-input")]/parent::span/parent::span
${button_thay_doi_bo_cuc_hien_thi}              //button[text()='Thay đổi']
${bo_cuc_gach}                                  //*[text()='Bố cục gạch']
${bo_cuc_luoi}                                  //*[text()='Bố cục lưới']
${bo_cuc_truot}                                 //*[text()='Bố cục trượt']
${bo_cuc_thu_vien_anh_kieu_4}                   //*[text()='Thư viện ảnh kiểu 4']
${input_textbox_tieu_de_thu_vien_anh}           //input[@name='imageGallerySettings.title']
${input_textbox_mo_ta_thu_vien_anh}             //textarea[@name='imageGallerySettings.description']
${dropdown_button_mo_ta}                        //p[text()='Mô tả']/following-sibling::div//button
${dropdown_button_tieu_de}                      //p[text()='Tiêu đề']/following-sibling::div//button
${button_chon_anh_1}                            (//button[text()='Chọn ảnh'])[1]
${tab_kho_anh_mau}                              //button[text()='Kho ảnh mẫu']
${dropdown_button_hinh_anh}                     //*[contains(text(),'Hình ảnh')]/following-sibling::div
${anh_avar_imagegallery_1}                      //p[contains(text(),'Hình ảnh')]/parent::div/following-sibling::div//*[@alt="image_gallery 1"]
*** Keywords ***
Click button back pattern thư viện ảnh
    wait element and click    ${button_pb_thu_vien_anh_back}

Click Toggle bật/tắt pattern thư viện ảnh
    wait element and click    ${toggle_bat_tat_thu_vien_anh}

Kiểm tra pattern thư viện ảnh đang bật thì click togger để tắt pattern thư viện ảnh
    ${check}    run keyword and return status    page should contain element    ${button_bat_noi_dung}
    run keyword if    '${check}'=='False'    Click Toggle bật/tắt pattern thư viện ảnh

Kiểm tra pattern thư viện ảnh đang tắt thì click togger để bật pattern thư viện ảnh
    ${check}    run keyword and return status    page should contain element    ${button_bat_noi_dung}
    run keyword if    '${check}'=='True'    Click Toggle bật/tắt pattern thư viện ảnh

Click button thay đổi bố cục hiển thị
    wait element and click    ${button_thay_doi_bo_cuc_hien_thi}

Chọn bố cục hiển thị là bố cục gạch
    run keyword and ignore error    Click button thay đổi bố cục hiển thị
    wait element and click    ${bo_cuc_gach}

Chọn bố cục hiển thị là bố cục lưới
    run keyword and ignore error    Click button thay đổi bố cục hiển thị
    wait element and click    ${bo_cuc_luoi}

Chọn bố cục hiển thị là bố cục trượt
    run keyword and ignore error    Click button thay đổi bố cục hiển thị
    wait element and click    ${bo_cuc_truot}

Chọn bố cục hiển thị là bố cục thư viện ảnh kiểu 4
    run keyword and ignore error    Click button thay đổi bố cục hiển thị
    wait element and click    ${bo_cuc_thu_vien_anh_kieu_4}

Sửa tiêu đề pattern thư viện ảnh
    [Arguments]    ${noi_dung}=random
    ${text}                  generate random string      20    [LETTERS][NUMBERS]
    ${noi_dung}    set variable if     '${noi_dung}'!='random'      ${noi_dung}     ${text}
    set test variable           ${tieu_de}     ${noi_dung}
    ${value}    Get CSS Property Value      ${input_textbox_tieu_de_thu_vien_anh}    visibility
    run keyword if    '${value}'=='hidden'    wait element and click    ${dropdown_button_tieu_de}
    wait until element is visible    ${input_textbox_tieu_de_thu_vien_anh}
    Press Keys      ${input_textbox_tieu_de_thu_vien_anh}      CTRL+a
    sleep    0.5s
    press keys    None    BACKSPACE
    wait element and input text    ${input_textbox_tieu_de_thu_vien_anh}    ${tieu_de}

Sửa mô tả pattern thư viện ảnh
    [Arguments]    ${noi_dung}=random
    ${text}                  generate random string      20    [LETTERS][NUMBERS]
    ${noi_dung}    set variable if     '${noi_dung}'!='random'      ${noi_dung}     ${text}
    set test variable           ${mo_ta}     ${noi_dung}
    ${value}    Get CSS Property Value      ${input_textbox_mo_ta_thu_vien_anh}    visibility
    run keyword if    '${value}'=='hidden'    wait element and click    ${dropdown_button_mo_ta}
    sleep    0.5s
    Press Keys      ${input_textbox_mo_ta_thu_vien_anh}      CTRL+a
    sleep    0.5s
    press keys    None    BACKSPACE
    wait element and input text    ${input_textbox_mo_ta_thu_vien_anh}    ${mo_ta}

Thay ảnh 1 pattern thư viện ảnh
    ${value}    Get CSS Property Value      ${button_chon_anh_1}    visibility
    run keyword if    '${value}'=='hidden'    wait element and click    ${dropdown_button_hinh_anh}
    wait element and click    ${button_chon_anh_1}
    wait until element is visible    ${tab_kho_anh_mau}

Lấy link hình ảnh introduction 1 trong page builder
    ${link}     get element attribute    ${anh_avar_imagegallery_1}     src
    set test variable       ${link}      ${link}

