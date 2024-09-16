*** Settings ***
Resource    ../../Common/Lib/import.robot
Resource    ../Retail/theme.robot
Resource    ../Retail/kvpos.robot
*** Variables ***
${button_pb_tien_ich_back}                      //*[text()='Tiện ích']/preceding-sibling::button
${button_bat_noi_dung}                          //*[text()='Bật nội dung']
${toggle_bat_tat_tien_ich}                      //input[contains(@class,"PrivateSwitchBase-input")]/parent::span/parent::span
${button_thay_doi_bo_cuc_hien_thi}              //button[text()='Thay đổi']
${bo_cuc_tron}                                  //*[text()='Bố cục tròn']
${bo_cuc_bau_duc}                               //*[text()='Bố cục bầu dục']
${bo_cuc_chu_nhat}                              //*[text()='Bố cục chữ nhật']
${input_textbox_tieu_de_tien_ich}               //input[@name="groupServicesSettings.title"]
${input_textbox_mo_ta_tien_ich}                 //textarea[@name="groupServicesSettings.description"]



${input_textbox_ten_tien_ich_1}                    //input[@name="groupServicesSettings.list.0.price"]
${dropdown_tien_ich_1}                             (//p[text()='Tiện ích 1']/following-sibling::div/button)[last()]
${button_them_tien_ich}                            //button[contains(text(),'Thêm')]
${xpath_danh_sach_tien_ich}                        //p[contains(text(),'Danh sách')]/following-sibling::div//p[contains(text(),'Tiện ích')]

${dropdown_button_mo_ta}                        //p[text()='Mô tả']/following-sibling::div//button
${dropdown_button_tieu_de}                      //p[text()='Tiêu đề']/following-sibling::div//button
${tab_kho_anh_mau}                              //button[text()='Kho ảnh mẫu']
${button_chon_anh_noi_bat}                      //p[text()='Hình ảnh']/parent::div/following-sibling::div//button
${dropdown_button_chon_anh_noi_bat}             //p[text()='Hình ảnh']/following-sibling::div//button
${avar_poster}                                  //*[@alt="img-poster"]
*** Keywords ***
Click button back pattern Tiện ích
    wait element and click    ${button_pb_tien_ich_back}

Click Toggle bật/tắt pattern Tiện ích
    wait element and click    ${toggle_bat_tat_tien_ich}

Kiểm tra pattern Tiện ích đang bật thì click togger để tắt pattern Tiện ích
    ${check}    run keyword and return status    page should contain element    ${button_bat_noi_dung}
    run keyword if    '${check}'=='False'    Click Toggle bật/tắt pattern Tiện ích

Kiểm tra pattern Tiện ích đang tắt thì click togger để bật pattern Tiện ích
    ${check}    run keyword and return status    page should contain element    ${button_bat_noi_dung}
    run keyword if    '${check}'=='True'    Click Toggle bật/tắt pattern Tiện ích

Click button thay đổi bố cục hiển thị
    wait element and click    ${button_thay_doi_bo_cuc_hien_thi}

Chọn bố cục hiển thị là bố cục tròn
    run keyword and ignore error    Click button thay đổi bố cục hiển thị
    wait element and click    ${bo_cuc_tron}

Chọn bố cục hiển thị là bố cục bầu dục
    run keyword and ignore error    Click button thay đổi bố cục hiển thị
    wait element and click    ${bo_cuc_bau_duc}

Chọn bố cục hiển thị là bố cục chữ nhật
    run keyword and ignore error    Click button thay đổi bố cục hiển thị
    wait element and click    ${bo_cuc_chu_nhat}

Thay đổi tên tiện ích
    [Documentation]    truyền vào tên tiện ích theo số thứ tự, ví dụ tiện ích 1 thì truyền vào 1
    [Arguments]    ${stt_tien_ich}     ${ten_tien_ich}=random
    ${so_tien_ich}     evaluate    ${stt_tien_ich}-1
    ${value}    Get CSS Property Value      //input[@name="groupServicesSettings.list.${so_tien_ich}.name"]    visibility
    run keyword if    '${value}'=='hidden'    wait element and click    (//p[text()='Tiện ích ${stt_tien_ich}']/following-sibling::div/button)[last()]
    wait until element is visible    //input[@name="groupServicesSettings.list.${so_tien_ich}.name"]
    ${text}                  generate random string      20    [LETTERS][NUMBERS]
    ${ten_tien_ich}    set variable if     '${ten_tien_ich}'!='random'      ${ten_tien_ich}     ${text}
    set test variable           ${ten_tien_ich}     ${ten_tien_ich}
    Press Keys      //input[@name="groupServicesSettings.list.${so_tien_ich}.name"]      CTRL+a
    sleep    0.5s
    press keys    None    BACKSPACE
    sleep    0.5s
    wait element and input text    //input[@name="groupServicesSettings.list.${so_tien_ich}.name"]    ${ten_tien_ich}

Thay ảnh tiện ích
    [Documentation]    truyền vào tên tiện ích theo số thứ tự, ví dụ tiện ích 1 thì truyền vào 1
    [Arguments]    ${stt_tien_ich}
    ${value}    Get CSS Property Value      (//button[text()='Chọn ảnh'])[${stt_tien_ich}]    visibility
    run keyword if    '${value}'=='hidden'    wait element and click    (//p[text()='Tiện ích ${stt_tien_ich}']/following-sibling::div/button)[last()]
    wait element and click    (//button[text()='Chọn ảnh'])[${stt_tien_ich}]
    wait until element is visible    ${tab_kho_anh_mau}

Lấy link hình ảnh group service trong page builder
    [Documentation]    truyền vào tên tiện ích theo số thứ tự, ví dụ tiện ích 1 thì truyền vào 1
    [Arguments]    ${stt_tien_ich}
    ${link}     get element attribute    //*[@alt="group service ${stt_tien_ich}"]     src
    set test variable       ${link}      ${link}

Click button thêm tiện ích
    scroll element into view        ${button_them_tien_ich}
    wait element and click          ${button_them_tien_ich}

Thêm tiện ích
    ${count}    Lấy số lượng tiện ích hiện có trong danh sách tiện ích
    ${i}    evaluate    ${count}+1
    Click button thêm tiện ích
    page should contain element    //p[text()='Tiện ích ${i}']
    set test variable    ${i}

Lấy số lượng tiện ích hiện có trong danh sách tiện ích
    ${count}    get element count            ${xpath_danh_sach_tien_ich}
    [Return]    ${count}

Xóa tiện ích
    [Documentation]    nhập vào số thứ tự tiện ích trong danh sách tiện ích
    [Arguments]    ${stt_tien_ich}
    wait element and click    //p[text()='Tiện ích ${stt_tien_ich}']/following-sibling::div/button[1]
    wait until element is not visible    //p[text()='Tiện ích ${stt_tien_ich}']

Sửa tiêu đề pattern Tiện ích
    [Arguments]    ${noi_dung}=random
    ${text}                  generate random string      20    [LETTERS][NUMBERS]
    ${noi_dung}    set variable if     '${noi_dung}'!='random'      ${noi_dung}     ${text}
    set test variable           ${tieu_de}     ${noi_dung}
    ${value}    Get CSS Property Value      ${input_textbox_tieu_de_tien_ich}    visibility
    run keyword if    '${value}'=='hidden'    wait element and click    ${dropdown_button_tieu_de}
    wait until element is visible    ${input_textbox_tieu_de_tien_ich}
    Press Keys      ${input_textbox_tieu_de_tien_ich}      CTRL+a
    sleep    0.5s
    press keys    None    BACKSPACE
    wait element and input text    ${input_textbox_tieu_de_tien_ich}    ${tieu_de}

Sửa mô tả pattern Tiện ích
    [Arguments]    ${noi_dung}=random
    ${text}                  generate random string      20    [LETTERS][NUMBERS]
    ${noi_dung}    set variable if     '${noi_dung}'!='random'      ${noi_dung}     ${text}
    set test variable           ${mo_ta}     ${noi_dung}
    ${value}    Get CSS Property Value      ${input_textbox_mo_ta_tien_ich}    visibility
    run keyword if    '${value}'=='hidden'    wait element and click    ${dropdown_button_mo_ta}
    sleep    0.5s
    Press Keys      ${input_textbox_mo_ta_tien_ich}      CTRL+a
    sleep    0.5s
    press keys    None    BACKSPACE
    wait element and input text    ${input_textbox_mo_ta_tien_ich}    ${mo_ta}