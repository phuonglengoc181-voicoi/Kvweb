*** Settings ***
Resource    ../../Common/Lib/import.robot
Resource    ../../Api/import_api.robot

*** Variables ***
${button_tao_bai_viet}                          //p[text()='Tạo bài viết']
${button_luu_thay_doi}                          //button[text()='Lưu thay đổi']

*** Keywords ***
Click button tạo bài viết
    wait element and click    ${button_tao_bai_viet}

Click button lưu thay đổi
    wait element and click    ${button_luu_thay_doi}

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

Xóa danh mục bài viết theo tên danh mục
    [Arguments]    ${ten_danh_muc}
    wait element and click    //p[text()='${ten_danh_muc}']/ancestor::tr/td//*[text()='Xóa']
    wait element and click    ${button_xoa}
    page should contain element    ${popup_xoa_danh_muc_bai_viet_thanh_cong}











