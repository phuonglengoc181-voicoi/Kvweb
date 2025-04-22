*** Settings ***
Resource    ../../Common/Lib/import.robot
Resource    ../Retail/theme.robot
Resource    ../Retail/kvpos.robot
*** Variables ***
${toggle_pb_topbanner_display}                  //*[text()='Banner top']/parent::div/following-sibling::span
${button_xac_nhan_huy}                          //button[text()='Xác nhận hủy']
${title_popup_huy_chinh_sua}                    //p[text()='Hủy chỉnh sửa']
${title_bo_cuc_hien_thi}                        //p[text()='Bố cục hiển thị']
${button_dong}                                  //button[text()='Đóng']
${button_thay_doi_bo_cuc_hien_thi}              //button[text()='Thay đổi']
${bo_cuc_banner_hinh_ảnh}                       //*[text()='Banner hình ảnh']
${bo_cuc_banner_van_ban}                        //*[text()='Banner văn bản']
${button_luu_nhap}                              //*[text()='Lưu nháp']/parent::button
${button_bat_noi_dung}                          //button[text()='Bật nội dung']
${toast_luu_nhap_thanh_cong}                    //p[text()='Lưu nháp thành công']
${section_banner_top}                           //div[@id='section-banner-top']
${checkbox_chay_slide_checked}                  //p[text()='Chạy slide']/preceding-sibling::span/input[@checked]
${checkbox_chay_slide}                          //p[text()='Chạy slide']/preceding-sibling::span/input
${button_chon_mau_van_ban}                      //p[text()='Màu văn bản']/following-sibling::div//button
${button_chon_mau_van_ban}                      //p[text()='Màu văn bản']/following-sibling::div//button
${background_color}                             //div[@class="rcp-saturation"]
${con_tro_chon_mau_background}                  //div[@class='rcp-saturation-cursor']
${mau_nen_banner_top}                           //p[text()='Màu nền']/following-sibling::div/div[1]
${mau_van_ban_banner_top}                       //p[text()='Màu văn bản']/following-sibling::div/div[1]
${input_textbox_noi_dung_banner_top}            //*[text()='Nội dung']/following-sibling::div//textarea[1]
${input_textbox_nhap_duong_dan_banner_top}      //input[@placeholder='Nhập đường dẫn https']
${button_pb_topbanner_back}                     //*[text()='Banner top']/preceding-sibling::button
${button_chon_anh_banner_top}                   //button[text()='Chọn ảnh']
${button_chon_mau_banner_top}                   //*[text()='Màu nền']/following-sibling::*//button[text()='Chọn màu']
${button_chon_mau_van_ban}                      //*[text()='Màu văn bản']/following-sibling::*//button[text()='Chọn màu']
${button_chon_anh}                              //button[text()='Chọn ảnh']
${dropdown_button_hinh_anh}                     //p[text()='Hình ảnh']/following-sibling::div//button
${tab_kho_anh_mau}                              //button[text()='Kho ảnh mẫu']
${title_duong_dan_ko_dung_dinh_dang}            //*[text()='Đường dẫn không đúng định dạng']
${banner_top_image_preview}                     //*[@alt="banner-top-image"]
*** Keywords ***
Click button top banner back
    wait element and click    ${button_pb_topbanner_back}

Click toggle top banner display
    wait element and click    ${toggle_pb_topbanner_display}

Kiểm tra hiển thị popup hủy chỉnh sửa và click button xác nhận hủy
    wait until page contains element    ${title_popup_huy_chinh_sua}
    wait element and click              ${button_xac_nhan_huy}

Kiểm tra hiển thị popup hủy chỉnh sửa và click button đóng
    wait until page contains element    ${title_popup_huy_chinh_sua}
    wait element and click              ${button_dong}

Click button thay đổi bố cục hiển thị
    wait element and click    ${button_thay_doi_bo_cuc_hien_thi}

Kiểm tra hiển thị Bố cục Văn bản và Bố cục Hình ảnh
    page should contain element    ${bo_cuc_banner_hinh_ảnh}
    page should contain element    ${bo_cuc_banner_van_ban}

Chọn bố cục hiển thị là banner hình ảnh
    Click button thay đổi bố cục hiển thị
    wait element and click    ${bo_cuc_banner_hinh_ảnh}

Chọn bố cục hiển thị là banner văn bản
    Click button thay đổi bố cục hiển thị
    wait element and click    ${bo_cuc_banner_van_ban}

Kiểm tra Hiển thị mặc định các nội dung thiết lập banner hình ảnh
    page should contain element    ${button_chon_anh_banner_top}
    page should contain element    ${button_chon_mau_banner_top}
    page should contain element    ${input_textbox_nhap_duong_dan_banner_top}

