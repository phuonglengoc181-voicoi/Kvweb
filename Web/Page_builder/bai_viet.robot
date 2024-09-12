*** Settings ***
Resource    ../../Common/Lib/import.robot
Resource    ../Retail/theme.robot
Resource    ../Retail/kvpos.robot
*** Variables ***
${button_pb_danh_gia_back}                          //*[text()='Đánh giá']/preceding-sibling::button
${button_thay_doi_bo_cuc_hien_thi}                  //button[text()='Thay đổi']
${input_textbox_tieu_de_bai_viet}                   //input[@name='blogPostSettings.title']
${title_hien_thi_bai_viet}                          //p[text()='Hệ thống sẽ hiển thị bài viết có trạng thái “Hiển thị”']
${button_quan_ly_danh_sach_bai_viet}                //button[text()='Quản lý danh sách bài viết']
*** Keywords ***
Click button back pattern đánh giá
    wait element and click    ${button_pb_danh_gia_back}

Click button thay đổi bố cục hiển thị
    wait element and click    ${button_thay_doi_bo_cuc_hien_thi}

Chọn kiểu bố cục hiển thị pattern bài viết
    [Arguments]    ${kieu_bo_cuc}
    run keyword and ignore error    Click button thay đổi bố cục hiển thị
    wait element and click    ${kieu_bo_cuc}

Sửa tiêu đề pattern bài viết
    [Arguments]    ${noi_dung}=random
    ${text}                  generate random string      20    [LETTERS][NUMBERS]
    ${noi_dung}    set variable if     '${noi_dung}'!='random'      ${noi_dung}     ${text}
    set test variable           ${tieu_de}     ${noi_dung}
    Press Keys      ${input_textbox_tieu_de_bai_viet}      CTRL+a
    sleep    0.5s
    press keys    None    BACKSPACE
    wait element and input text    ${input_textbox_tieu_de_bai_viet}    ${tieu_de}

Kiểm tra có hiển thị title chú thích hiển thị bài viết
    page should contain element     ${title_hien_thi_bai_viet}

Click button 'quản lý danh sách bài viết'
    wait element and click    ${button_quan_ly_danh_sach_bai_viet}
