*** Settings ***
Resource    ../../Common/Lib/import.robot
Resource    ../../Api/import_api.robot
Resource    ../../Web/Kiot_viet/thiet_lap_website.robot

*** Variables ***
${button_tao_bai_viet}                          //*[text()='Tạo bài viết']
${button_luu_thay_doi_danh_sach_bai_viet}       //*[text()='Lưu thay đổi']
${textbox_nhap_tieu_de}                         //*[@placeholder='Nhập tiêu đề']
${iframe_noi_dung_bai_viet}                     //iframe[@id='content-blog_ifr']
${textbox_nhap_noi_dung_bai_viet}               //*[@data-mce-placeholder='Nhập nội dung']
${button_confirm_xoa_bai_viet}                  //p[text()='Xóa']

*** Keywords ***
Click button tạo bài viết
    wait element and click    ${button_tao_bai_viet}

Click button lưu thay đổi danh sách bài viết
    wait element and click    ${button_luu_thay_doi_danh_sach_bai_viet}

Tạo bài viết mới
    [Arguments]    ${ten_bai_viet}=random
    ${random}     generate random string     10     [LETTERS][NUMBERS]
    ${ten_bai_viet}     set variable if        '${ten_bai_viet}'=='random'    ${random}       ${ten_bai_viet}
    set test variable       ${ten_bai_viet}     ${ten_bai_viet}
    Click button tạo bài viết
    Wait Element And Input Text     ${textbox_nhap_tieu_de}      ${ten_bai_viet}
    Click dropdown-list danh mục và chọn danh mục đầu tiên trong danh sách
    Nhập nội dung bài viết
    Click button lưu thay đổi danh sách bài viết
    page should contain element    //*[text()='${ten_bai_viet}']

Click dropdown-list danh mục và chọn danh mục đầu tiên trong danh sách
    wait element and click    //*[@aria-haspopup='listbox']
    wait element and click    (//ul)[last()]/li[1]

Nhập nội dung bài viết
    [Arguments]    ${noi_dung_bai_viet}=random
    ${random}     generate random string     10     [LETTERS][NUMBERS]
    ${noi_dung_bai_viet}     set variable if        '${noi_dung_bai_viet}'=='random'    ${random}       ${noi_dung_bai_viet}
    set test variable       ${noi_dung_bai_viet}     ${noi_dung_bai_viet}
    Select iframe       ${iframe_noi_dung_bai_viet}
    Wait Element And Input Text     ${textbox_nhap_noi_dung_bai_viet}      ${noi_dung_bai_viet}
    unselect frame

Click button confirm xóa bài viết
    wait element and click    ${button_confirm_xoa_bai_viet}

Sửa tên bài viết
    [Arguments]    ${ten_bai_viet_cu}           ${ten_bai_viet_moi}=random
    ${random}     generate random string     10     [LETTERS][NUMBERS]
    ${ten_bai_viet_moi}     set variable if        '${ten_bai_viet_moi}'=='random'    ${random}       ${ten_bai_viet_moi}
    wait element and click    (//p[text()='${ten_bai_viet_cu}']/ancestor::tr/td)[last()]//button[2]
    wait element and click    ${textbox_nhap_tieu_de}
    Clear text using JS       ${textbox_nhap_tieu_de}
    wait element and input text    ${textbox_nhap_tieu_de}       ${ten_bai_viet_moi}
    Click button lưu thay đổi danh sách bài viết

#Xóa danh mục bài viết theo tên danh mục
#    [Arguments]    ${ten_danh_muc}
#    wait element and click    //p[text()='${ten_danh_muc}']/ancestor::tr/td//*[text()='Xóa']
#    wait element and click    ${button_xoa}
#    page should contain element    ${popup_xoa_danh_muc_bai_viet_thanh_cong}

Click trạng thái ẩn/hiện của bài viết đầu tiên trong danh sách
    wait element and click    (//tr)[2]//*[text()='Hiển thị'] | (//tr)[2]//*[text()='Ẩn']

Click button xóa bài viết đầu tiên trong danh sách
    wait element and click    (//tr)[2]//td[6]//button[1]

Click button chỉnh sửa bài viết đầu tiên trong danh sách
    wait element and click    (//tr)[2]//td[6]//button[2]

Sửa tên bài viết đầu tiên trong danh sách
    [Arguments]    ${ten_bai_viet_moi}=random
    Click button chỉnh sửa bài viết đầu tiên trong danh sách
    ${random}     generate random string     10     [LETTERS][NUMBERS]
    ${ten_bai_viet_moi}     set variable if        '${ten_bai_viet_moi}'=='random'    ${random}       ${ten_bai_viet_moi}
    wait element and click    ${textbox_nhap_tieu_de}
    Clear text using JS       ${textbox_nhap_tieu_de}
    wait element and input text    ${textbox_nhap_tieu_de}       ${ten_bai_viet_moi}
    Click button lưu thay đổi danh sách bài viết