Kiểm tra Hiển thị mặc định các nội dung thiết lập banner văn bản
    page should contain element    ${input_textbox_noi_dung_banner_top}
    page should contain element    ${button_chon_mau_van_ban}
    page should contain element    ${input_textbox_nhap_duong_dan_banner_top}
    page should contain element    ${button_chon_mau_banner_top}

Click button đổi màu nền
    wait element and click    ${button_chon_mau_banner_top}

Click button đổi màu văn bản
    wait element and click    ${button_chon_mau_van_ban}

Click button lưu
    wait element and click    ${button_luu_nhap}
    element should be visible    ${toast_luu_nhap_thanh_cong}

Đổi màu văn bản banner top
    wait element and click    ${button_chon_mau_van_ban}
    ${x}    Evaluate    random.sample(range(10, 30), 1)    random
    ${y}    Evaluate    random.sample(range(10, 30), 1)    random
    click element at coordinates    ${background_color}    ${x}[0]    ${y}[0]
    ${mau_van_ban_banner_top_pb}    Get CSS Property Value       ${mau_van_ban_banner_top}       background-color
    Press Keys    None   ESC
    set test variable    ${mau_van_ban_banner_top_pb}    ${mau_van_ban_banner_top_pb}

Kiểm tra banner top đang bật thì click togger để tắt banner top
    ${check}    run keyword and return status    page should contain element    ${button_bat_noi_dung}
    run keyword if    '${check}'=='False'    Click toggle top banner display

Kiểm tra banner top đang tắt thì click togger để bật banner top
    ${check}    run keyword and return status    page should contain element    ${button_bat_noi_dung}
    run keyword if    '${check}'=='True'    Click toggle top banner display

Click button bật nội dung
    wait element and click    ${button_bat_noi_dung}

Kiểm tra tính năng chạy slide đang bật
    ${check}    run keyword and return status    page should contain element    ${checkbox_chay_slide_checked}
    run keyword if    '${check}'=='False'    click element      ${checkbox_chay_slide}
    run keyword if    '${check}'=='False'    Click button áp dụng trong page builder

Sửa nội dung văn bản banner top
    [Arguments]    ${noi_dung}=random
    ${text}                  generate random string      20    [LETTERS][NUMBERS]
    ${noi_dung}    set variable if     '${noi_dung}'!='random'      ${noi_dung}     ${text}
    set test variable           ${noi_dung}     ${noi_dung}
    Press Keys      ${input_textbox_noi_dung_banner_top}      CTRL+a
    sleep    0.5s
    press keys    None    BACKSPACE
    wait element and input text    ${input_textbox_noi_dung_banner_top}    ${noi_dung}

Nhập link đường dẫn không hợp lệ và kiểm tra hệ thống báo lỗi: "Đường dẫn không đúng định dạng"
    Press Keys      ${input_textbox_nhap_duong_dan_banner_top}      CTRL+a
    sleep    0.5s
    press keys    None    BACKSPACE
    wait element and input text    ${input_textbox_nhap_duong_dan_banner_top}     www.example.com
    wait until element is visible    ${title_duong_dan_ko_dung_dinh_dang}

Nhập link đường dẫn trong banner top
    [Arguments]    ${link}=https://dantri.com.vn/
    Press Keys      ${input_textbox_nhap_duong_dan_banner_top}      CTRL+a
    sleep    0.5s
    press keys    None    BACKSPACE
    wait element and input text    ${input_textbox_nhap_duong_dan_banner_top}    ${link}
    set test variable    ${link}    ${link}

Kiểm tra bố cục hiển thị Banner top đang là Banner văn bản
    ${check}    run keyword and return status    page should contain element    ${checkbox_chay_slide}
    run keyword if    '${check}'=='False'        Chọn bố cục hiển thị là banner văn bản
    run keyword if    '${check}'=='False'        Click button top banner back

Kiểm tra hiển thị toggle On/Off và Button Thay đổi
    page should contain element    ${toggle_pb_topbanner_display}
    page should contain element    ${button_thay_doi_bo_cuc_hien_thi}

Kiểm tra xuất hiện button Bật nội dung và Button Lưu Nháp, toggle Off bị disable
    page should contain element    ${button_bat_noi_dung}
    page should contain element    ${button_luu_nhap}

Kiểm tra không có button Bật nội dung
    page should not contain element    ${button_bat_noi_dung}

Click button chọn ảnh banner top
    ${value}    Get CSS Property Value      ${button_chon_anh}    visibility
    run keyword if    '${value}'=='hidden'    wait element and click    ${dropdown_button_hinh_anh}
    wait element and click    ${button_chon_anh}
    wait until element is visible    ${tab_kho_anh_mau}