*** Settings ***
Resource    ../../Common/Lib/import.robot
Resource    ../../Api/import_api.robot
*** Keywords ***
Click icon sort tên nhóm hàng
    wait element and click          ${icon_sort_ten_nhom_hang}
    wait until page finish loading

Click textbox search tên nhóm hàng
    wait element and click          ${textbox_search_ten_nhom_hang}
    wait until page finish loading

Click button điều chỉnh thứ tự
    wait element and click          ${button_dieu_chinh_thu_tu}
    wait until element is visible   ${title_gioi_thieu_popup_dieu_chinh_thu_tu}

Click button lưu thay đổi
    wait element and click          ${button_luu_thay_doi}
    wait until element is visible   ${toast_luu_thay_doi_thanh_cong}    30s

Click button di chuyển xuống theo số thứ tự của hàng trong bảng điều chỉnh thứ tự
    [Documentation]    ví dụ button di chuyển xuống của hàng thứ 1 thì số thứ tự sẽ là 1
    [Arguments]    ${so_thu_tu}
    wait element and click    (//div[@aria-label="Di chuyển xuống"])[${so_thu_tu}]

Lấy tên nhóm hàng của hàng đầu tiên trong popup điều chỉnh thứ tự
    ${ten_nhom_hang_row_1}    wait element and get text    ${ten_nhom_hang_dau_tien_trong_bang}
    set test variable    ${ten_nhom_hang_row_1}    ${ten_nhom_hang_row_1}

Click button trạng thái của nhóm hàng đầu tiên
    wait element and click          ${trang_thai_cua_nhom_hang_dau_tien}
    wait until page finish loading

Click button thao tác xem sản phẩm của nhóm hàng đầu tiên
    wait element and click          ${thao_tac_xem_san_pham_cua_nhom_hang_dau_tien}
    wait until page finish loading

Click checkbox chọn của nhóm hàng đầu tiên
    click element          ${checkbox_chon_nhom_hang_dau_tien}

Click button hiển thị nhóm hàng được chọn
    wait element and click          ${button_hien_thi}
    wait until element is visible   ${toast_nhom_hang_da_hien_thi_tren_website}

Click button ẩn nhóm hàng được chọn
    wait element and click          ${button_an}
    wait until element is visible   ${toast_nhom_hang_da_an_tren_website}

Tìm kiếm nhóm hàng và kiểm tra hiển thị nhóm hàng trong màn hình danh sách nhóm hàng
    [Arguments]    ${ten_nhom_hang}
    wait element and input text         ${textbox_tim_kiem_nhom_hang}     ${ten_nhom_hang}
    press keys                          ${textbox_tim_kiem_nhom_hang}     ENTER
    wait until page finish loading
    page should contain element         //p[text()="${ten_nhom_hang}"]

Ẩn nhóm hàng theo tên nhóm hàng
    [Documentation]    tên nhóm hàng viết đúng chữ hoa chữ thường
    [Arguments]    ${ten_nhom_hang}
    ${check}    run keyword and return status    page should contain element         //p[text()="${ten_nhom_hang}"]/ancestor::td/following-sibling::td//p[text()='Hiển thị']
    run keyword if    ${check}    click element     //p[text()="${ten_nhom_hang}"]/ancestor::td/following-sibling::td//p[text()='Hiển thị']
    run keyword if    ${check}    wait until page contains element    //p[text()='"${ten_nhom_hang}" đã bị ẩn khỏi website']

Hiển thị nhóm hàng theo tên nhóm hàng
    [Documentation]    tên nhóm hàng viết đúng chữ hoa chữ thường
    [Arguments]    ${ten_nhom_hang}
    ${check}    run keyword and return status    page should contain element         //p[text()="${ten_nhom_hang}"]/ancestor::td/following-sibling::td//p[text()='Ẩn']
    run keyword if    ${check}    click element     //p[text()="${ten_nhom_hang}"]/ancestor::td/following-sibling::td//p[text()='Ẩn']
    run keyword if    ${check}    wait until page contains element    //p[text()='"${ten_nhom_hang}" đã hiển thị trên website']

Click button xem hàng hóa theo tên nhóm hàng
    [Arguments]    ${ten_nhom_hang}
    wait element and click    //p[text()="${ten_nhom_hang}"]/ancestor::td/following-sibling::td//p[text()='Xem hàng hóa']
    wait until page contains element      ${title_danh_sach_hang_hoa}

*** Variables ***
${title_danh_sach_hang_hoa}                         //p[text()='Danh sách hàng hóa']
${textbox_tim_kiem_nhom_hang}                       //input[@placeholder="Theo tên nhóm hàng"]
${icon_sort_ten_nhom_hang}                          (//*[text()="Tên nhóm hàng"]/following-sibling::div)[1]
${textbox_search_ten_nhom_hang}                     //*[@placeholder="Nhập tên nhóm hàng"]
${button_dieu_chinh_thu_tu}                         //*[text()="Điều chỉnh thứ tự"]
${trang_thai_cua_nhom_hang_dau_tien}                //tbody/tr[1]/td[3]//p
${thao_tac_xem_san_pham_cua_nhom_hang_dau_tien}     //tbody/tr[1]/td[4]//p
${checkbox_chon_nhom_hang_dau_tien}                 //tbody/tr[1]/td[1]//*[@type="checkbox"]
${button_hien_thi}                                  //button[text()="Hiển thị"]
${button_an}                                        //button[text()="Ẩn"]
${toast_nhom_hang_da_an_tren_website}               //*[contains(text(),"đã ẩn trên website")]
${toast_nhom_hang_da_hien_thi_tren_website}         //*[contains(text(),"đã hiển thị trên website")]
${title_gioi_thieu_popup_dieu_chinh_thu_tu}         //*[text()="Di chuyển lên, di chuyển xuống hoặc kéo thả để sắp xếp thứ tự nhóm hàng hiển thị lên website"]
${ten_nhom_hang_dau_tien_trong_bang}                (//tbody/tr[1]//div[@aria-label])[1]/p
${button_luu_thay_doi}                              //button[text()="Lưu thay đổi"]
${toast_luu_thay_doi_thanh_cong}                    //*[text()='Lưu thay đổi thành công']