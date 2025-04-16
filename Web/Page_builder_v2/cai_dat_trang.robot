*** Settings ***
Resource    ../../Common/Lib/import.robot
Resource    ../Retail/theme.robot
Resource    ../Retail/kvpos.robot
*** Variables ***
${button_add_them_trang_moi}                            //p[text()='Cài đặt trang']/following-sibling::div//button
${title_popup_them_trang_moi}                           //p[text()='Thêm trang mới']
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
${count_noi_dung}                                       //p[text()='Nội dung:']/following-sibling::ul/li
${dropdown_list_quan_ly_trang}                          //p[text()='Cài đặt trang']/following-sibling::div/div
${button_quan_ly_trang}                                 //p[text()='Quản lý trang']

*** Keywords ***
Click button add thêm trang mới
    wait element and click    ${button_add_them_trang_moi}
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
    wait until page does not contain element    ${title_popup_them_trang_moi}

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

Click dropdown-list quản lý trang
    wait element and click    ${dropdown_list_quan_ly_trang}

Kiểm tra hiển thị dropdown-list Quản lý trang và show ra các trang đã thiết lập, trang tạo mới sẽ xuống dưới cùng
    [Arguments]    ${ten_trang_moi_nhat}
    page should contain element    ${button_quan_ly_trang}
    page should contain element    //p[text()='Quản lý trang']/parent::li/preceding-sibling::li[1]/p[text()='${ten_trang_moi_nhat}']






