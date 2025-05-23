*** Settings ***
Resource    ../../Common/Lib/import.robot
Resource    ../Retail/theme.robot
Resource    ../Retail/kvpos.robot
Resource    page_builder.robot
*** Variables ***
${button_close_huy_chinh_sua}               //p[text()="Hủy chỉnh sửa"]/following-sibling::button
${button_xac_nhan_huy}                      //button[text()='Xác nhận hủy']
${button_thay_doi_bo_cuc_hien_thi}          //button[text()='Thay đổi']
${button_luu_nhap}                          //*[text()='Lưu nháp']/parent::button
${button_van_ban}                           //*[text()='Văn bản']
${button_hinh_anh}                          //*[text()='Hình ảnh']
${option_dau_trang_kieu_1}                  //p[text()='Đầu trang kiểu 1']
${option_dau_trang_kieu_2}                  //p[text()='Đầu trang kiểu 2']
${option_dau_trang_kieu_3}                  //p[text()='Đầu trang kiểu 3']
${option_dau_trang_kieu_4}                  //p[text()='Đầu trang kiểu 4']
${dropdown_list_font_chu}                   //p[text()='Phông chữ']/following-sibling::div//p
${input_textbox_font_size}                  //p[text()='Cỡ chữ']/following-sibling::div//input[@type='text']
${input_textbox_noi_dung_logotext}          //p[text()='Nội dung']/following-sibling::div//input[@type="text" and @maxlength="50"]
${button_chon_mau}                          //button[text()='Chọn màu']
${background_color}                         //div[@class="rcp-saturation"]
${mau_chu}                                  //p[text()='Màu chữ']/following-sibling::div/div[1]
${input_textbox_hotline}                    //input[@placeholder='Nhập số điện thoại']
${thong_tin_cua_hang}                       //p[text()='Thông tin cửa hàng']
${dropdown_button_logo}                     //p[text()='Logo']/parent::div/following-sibling::div
${dropdown_button_hotline}                  //p[text()='Hotline']/parent::div/following-sibling::div
${button_pb_header_back}                    //*[text()='Đầu trang']/preceding-sibling::button
*** Keywords ***
Chọn bố cục hiển thị là đầu trang kiểu 1
    run keyword and ignore error    Click button thay đổi bố cục hiển thị
    wait element and click    ${option_dau_trang_kieu_1}

Chọn bố cục hiển thị là đầu trang kiểu 2
    run keyword and ignore error    Click button thay đổi bố cục hiển thị
    wait element and click    ${option_dau_trang_kieu_2}

Chọn bố cục hiển thị là đầu trang kiểu 3
    run keyword and ignore error    Click button thay đổi bố cục hiển thị
    wait element and click    ${option_dau_trang_kieu_3}

Chọn bố cục hiển thị là đầu trang kiểu 4
    run keyword and ignore error    Click button thay đổi bố cục hiển thị
    wait element and click    ${option_dau_trang_kieu_4}

Click button header back
    wait element and click    ${button_pb_header_back}

Click button close hủy chỉnh sửa
    wait element and click    ${button_close_huy_chinh_sua}

Click button xác nhận hủy
    wait element and click    ${button_xac_nhan_huy}

Click button thay đổi bố cục hiển thị
    wait element and click    ${button_thay_doi_bo_cuc_hien_thi}

Click button lưu
    wait element and click    ${button_luu_nhap}

Show nội dung chỉnh sửa logo
    ${value}    Get CSS Property Value      ${button_van_ban}    visibility
    run keyword if    '${value}'!='visible'    wait element and click    ${dropdown_button_logo}

Show nội dung chỉnh sửa hotline
    ${value}    Get CSS Property Value      ${input_textbox_hotline}    visibility
    run keyword if    '${value}'!='visible'    wait element and click    ${dropdown_button_hotline}

Click button văn bản
    wait element and click    ${button_van_ban}

Click button hình ảnh
    wait element and click    ${button_hinh_anh}

Chọn font chữ cho logo text
    [Arguments]    ${font}=Bungee
    wait element and click      ${dropdown_list_font_chu}
    scroll element into view    //li/p[text()='${font}']
    wait element and click      //li/p[text()='${font}']
    set test variable    ${font}

Chọn cỡ chữ cho logo text
    [Arguments]    ${font_size}=random
    ${random}    Evaluate    random.sample(range(16, 32), 1)    random
    ${font_size}    set variable if    '${font_size}'=='random'    ${random}    ${font_size}
    set test variable    ${font_size}    ${font_size}[0]
    click element    ${input_textbox_font_size}
    Press Keys      ${input_textbox_font_size}      CTRL+a
    sleep    0.5s
    press keys    None    BACKSPACE
    wait element and input text    ${input_textbox_font_size}    ${font_size}

Đổi màu logo text
    wait element and click    ${button_chon_mau}
    ${x}    Evaluate    random.sample(range(10, 30), 1)    random
    ${y}    Evaluate    random.sample(range(10, 30), 1)    random
    click element at coordinates    ${background_color}    ${x}[0]    ${y}[0]
    ${text_color}    Get CSS Property Value       ${mau_chu}       background-color
    press keys    None    ESC
    set test variable    ${text_color}    ${text_color}

Nhập thông tin hotline cửa hàng
    [Arguments]    ${sdt}=random
    ${random}    generate random string    7    [NUMBERS]
    ${hotline}    set variable if    '${sdt}'=='random'    090${random}    ${sdt}
    scroll element into view    ${input_textbox_hotline}
    wait element and click    ${input_textbox_hotline}
    Press Keys      ${input_textbox_hotline}      CTRL+a
    sleep    0.5s
    press keys    None    BACKSPACE
    wait element and input text    ${input_textbox_hotline}    ${hotline}
    set test variable    ${hotline}    ${hotline}

Sửa nội dung logo text
    [Arguments]    ${noi_dung_logo_text}=random
    ${random}    generate random string    3    [NUMBERS]
    ${noi_dung_logo_text}    set variable if    '${noi_dung_logo_text}'=='random'    ${random}       ${noi_dung_logo_text}
    Press Keys      ${input_textbox_noi_dung_logotext}      CTRL+a
    sleep    1s
    press keys    None    BACKSPACE
    wait element and input text    ${input_textbox_noi_dung_logotext}    Cửa hàng ${random}
    set test variable    ${noi_dung_logo_text}    Cửa hàng ${random}