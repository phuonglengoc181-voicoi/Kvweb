*** Settings ***
Resource    ../../Common/Lib/import.robot
Resource    ../Retail/theme.robot
Resource    ../Retail/kvpos.robot
*** Variables ***
${button_pb_video_back}                      //*[text()='Video']/preceding-sibling::button
${button_bat_noi_dung}                       //*[text()='Bật nội dung']
${toggle_bat_tat_video}                      //input[contains(@class,"PrivateSwitchBase-input")]/parent::span/parent::span
${input_textbox_tieu_de_video}               //input[@name="videoSettings.title"]
${input_textbox_mo_ta_video}                 //textarea[@name="videoSettings.description"]
${input_textbox_link_video}                  //input[@name="videoSettings.video_link"]
${button_chon_anh}                           //button[text()='Chọn ảnh']
${dropdown_button_anh_dai_dien}              //p[text()='Ảnh đại diện']/following-sibling::div/button
${xpath_danh_sach_video}                     //p[contains(text(),'Danh sách')]/following-sibling::div//p[contains(text(),'Video')]
${dropdown_button_mo_ta}                     //p[text()='Mô tả']/following-sibling::div//button
${dropdown_button_tieu_de}                   //p[text()='Tiêu đề']/following-sibling::div//button
${dropdown_button_link_video}                //p[text()='Link video']/following-sibling::div//button
${tab_kho_anh_mau}                           //button[text()='Kho ảnh mẫu']
${checkbox_bo_cuc_toan_man_hinh}             //p[text()='Bố cục toàn màn hình']/preceding-sibling::span/input
${checkbox_bo_cuc_toan_man_hinh_checked}     //p[text()='Bố cục toàn màn hình']/preceding-sibling::span/input[@checked]
${img_anh_dai_dien}                          //p[text()='Ảnh đại diện']/parent::div/following-sibling::div//img
@{link_youtube}                              https://youtu.be/eA5S7E9nmLA    https://youtu.be/yoYv_ezmvqI
...     https://youtu.be/4OpfNspmta8    https://youtu.be/A1XeBtFmYU4      https://youtu.be/5viCJm5lS-M
*** Keywords ***
Click button back pattern Video
    wait element and click    ${button_pb_video_back}

Click Toggle bật/tắt pattern Video
    wait element and click    ${toggle_bat_tat_video}

Kiểm tra pattern Video đang bật thì click togger để tắt pattern Video
    ${check}    run keyword and return status    page should contain element    ${button_bat_noi_dung}
    run keyword if    '${check}'=='False'    Click Toggle bật/tắt pattern Video

Kiểm tra pattern Video đang tắt thì click togger để bật pattern Video
    ${check}    run keyword and return status    page should contain element    ${button_bat_noi_dung}
    run keyword if    '${check}'=='True'    Click Toggle bật/tắt pattern Video

Kiểm tra đã tích chọn bố cục toàn màn hình
    ${check}    run keyword and return status      page should contain element    ${checkbox_bo_cuc_toan_man_hinh_checked}
    run keyword if    '${check}'=='False'    click element using js               ${checkbox_bo_cuc_toan_man_hinh}
    run keyword if    '${check}'=='False'    wait until page contains element          ${checkbox_bo_cuc_toan_man_hinh_checked}

Kiểm tra không tích chọn bố cục toàn màn hình
    ${check}    run keyword and return status      page should contain element    ${checkbox_bo_cuc_toan_man_hinh_checked}
    run keyword if    ${check}          click element using js                    ${checkbox_bo_cuc_toan_man_hinh}
    run keyword if    ${check}       wait until page does not contain element              ${checkbox_bo_cuc_toan_man_hinh_checked}

Thay ảnh đại diện Video
    ${value}    Get CSS Property Value      ${button_chon_anh}    visibility
    run keyword if    '${value}'=='hidden'    wait element and click    //p[text()='Ảnh đại diện']/following-sibling::div/button
    wait element and click    ${button_chon_anh}
    wait until element is visible    ${tab_kho_anh_mau}

Lấy link hình ảnh đại diện video trong page builder
    ${link}     get element attribute    ${img_anh_dai_dien}     src
    set test variable       ${link}      ${link}

Sửa tiêu đề pattern Video
    [Arguments]    ${noi_dung}=random
    ${text}                  generate random string      20    [LETTERS][NUMBERS]
    ${noi_dung}    set variable if     '${noi_dung}'!='random'      ${noi_dung}     ${text}
    set test variable           ${tieu_de}     ${noi_dung}
    ${value}    Get CSS Property Value      ${input_textbox_tieu_de_video}    visibility
    run keyword if    '${value}'=='hidden'    wait element and click    ${dropdown_button_tieu_de}
    wait until element is visible    ${input_textbox_tieu_de_video}
    Press Keys      ${input_textbox_tieu_de_video}      CTRL+a
    sleep    0.5s
    press keys    None    BACKSPACE
    wait element and input text    ${input_textbox_tieu_de_video}    ${tieu_de}

Sửa mô tả pattern Video
    [Arguments]    ${noi_dung}=random
    ${text}                  generate random string      20    [LETTERS][NUMBERS]
    ${noi_dung}    set variable if     '${noi_dung}'!='random'      ${noi_dung}     ${text}
    set test variable           ${mo_ta}     ${noi_dung}
    ${value}    Get CSS Property Value      ${input_textbox_mo_ta_video}    visibility
    run keyword if    '${value}'=='hidden'    wait element and click    ${dropdown_button_mo_ta}
    sleep    0.5s
    Press Keys      ${input_textbox_mo_ta_video}      CTRL+a
    sleep    0.5s
    press keys    None    BACKSPACE
    wait element and input text    ${input_textbox_mo_ta_video}    ${mo_ta}

Thay link video
    [Arguments]    ${link}=random
    ${length}    get length    ${link_youtube}
    ${i}    evaluate    ${length}-1
    ${random}    Evaluate      random.sample(range(0, ${i}), 1)    random
    ${random}    set variable    ${random}[0]
    ${link_random}    set variable    ${link_youtube}[${random}]
    log    ${link_random}
    ${link_random}      set variable if    '${link}'!='random'    ${link}       ${link_random}
    ${link}    set variable if     '${link}'!='random'      ${link}     ${link_random}
    set test variable    ${link}    ${link}
    scroll element into view    ${dropdown_button_link_video}
    ${value}    Get CSS Property Value      ${input_textbox_link_video}    visibility
    run keyword if    '${value}'=='hidden'    wait element and click    ${dropdown_button_link_video}
    sleep    0.5s
    Press Keys      ${input_textbox_link_video}      CTRL+a
    sleep    0.5s
    press keys    None    BACKSPACE
    wait element and input text    ${input_textbox_link_video}    ${link}