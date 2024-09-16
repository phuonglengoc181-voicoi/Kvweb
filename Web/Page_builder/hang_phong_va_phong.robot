*** Settings ***
Resource    ../../Common/Lib/import.robot
Resource    ../Retail/theme.robot
Resource    ../Retail/kvpos.robot
*** Variables ***
${button_pb_hang_phong_va_phong_back}           //*[text()='Hạng phòng & Phòng']/preceding-sibling::button
${button_bat_noi_dung}                          //*[text()='Bật nội dung']
${toggle_bat_tat_hang_phong_va_phong}           //input[contains(@class,"PrivateSwitchBase-input")]/parent::span/parent::span
${button_thay_doi_bo_cuc_hien_thi}              //button[text()='Thay đổi']
${bo_cuc_gach}                                  //*[text()='Bố cục gạch']
${bo_cuc_kem_anh}                               //*[text()='Bố cục kèm ảnh']
${bo_cuc_truot}                                 //*[text()='Bố cục trượt']
${bo_cuc_zigzag}                                //*[text()='Bố cục zigzag']
${input_textbox_ten_phong_1}                    //input[@name="outStandingServicesSettings.list.0.price"]
${dropdown_phong_1}                             (//p[text()='Phòng 1']/following-sibling::div/button)[last()]
${button_them_phong}                            //button[contains(text(),'Thêm')]
${xpath_danh_sach_phong}                        //p[contains(text(),'Danh sách')]/following-sibling::div//p[contains(text(),'Phòng')]
${input_textbox_tieu_de_hang_phong_va_phong}    //input[@name="outStandingServicesSettings.title"]
${input_textbox_mo_ta_hang_phong_va_phong}      //textarea[@name="outStandingServicesSettings.description"]
${dropdown_button_mo_ta}                        //p[text()='Mô tả']/following-sibling::div//button
${dropdown_button_tieu_de}                      //p[text()='Tiêu đề']/following-sibling::div//button
${tab_kho_anh_mau}                              //button[text()='Kho ảnh mẫu']
${button_chon_anh_noi_bat}                      //p[text()='Hình ảnh']/parent::div/following-sibling::div//button
${dropdown_button_chon_anh_noi_bat}             //p[text()='Hình ảnh']/following-sibling::div//button
${avar_poster}                                  //*[@alt="img-poster"]
*** Keywords ***
Click button back pattern Hạng phòng và phòng
    wait element and click    ${button_pb_hang_phong_va_phong_back}

Click Toggle bật/tắt pattern Hạng phòng và phòng
    wait element and click    ${toggle_bat_tat_hang_phong_va_phong}

Kiểm tra pattern Hạng phòng và phòng đang bật thì click togger để tắt pattern Hạng phòng và phòng
    ${check}    run keyword and return status    page should contain element    ${button_bat_noi_dung}
    run keyword if    '${check}'=='False'    Click Toggle bật/tắt pattern Hạng phòng và phòng

Kiểm tra pattern Hạng phòng và phòng đang tắt thì click togger để bật pattern Hạng phòng và phòng
    ${check}    run keyword and return status    page should contain element    ${button_bat_noi_dung}
    run keyword if    '${check}'=='True'    Click Toggle bật/tắt pattern Hạng phòng và phòng

Click button thay đổi bố cục hiển thị
    wait element and click    ${button_thay_doi_bo_cuc_hien_thi}

Chọn bố cục hiển thị là bố cục gạch
    run keyword and ignore error    Click button thay đổi bố cục hiển thị
    wait element and click    ${bo_cuc_gach}

Chọn bố cục hiển thị là bố cục kèm ảnh
    run keyword and ignore error    Click button thay đổi bố cục hiển thị
    wait element and click    ${bo_cuc_kem_anh}

Chọn bố cục hiển thị là bố cục trượt
    run keyword and ignore error    Click button thay đổi bố cục hiển thị
    wait element and click    ${bo_cuc_truot}

Chọn bố cục hiển thị là bố cục zigzag
    run keyword and ignore error    Click button thay đổi bố cục hiển thị
    wait element and click    ${bo_cuc_zigzag}

Thay đổi tên phòng
    [Documentation]    truyền vào tên phòng theo số thứ tự, ví dụ Phòng 1 thì truyền vào 1
    [Arguments]    ${stt_phong}     ${ten_phong}=random
    ${so_phong}     evaluate    ${stt_phong}-1
    ${value}    Get CSS Property Value      //input[@name="outStandingServicesSettings.list.${so_phong}.name"]    visibility
    run keyword if    '${value}'=='hidden'    wait element and click    (//p[text()='Phòng ${stt_phong}']/following-sibling::div/button)[last()]
    wait until element is visible    //input[@name="outStandingServicesSettings.list.${so_phong}.name"]
    ${text}                  generate random string      20    [LETTERS][NUMBERS]
    ${ten_phong}    set variable if     '${ten_phong}'!='random'      ${ten_phong}     ${text}
    set test variable           ${ten_phong}     ${ten_phong}
    Press Keys      //input[@name="outStandingServicesSettings.list.${so_phong}.name"]      CTRL+a
    sleep    0.5s
    press keys    None    BACKSPACE
    sleep    0.5s
    wait element and input text    //input[@name="outStandingServicesSettings.list.${so_phong}.name"]    ${ten_phong}

Thay đổi giá phòng
    [Documentation]    truyền vào tên phòng theo số thứ tự, ví dụ Phòng 1 thì truyền vào 1
    [Arguments]    ${stt_phong}     ${gia_phong}=random
    ${so_phong}     evaluate    ${stt_phong}-1
    ${value}    Get CSS Property Value      //input[@name="outStandingServicesSettings.list.${so_phong}.price"]    visibility
    run keyword if    '${value}'=='hidden'    wait element and click    (//p[text()='Phòng ${stt_phong}']/following-sibling::div/button)[last()]
    wait until element is visible    //input[@name="outStandingServicesSettings.list.${so_phong}.price"]
    ${text}                  generate random string      7    [NUMBERS]
    ${gia_phong}    set variable if     '${gia_phong}'!='random'      ${gia_phong}     ${text}
    set test variable           ${gia_phong}     ${gia_phong}
    Press Keys      //input[@name="outStandingServicesSettings.list.${so_phong}.price"]      CTRL+a
    sleep    0.5s
    press keys    None    BACKSPACE
    sleep    0.5s
    wait element and input text    //input[@name="outStandingServicesSettings.list.${so_phong}.price"]    ${gia_phong}

Thay ảnh phòng
    [Documentation]    truyền vào tên phòng theo số thứ tự, ví dụ Phòng 1 thì truyền vào 1
    [Arguments]    ${stt_phong}
    ${value}    Get CSS Property Value      (//button[text()='Chọn ảnh'])[${stt_phong}]    visibility
    run keyword if    '${value}'=='hidden'    wait element and click    (//p[text()='Phòng ${stt_phong}']/following-sibling::div/button)[last()]
    wait element and click    (//button[text()='Chọn ảnh'])[${stt_phong}]
    wait until element is visible    ${tab_kho_anh_mau}

Lấy link hình ảnh Outstanding service trong page builder
    [Documentation]    truyền vào tên phòng theo số thứ tự, ví dụ Phòng 1 thì truyền vào 1
    [Arguments]    ${stt_phong}
    ${link}     get element attribute    //*[@alt="Outstanding service ${stt_phong}"]     src
    set test variable       ${link}      ${link}

Click button dropdown ẩn Phòng 1
    ${value}    Get CSS Property Value      ${input_textbox_ten_phong_1}    visibility
    run keyword if    '${value}'!='hidden'    wait element and click        ${dropdown_phong_1}

Click button thêm phòng
    scroll element into view        ${button_them_phong}
    wait element and click          ${button_them_phong}

Thêm phòng
    ${count}    Lấy số lượng phòng hiện có trong danh sách phòng
    ${i}    evaluate    ${count}+1
    Click button thêm phòng
    page should contain element    //p[text()='Phòng ${i}']
    set test variable    ${i}

Lấy số lượng phòng hiện có trong danh sách phòng
    ${count}    get element count            ${xpath_danh_sach_phong}
    [Return]    ${count}

Xóa phòng
    [Documentation]    nhập vào số thứ tự phòng trong danh sách phòng
    [Arguments]    ${stt_phong}
    wait element and click    //p[text()='Phòng ${stt_phong}']/following-sibling::div/button[1]
    wait until element is not visible    //p[text()='Phòng ${stt_phong}']

Sửa tiêu đề pattern Hạng phòng và phòng
    [Arguments]    ${noi_dung}=random
    ${text}                  generate random string      20    [LETTERS][NUMBERS]
    ${noi_dung}    set variable if     '${noi_dung}'!='random'      ${noi_dung}     ${text}
    set test variable           ${tieu_de}     ${noi_dung}
    ${value}    Get CSS Property Value      ${input_textbox_tieu_de_hang_phong_va_phong}    visibility
    run keyword if    '${value}'=='hidden'    wait element and click    ${dropdown_button_tieu_de}
    wait until element is visible    ${input_textbox_tieu_de_hang_phong_va_phong}
    Press Keys      ${input_textbox_tieu_de_hang_phong_va_phong}      CTRL+a
    sleep    0.5s
    press keys    None    BACKSPACE
    wait element and input text    ${input_textbox_tieu_de_hang_phong_va_phong}    ${tieu_de}

Sửa mô tả pattern Hạng phòng và phòng
    [Arguments]    ${noi_dung}=random
    ${text}                  generate random string      20    [LETTERS][NUMBERS]
    ${noi_dung}    set variable if     '${noi_dung}'!='random'      ${noi_dung}     ${text}
    set test variable           ${mo_ta}     ${noi_dung}
    ${value}    Get CSS Property Value      ${input_textbox_mo_ta_hang_phong_va_phong}    visibility
    run keyword if    '${value}'=='hidden'    wait element and click    ${dropdown_button_mo_ta}
    sleep    0.5s
    Press Keys      ${input_textbox_mo_ta_hang_phong_va_phong}      CTRL+a
    sleep    0.5s
    press keys    None    BACKSPACE
    wait element and input text    ${input_textbox_mo_ta_hang_phong_va_phong}    ${mo_ta}

Thay ảnh nổi bật của bố cục kèm ảnh pattern Hạng phòng và phòng
    ${value}    Get CSS Property Value      ${button_chon_anh_noi_bat}    visibility
    run keyword if    '${value}'=='hidden'    wait element and click      ${dropdown_button_chon_anh_noi_bat}
    wait element and click    ${button_chon_anh_noi_bat}
    wait until element is visible    ${tab_kho_anh_mau}

Lấy link hình ảnh Outstanding service poster trong page builder
    ${link}     get element attribute    ${avar_poster}     src
    set test variable       ${link}      ${link}