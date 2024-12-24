*** Settings ***
Resource    ../../Common/Lib/import.robot
Resource    ../../Api/import_api.robot

*** Variables ***
${button_tao_popup}                          //*[text()='Tạo popup']
${button_sua_popup_dau_tien}                 (//p[text()='Sửa'])[1]
${button_xóa_popup_dau_tien}                 (//p[text()='Xóa'])[1]
${button_luu_thay_doi_popup}                 //*[text()='Lưu']
${textbox_ten_popup}                         //input[@name='name']
${button_chon_anh}                           //button[text()='Chọn ảnh']
${hình_anh_dau_tien_trong_anh_cua_toi}       (//*[contains(@alt,'.jpg')])[1]
${button_su_dung}                            //button[text()='Sử dụng']
${button_luu}                                (//*[text()='Lưu'])[last()]
${icon_calendar_ngay_bat_dau}                //label[text()='Ngày bắt đầu']/following-sibling::*//button
${icon_calendar_ngay_ket_thuc}               //label[text()='Ngày kết thúc']/following-sibling::*//button
${number_29_in_calendar}                     //button[text()='29']
${button_OK}                                 //button[text()='OK']
${button_confirm_xoa}                        //button[text()='Xóa']
${toast_xoa_popup_thanh_cong}                //p[text()='Xóa popup thành công']
${toast_tao_popup_thanh_cong}                //*[text()='Tạo popup thành công']
${title_cat_anh}                             //*[text()='Cắt ảnh']
*** Keywords ***
Click button tạo popup
    wait element and click    ${button_tao_popup}

Click button sửa popup đầu tiên trong bảng
    wait element and click    ${button_sua_popup_dau_tien}

Click button xóa popup đầu tiên trong bảng
    wait element and click    ${button_xóa_popup_dau_tien}

Click button lưu thay đổi popup
    sleep    5s
    Click element using JS    ${button_luu_thay_doi_popup}
    wait until page does not contain    ${toast_tao_popup_thanh_cong}

Chọn hình ảnh tạo popup
    wait element and click    ${button_chon_anh}
    wait element and click    ${hình_anh_dau_tien_trong_anh_cua_toi}
    wait element and click    ${button_su_dung}
    sleep    2s
    wait until element is visible    ${button_luu}
    sleep    2s
    click element using js    ${button_luu}
    wait until page does not contain element    ${title_cat_anh}    60s

Thiết lập hiển thị popup là ngày 29
    Chọn ngày bắt đầu thiết lập hiển thị là ngày 29
    sleep    1s
    Chọn ngày kết thúc thiết lập hiển thị là ngày 29
    sleep    1s

Chọn ngày bắt đầu thiết lập hiển thị là ngày 29
    Click element using JS    ${icon_calendar_ngay_bat_dau}
    wait element and click    ${number_29_in_calendar}
    wait element and click    ${button_OK}

Chọn ngày kết thúc thiết lập hiển thị là ngày 29
    Click element using JS    ${icon_calendar_ngay_ket_thuc}
    wait element and click    ${number_29_in_calendar}
    wait element and click    ${button_OK}

Tạo popup mới
    [Arguments]    ${ten_popup}=random
    Click button tạo popup
    Chọn hình ảnh tạo popup
#    Thiết lập hiển thị popup là ngày 29
    ${random}     generate random string     10     [LETTERS][NUMBERS]
    ${ten_popup}     set variable if        '${ten_popup}'=='random'    ${random}       ${ten_popup}
    set test variable       ${ten_popup}     ${ten_popup}
    wait element and input text    ${textbox_ten_popup}     ${ten_popup}
    Click button lưu thay đổi popup

Xóa popup theo tên popup
    [Arguments]    ${ten_popup}
    wait element and click    //p[text()='${ten_popup}']/ancestor::tr//*[text()='Xóa']
    wait element and click    ${button_confirm_xoa}
    page should contain element    ${toast_xoa_popup_thanh_cong}

Sửa tên popup và ấn lưu chỉnh sửa
    [Arguments]    ${ten_popup}=random
    ${random}     generate random string     10     [LETTERS][NUMBERS]
    ${ten_popup}     set variable if        '${ten_popup}'=='random'    ${random}       ${ten_popup}
    set test variable       ${ten_popup}     ${ten_popup}
    wait element and input text     ${textbox_ten_popup}     ${ten_popup}
    wait element and click    ${button_luu}
    page should contain element    ${toast_tao_popup_thanh_cong}









