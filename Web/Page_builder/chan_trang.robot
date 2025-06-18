*** Settings ***
Resource    ../../Common/Lib/import.robot
Resource    ../../Web/Kiot_viet/thiet_lap_website.robot
*** Variables ***
${button_pb_chan_trang_back}                    //*[text()='Chân trang']/preceding-sibling::button
${button_back_chon_bo_cuc}                      //*[text()='Chọn bố cục']/preceding-sibling::button
${button_thay_doi_bo_cuc_hien_thi}              //button[text()='Thay đổi']
${toggle_bat_tat_logo_thuong_hieu}              //input[contains(@class,"PrivateSwitchBase-input")]/parent::span/parent::span
${popup_huy_chinh_sua}                          //*[text()='Hủy chỉnh sửa']
${button_dong}                                  //button[text()='Đóng']
${button_xac_nhan_huy}                          //button[text()='Xác nhận hủy']
${checkbox_hien_thi_mo_ta_dich_vu}              //*[text()='Hiển thị mô tả dịch vụ']/preceding-sibling::span/input
${button_chon_anh}                              //button[text()='Chọn ảnh']
${chan_trang_kieu_1}                            //*[text()='Chân trang kiểu 1']
${chan_trang_kieu_2}                            //*[text()='Chân trang kiểu 2']
${chan_trang_kieu_3}                            //*[text()='Chân trang kiểu 3']
${button_back_chon_bo_cuc}                      //*[text()='Chọn bố cục']/preceding-sibling::button
${chan_trang_kieu_1_checked}                    //*[text()='Chân trang kiểu 1']/parent::div/following-sibling::div//input[@checked]
${iframe_ban_quyen}                             //iframe[@id="content-blog_ifr"]
${input_textbox_ban_quyen}                      //*[@class='mce-content-body ']
${button_mo_rong_ban_quyen}                     //*[text()='Bản quyền']/parent::div/following-sibling::button
${input_textbox_sdt}                            //input[@name='contactInfo.phone']
${input_textbox_facebook}                       //input[@name='contactInfo.facebook_url']
${input_textbox_zalo}                           //input[@name='contactInfo.zalo_url']
${input_textbox_email}                          //input[@name='contactInfo.email']
${dropdown_thong_tin_lien_he}                   //p[text()='Thông tin liên hệ']/parent::div//following-sibling::div
${input_textbox_tieu_de_menu_dieu_huong}        //input[@placeholder="Nhập tiêu đề menu điều hướng"]
${dropdown_tieu_de_menu_dieu_huong}             //p[text()='Tiêu đề menu điều hướng']/parent::div//following-sibling::div
${button_chon_anh_1}                            (//button[text()='Chọn ảnh'])[last()]
${button_them_anh_1}                            (//*[text()='Thêm ảnh'])[last()]
${tab_kho_anh_mau}                              //button[text()='Kho ảnh mẫu']
${dropdown_banner_slide}                        //*[contains(text(),'Banner slide')]/parent::div/following-sibling::div
${anh_avar_slide1_pb}                           (//*[@class="MuiAccordion-region"]//img)[1]
${dropdown_button_nen}                          //p[text()='Nền']/following-sibling::div/button
*** Keywords ***
Click button back chân trang
    wait element and click    ${button_pb_chan_trang_back}

Click button đóng trong popup hủy chỉnh sửa
    ${check}  run keyword and return status    page should contain element    ${popup_huy_chinh_sua}
    run keyword if    ${check}    wait element and click    ${button_dong}

Click button xác nhận hủy trong popup hủy chỉnh sửa
    ${check}  run keyword and return status    page should contain element    ${popup_huy_chinh_sua}
    run keyword if    ${check}    wait element and click    ${button_xac_nhan_huy}

Click button thay đổi bố cục hiển thị
    wait element and click    ${button_thay_doi_bo_cuc_hien_thi}

Chọn bố cục hiển thị là chân trang kiểu 1
    run keyword and ignore error    Click button thay đổi bố cục hiển thị
    wait element and click     ${chan_trang_kieu_1}

Chọn bố cục hiển thị là chân trang kiểu 2
    run keyword and ignore error    Click button thay đổi bố cục hiển thị
    wait element and click     ${chan_trang_kieu_2}

Chọn bố cục hiển thị là chân trang kiểu 3
    run keyword and ignore error    Click button thay đổi bố cục hiển thị
    wait element and click     ${chan_trang_kieu_3}

Click button back chọn bố cục
    wait element and click    ${button_back_chon_bo_cuc}

Click button chọn ảnh
    wait element and click    ${button_chon_anh}

Sửa thông tin liên hệ pattern chân trang
    [Arguments]    ${sdt}=random        ${facebook}=random       ${zalo}=random       ${email}=random
    ${value}    Get CSS Property Value      ${input_textbox_sdt}    visibility
    run keyword if    '${value}'=='hidden'    wait element and click    ${dropdown_thong_tin_lien_he}
    ${sdt}          Sửa thông tin số điện thoại
    ${facebook}     Sửa thông tin facebook
    ${zalo}         Sửa thông tin zalo
    set test variable    ${email}    none
    ${email}        run keyword if    '${platform}'=='retail'     Sửa thông tin email
    set test variable   ${sdt}          ${sdt}
    set test variable   ${facebook}     ${facebook}
    set test variable   ${zalo}         ${zalo}
    ${email}        run keyword if    '${platform}'=='retail'    set test variable   ${email}        ${email}

Sửa thông tin số điện thoại
    [Arguments]    ${sdt}=random
    ${text}                  generate random string      7    [NUMBERS]
    ${sdt}    set variable if     '${sdt}'!='random'      ${sdt}     ${text}
    ${sdt}    catenate    090${sdt}
    wait element and click    ${input_textbox_sdt}
    Press Keys      ${input_textbox_sdt}      CTRL+a
    sleep    1s
    press keys    None    BACKSPACE
    wait element and input text    ${input_textbox_sdt}    ${sdt}
    [Return]    ${sdt}

Sửa thông tin facebook
    [Arguments]    ${noi_dung}=random
    ${text}                  generate random string      20    [LETTERS][NUMBERS]
    ${noi_dung}    set variable if     '${noi_dung}'!='random'      ${noi_dung}     ${text}
    ${facebook}    catenate    https://www.facebook.com/${noi_dung}
    Press Keys      ${input_textbox_facebook}      CTRL+a
    sleep    0.5s
    press keys    None    BACKSPACE
    wait element and input text    ${input_textbox_facebook}    ${facebook}
    [Return]    ${facebook}

Sửa thông tin zalo
    [Arguments]    ${zalo}=random
    ${text}                  generate random string      7    [NUMBERS]
    ${zalo}    set variable if     '${zalo}'!='random'      ${zalo}     ${text}
    ${zalo}    catenate    090${zalo}
    Press Keys      ${input_textbox_zalo}      CTRL+a
    sleep    0.5s
    press keys    None    BACKSPACE
    wait element and input text    ${input_textbox_zalo}    ${zalo}
    [Return]    ${zalo}

Sửa thông tin email
    [Arguments]    ${noi_dung}=random
    ${text}                  generate random string      20    [LETTERS][NUMBERS]
    ${noi_dung}    set variable if     '${noi_dung}'!='random'      ${noi_dung}     ${text}
    ${email}    catenate    ${noi_dung}@gmail.com
    Press Keys      ${input_textbox_email}      CTRL+a
    sleep    0.5s
    press keys    None    BACKSPACE
    wait element and input text    ${input_textbox_email}    ${email}
    [Return]    ${email}

Chọn 1 bố cục khác với bố cục đang sử dụng
    ${check}    run keyword and return status     page should contain element      ${chan_trang_kieu_1_checked}
    run keyword if    ${check}    wait element and click    ${chan_trang_kieu_2}
    run keyword if    '${check}'=='False'    wait element and click    ${chan_trang_kieu_1}

Click input textbox bản quyền
    Kiểm tra textbox bản quyền đang ẩn và ấn button mở textbox bản quyền
    select frame              ${iframe_ban_quyen}
    wait element and click    ${input_textbox_ban_quyen}

Kiểm tra textbox bản quyền đang ẩn và ấn button mở textbox bản quyền
    ${check}    run keyword and return status    page should contain element    //div[contains(@class,'MuiCollapse-hidden')]
    run keyword if    '${check}'=='True'       wait element and click    ${button_mo_rong_ban_quyen}

Sửa bản quyền pattern chân trang
    [Arguments]    ${noi_dung}=random
    Click input textbox bản quyền
    ${text}                  generate random string      20    [LETTERS][NUMBERS]
    ${noi_dung}    set variable if     '${noi_dung}'!='random'      ${noi_dung}     ${text}
    ${ban_quyen}    catenate    ${noi_dung}
    Clear Element Text    ${input_textbox_ban_quyen}
    input text    ${input_textbox_ban_quyen}    ${ban_quyen}
    capture page screenshot
    unselect frame
    set test variable    ${ban_quyen}    ${ban_quyen}

Sửa tiêu đề menu điều hướng
    [Arguments]    ${tieu_de}=random
    scroll element into view    ${dropdown_tieu_de_menu_dieu_huong}
    ${value}    Get CSS Property Value      ${input_textbox_tieu_de_menu_dieu_huong}    visibility
    run keyword if    '${value}'=='hidden'    wait element and click    ${dropdown_tieu_de_menu_dieu_huong}
    ${text}                  generate random string      20    [LETTERS][NUMBERS]
    ${tieu_de}    set variable if     '${tieu_de}'!='random'      ${tieu_de}     ${text}
    ${tieu_de}    catenate    Tiêu đề menu điều hướng ${tieu_de}
    scroll element into view    ${input_textbox_tieu_de_menu_dieu_huong}
    Input new text    ${input_textbox_tieu_de_menu_dieu_huong}    ${tieu_de}
    set test variable    ${tieu_de}    ${tieu_de}

Thay ảnh slide 1 pattern chân trang
    ${value}    Get CSS Property Value    ${button_them_anh_1}    visibility
    run keyword if    '${value}'=='hidden'    wait element and click    ${dropdown_banner_slide}
    wait element and click    ${button_them_anh_1}
    wait element and click    ${button_chon_anh_1}
    wait until element is visible    ${tab_kho_anh_mau}

Lấy link hình ảnh slide 1 trong pattern chân trang ở page builder
    ${link}     get element attribute    ${anh_avar_slide1_pb}     src
    set test variable       ${link}      ${link}

Click button dropdown-list Nền
    wait element and click    ${dropdown_button_nen}

Click button dropdown-list banner slide ảnh
    wait element and click    ${dropdown_banner_slide}