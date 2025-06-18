*** Settings ***
Resource    ../../Common/Lib/import.robot
Resource    ../Retail/theme.robot
Resource    ../Retail/kvpos.robot
Resource    ../Page_builder/page_builder.robot
*** Variables ***
${button_add_them_trang_moi}                            //p[text()='Cài đặt trang']/following-sibling::div//button
${title_popup_them_trang_moi}                           //p[text()='Thêm trang mới']
${button_popup_them_trang_moi}                          //p[text()='Thêm trang mới']
${checkbox_them_vao_menu_dieu_huong}                    //p[text()='Thêm vào menu điều hướng ở đầu trang']/preceding-sibling::span
${checkbox_them_vao_menu_dieu_huong_disabled}           //p[text()='Thêm vào menu điều hướng ở đầu trang']/preceding-sibling::span[@aria-disabled="true"]
${button_them}                                          //button[text()='Thêm']
${button_them_disabled}                                 //button[text()='Thêm' and @disabled]
${button_huy}                                           //button[text()='Hủy' ]
${ve_chung_toi}                                         //p[text()='Thêm trang mới']/ancestor::h2/following-sibling::div//p[text()='Về chúng tôi']
${thu_vien_anh}                                         //p[text()='Thêm trang mới']/ancestor::h2/following-sibling::div//p[text()='Thư viện ảnh']
${noi_dung_dau_trang}                                   //p[text()='Đầu trang']
${noi_dung_banner_phu}                                  //p[text()='Banner phụ']
${noi_dung_gioi_thieu}                                  //p[text()='Giới thiệu']
${noi_dung_danh_gia}                                    //p[text()='Đánh giá']
${noi_dung_chan_trang}                                  //p[text()='Chân trang']
${noi_dung_thu_vien_anh}                                //p[text()='Thư viện ảnh']
${count_noi_dung}                                        //p[text()='Nội dung:']/parent::div/following-sibling::ul/li
${dropdown_list_cai_dat_trang}                          //p[text()='Cài đặt trang']/following-sibling::div/div
${ten_trang_trong_dropdown_list_cai_dat_trang}          //p[text()='Cài đặt trang']/following-sibling::div/div//p
${option_trang_chu}                                     (//p[text()='Trang chủ'])[last()]
${option_trang_con_lien_duoi_trang_chu}                 (//p[text()='Trang chủ'])[last()]/parent::li/following-sibling::li[1]/p
${button_quan_ly_trang}                                 //p[text()='Quản lý trang']
${icon_dropdown_list_pattern_trong_chon_noi_dung}       //*[text()='Hiện tại, chỉ thêm được nội dung chưa có trên trang. Sắp tới, bạn có thể thêm được tất cả nội dung.']/parent::div/following-sibling::div//*[@fill="currentColor"]
${button_ap_dung_bo_cuc_dau_tien_trong_danh_sach_chon_noi_dung}     (//button[text()='Áp dụng bố cục'])[1]
${toast_them_thanh_cong}                                //p[text()='Thêm thành công']
*** Keywords ***
Click button add thêm trang mới
    wait element and click    ${button_add_them_trang_moi}
    wait element and click    ${button_popup_them_trang_moi}
    wait until element is visible    ${title_popup_them_trang_moi}

Kiểm tra giao diện ban đầu của popup Thêm trang mới
    [Documentation]    button Thêm và checkbox Thêm vào menu điều hướng ở đầu trang Disable và button Hủy enb
    page should contain element    ${checkbox_them_vao_menu_dieu_huong_disabled}
    page should contain element    ${button_themdisabled}
    page should contain element    ${button_huy}

Click vào trang về chúng tôi
    wait element and click    ${ve_chung_toi}

Click vào trang thư viện ảnh
    wait element and click    ${thu_vien_anh}

Kiểm tra Button Thêm và checkbox Thêm vào menu điều hướng ở đầu trang enable
    page should contain element    ${checkbox_them_vao_menu_dieu_huong}
    page should contain element    ${button_them}
    page should not contain element    ${checkbox_them_vao_menu_dieu_huong_disabled}
    page should not contain element    ${button_them_disabled}

Click button Thêm
    wait element and click    ${button_them}
    wait until page does not contain element    ${title_popup_them_trang_moi}    15s

Kiểm tra hiển thị màn thiết lập trang Về chúng tôi bao gồm 5 nội dung
    [Arguments]
    [Documentation]    "Hiển thị màn thiết lập trang Về chúng tôi bao gồm các nội dung:
...    1. Đầu trang
...    2. Banner phụ
...    3. Giới thiệu
...    4. Đánh giá
...    5. Chân trang "
    page should contain element     ${noi_dung_dau_trang}
    page should contain element     ${noi_dung_banner_phu}
    page should contain element     ${noi_dung_gioi_thieu}
    page should contain element     ${noi_dung_danh_gia}
    page should contain element     ${noi_dung_chan_trang}
    ${count}    get element count    ${count_noi_dung}
    should be equal as strings    ${count}    5

Kiểm tra hiển thị màn cài đặt trang với tên trang vừa thêm mới
    [Arguments]    ${ten_trang_moi}
    page should contain element     //p[text()='Cài đặt trang']/following-sibling::div//p[text()='${ten_trang_moi}']

Kiểm tra hiển thị màn thiết lập trang Thư viện ảnh bao gồm 4 nội dung
    [Arguments]
    [Documentation]    Hiển thị màn thiết lập trang Về chúng tôi bao gồm các nội dung:
...    1. Đầu trang
...    2. Banner phụ
...    3. Thư viện ảnh
...    4. Chân trang
    page should contain element     ${noi_dung_dau_trang}
    page should contain element     ${noi_dung_banner_phu}
    page should contain element     ${noi_dung_thu_vien_anh}
    page should contain element     ${noi_dung_chan_trang}
    ${count}    get element count    ${count_noi_dung}
    should be equal as strings    ${count}    4

Click dropdown-list cài đặt trang
    wait element and click    ${dropdown_list_cai_dat_trang}

Kiểm tra hiển thị dropdown-list Quản lý trang và show ra các trang đã thiết lập, trang tạo mới sẽ xuống dưới cùng
    [Arguments]    ${ten_trang_moi_nhat}
    page should contain element    ${button_quan_ly_trang}
    page should contain element    //p[text()='Quản lý trang']/parent::li/preceding-sibling::li[1]/p[text()='${ten_trang_moi_nhat}']

Kiểm tra đang ở trang chủ trong phần cài đặt trang
    ${ten_trang}    wait element and get text    ${ten_trang_trong_dropdown_list_cai_dat_trang}
    run keyword if    '${ten_trang}' != 'Trang chủ'     Chọn trang chủ trong dropdown_list cài đặt trang

Chọn trang con liền bên dưới trang chủ trong phần cài đặt trang
    Click dropdown-list cài đặt trang
    ${name}    get text       ${option_trang_con_lien_duoi_trang_chu}
    ${check}  run keyword and return status    should be equal    ${name}    Quản lý trang
    Pass Execution If	${check}   Không tồn tại trang con
    wait element and click     ${option_trang_con_lien_duoi_trang_chu}
    sleep    2s

Chọn trang chủ trong dropdown_list cài đặt trang
    Click dropdown-list cài đặt trang
    wait element and click    ${option_trang_chu}
    sleep    2s

Thêm tất cả pattern vào page builder bằng cách thêm nội dung
    Click button thêm nội dung
    ${count}    get element count    ${icon_dropdown_list_pattern_trong_chon_noi_dung}
    FOR    ${i}    IN RANGE    ${count}
        Sleep    0.5s
        wait element and click    (${icon_dropdown_list_pattern_trong_chon_noi_dung})[1]
        Scroll Element Into View    ${button_ap_dung_bo_cuc_dau_tien_trong_danh_sach_chon_noi_dung}
        Sleep    0.5s
        wait element and click    ${button_ap_dung_bo_cuc_dau_tien_trong_danh_sach_chon_noi_dung}
        wait until element is visible    ${toast_them_thanh_cong}
        Click button thêm nội dung
    END





