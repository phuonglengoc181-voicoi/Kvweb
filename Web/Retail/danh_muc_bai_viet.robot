*** Settings ***
Resource    ../../Common/Lib/import.robot
Resource    ../../Api/import_api.robot

*** Variables ***
${button_tao_danh_muc}                          //p[text()='Tạo danh mục']
${button_sua_danh_muc_dau_tien}                 (//p[text()='Sửa'])[1]
${button_xóa_danh_muc_dau_tien}                 (//p[text()='Xóa'])[1]
${textbox_nhap_thong_tin_danh_muc}              //input[@placeholder='Nhập tên danh mục']
${button_luu}                                   //button[text()='Lưu']
${button_xoa}                                   //button[text()='Xóa']
${popup_xoa_danh_muc_bai_viet_thanh_cong}       //p[text()='Xóa danh mục bài viết thành công']
*** Keywords ***
Click button tạo danh mục
    wait element and click    ${button_tao_danh_muc}

Click button sửa danh mục đầu tiên trong bảng
    wait element and click    ${button_sua_danh_muc_dau_tien}

Click button xóa danh mục đầu tiên trong bảng
    wait element and click    ${button_xóa_danh_muc_dau_tien}

Click button lưu
    wait element and click    ${button_luu}

Tạo danh mục bài viết
    [Arguments]    ${ten_danh_muc}=random
    ${random}     generate random string     10     [LETTERS][NUMBERS]
    ${ten_danh_muc}     set variable if        '${ten_danh_muc}'=='random'    ${random}       ${ten_danh_muc}
    set test variable       ${ten_danh_muc}     ${ten_danh_muc}
    Click button tạo danh mục
    Wait Element And Input Text     ${textbox_nhap_thong_tin_danh_muc}      ${ten_danh_muc}
    Click button lưu

Sửa danh mục bài viết theo tên danh mục
    [Arguments]    ${ten_danh_muc_cu}           ${ten_danh_muc_moi}=random
    ${random}     generate random string     10     [LETTERS][NUMBERS]
    ${ten_danh_muc_moi}     set variable if        '${ten_danh_muc_moi}'=='random'    ${random}       ${ten_danh_muc_moi}
    wait element and click    //p[text()='${ten_danh_muc_cu}']/ancestor::tr/td//*[text()='Sửa']
    wait element and click    ${textbox_nhap_thong_tin_danh_muc}
    Clear text using JS       ${textbox_nhap_thong_tin_danh_muc}
    wait element and input text    ${textbox_nhap_thong_tin_danh_muc}       ${ten_danh_muc_moi}
    Click button lưu
    set test variable    ${ten_danh_muc_moi}    ${ten_danh_muc_moi}

Xóa danh mục bài viết theo tên danh mục
    [Arguments]    ${ten_danh_muc}
    wait element and click    //p[text()='${ten_danh_muc}']/ancestor::tr/td//*[text()='Xóa']
    wait element and click    ${button_xoa}
    page should contain element    ${popup_xoa_danh_muc_bai_viet_thanh_cong}











