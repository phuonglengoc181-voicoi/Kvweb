*** Settings ***
Resource    ../../Common/Lib/import.robot
Resource    ../Retail/theme.robot
Resource    ../Retail/kvpos.robot
*** Variables ***
${button_pb_danh_gia_back}                          //*[text()='Đánh giá']/preceding-sibling::button
${toggle_bat_tat_danh_gia}                          //input[contains(@class,"PrivateSwitchBase-input")]/parent::span/parent::span
${button_bat_noi_dung}                              //*[text()='Bật nội dung']
${bo_cuc_danh_gia_1}                                //*[text()='Bố cục 1']
${bo_cuc_danh_gia_2}                                //*[text()='Bố cục 2']
${bo_cuc_danh_gia_3}                                //*[text()='Bố cục 3']
${bo_cuc_danh_gia_4}                                //*[text()='Bố cục 4']
${button_thay_doi_bo_cuc_hien_thi}                  //button[text()='Thay đổi']
${input_textbox_tieu_de_danh_gia}                   //input[@name='reviewSettings.title']
${dropdown_button_tieu_de}                          //p[text()='Tiêu đề']/following-sibling::div//button
${button_chon_anh_1}                                (//button[text()='Chọn ảnh'])[1]
${tab_kho_anh_mau}                                  //button[text()='Kho ảnh mẫu']
${dropdown_button_danh_gia_1}                       (//*[contains(text(),'Đánh giá 1')]/following-sibling::div/button)[last()]
${anh_avar_danh_gia_1}                              //*[@alt="author 1"]
${button_them_danh_gia}                             //button[text()='Thêm đánh giá']
*** Keywords ***
Click button back pattern đánh giá
    wait element and click    ${button_pb_danh_gia_back}

Click Toggle bật/tắt pattern đánh giá
    wait element and click    ${toggle_bat_tat_danh_gia}

Kiểm tra pattern đánh giá đang bật thì click togger để tắt pattern đánh giá
    ${check}    run keyword and return status    page should contain element    ${button_bat_noi_dung}
    run keyword if    '${check}'=='False'    Click Toggle bật/tắt pattern đánh giá

Kiểm tra pattern đánh giá đang tắt thì click togger để bật pattern đánh giá
    ${check}    run keyword and return status    page should contain element    ${button_bat_noi_dung}
    run keyword if    '${check}'=='True'    Click Toggle bật/tắt pattern đánh giá

Click button thay đổi bố cục hiển thị
    wait element and click    ${button_thay_doi_bo_cuc_hien_thi}

Chọn bố cục hiển thị pattern đánh giá là bố cục 1
    run keyword and ignore error    Click button thay đổi bố cục hiển thị
    wait element and click    ${bo_cuc_danh_gia_1}

Chọn bố cục hiển thị pattern đánh giá là bố cục 2
    run keyword and ignore error    Click button thay đổi bố cục hiển thị
    wait element and click    ${bo_cuc_danh_gia_2}

Chọn bố cục hiển thị pattern đánh giá là bố cục 3
    run keyword and ignore error    Click button thay đổi bố cục hiển thị
    wait element and click    ${bo_cuc_danh_gia_3}

Chọn bố cục hiển thị pattern đánh giá là bố cục 4
    run keyword and ignore error    Click button thay đổi bố cục hiển thị
    wait element and click    ${bo_cuc_danh_gia_4}

Sửa tiêu đề pattern đánh giá
    [Arguments]    ${noi_dung}=random
    scroll element into view    ${dropdown_button_tieu_de}
    ${text}                  generate random string      20    [LETTERS][NUMBERS]
    ${noi_dung}    set variable if     '${noi_dung}'!='random'      ${noi_dung}     ${text}
    set test variable           ${tieu_de}     ${noi_dung}
    ${value}    Get CSS Property Value      ${input_textbox_tieu_de_danh_gia}    visibility
    run keyword if    '${value}'=='hidden'    wait element and click    ${dropdown_button_tieu_de}
    wait until element is visible    ${input_textbox_tieu_de_danh_gia}
    Press Keys      ${input_textbox_tieu_de_danh_gia}      CTRL+a
    sleep    0.5s
    press keys    None    BACKSPACE
    wait element and input text    ${input_textbox_tieu_de_danh_gia}    ${tieu_de}

Thay ảnh 1 pattern đánh giá
    ${value}    Get CSS Property Value      ${button_chon_anh_1}    visibility
    run keyword if    '${value}'=='hidden'    wait element and click    ${dropdown_button_danh_gia_1}
    wait element and click    ${button_chon_anh_1}
    wait until element is visible    ${tab_kho_anh_mau}

Lấy link hình ảnh đánh giá 1 trong page builder
    ${link}     get element attribute    ${anh_avar_danh_gia_1}     src
    set test variable       ${link}      ${link}

Click button thêm đánh giá
    wait element and click          ${button_them_danh_gia}

Thêm đánh giá
    ${count}    Lấy số lượng đánh giá hiện có trong danh sách đánh giá
    ${i}    evaluate    ${count}+1
    Click button thêm đánh giá
    page should contain element    //p[text()='Đánh giá ${i}']
    set test variable    ${i}

Lấy số lượng đánh giá hiện có trong danh sách đánh giá
    ${count}    get element count           //p[text()='Danh sách đánh giá']/following-sibling::div//p[contains(text(),'Đánh giá')]
    [Return]    ${count}

Xóa đánh giá
    [Documentation]    nhập vào số thứ tự đánh giá trong danh sách đánh giá
    [Arguments]    ${stt_danh_gia}
    wait element and click    //p[text()='Đánh giá ${stt_danh_gia}']/following-sibling::div/button[1]
    wait until element is not visible    //p[text()='Đánh giá ${stt_danh_gia}']

Chỉnh sửa tên khách hàng đánh giá
    [Arguments]    ${stt}=random    ${ten_khach_hang}=random
    ${text}                  generate random string      20    [LETTERS][NUMBERS]
    ${ten_khach_hang}    set variable if     '${ten_khach_hang}'!='random'      ${ten_khach_hang}     ${text}
    set test variable    ${ten_khach_hang}    ${ten_khach_hang}
    ${x}    Evaluate    random.sample(range(1, 3), 1)    random
    ${x}    set variable    ${x}[0]
    ${stt}    set variable if    '${stt}'=='random'    ${x}    ${stt}
    ${i}    evaluate    ${stt}-1
    ${value}    Get CSS Property Value      //input[@name="reviewSettings.list.${i}.author"]      visibility
    run keyword if    '${value}'=='hidden'    wait element and click    (//*[contains(text(),'Đánh giá ${stt}')]/following-sibling::div/button)[last()]
    wait until element is visible    //input[@name="reviewSettings.list.${i}.author"]
    Press Keys      //input[@name="reviewSettings.list.${i}.author"]      CTRL+a
    press keys    None    BACKSPACE
    wait element and input text    //input[@name="reviewSettings.list.${i}.author"]    ${ten_khach_hang}

Chỉnh sửa văn bản đánh giá
    [Arguments]     ${stt}=random     ${van_ban}=random
    ${text}                  generate random string      20    [LETTERS][NUMBERS]
    ${van_ban}    set variable if     '${van_ban}'!='random'      ${van_ban}     ${text}
    set test variable    ${van_ban}    ${van_ban}
    ${x}    Evaluate    random.sample(range(1, 3), 1)    random
    ${x}    set variable    ${x}[0]
    ${stt}    set variable if    '${stt}'=='random'     ${x}    ${stt}
    ${i}    evaluate    ${stt}-1
    ${value}    Get CSS Property Value      //input[@name="reviewSettings.list.${i}.author"]    visibility
    run keyword if    '${value}'=='hidden'    wait element and click    (//*[contains(text(),'Đánh giá ${stt}')]/following-sibling::div/button)[last()]
    wait until element is visible    //textarea[@name='reviewSettings.list.${i}.feedback']
    Press Keys      //textarea[@name='reviewSettings.list.${i}.feedback']      CTRL+a
    sleep    0.5s
    press keys    None    BACKSPACE
    wait element and input text    //textarea[@name='reviewSettings.list.${i}.feedback']    ${van_ban}
