*** Settings ***
Resource    ../../Common/Lib/import.robot
Resource    ../../Api/import_api.robot
*** Keywords ***
Click icon sort tên sản phẩm
    wait element and click          ${icon_sort_ten_san_pham}
    wait until page finish loading

Click textbox search tên sản phẩm
    wait element and click          ${textbox_search_ten_san_pham}
    wait until page finish loading

Click button bộ lọc
    wait element and click          ${button_bo_loc}
    wait until page finish loading

Click chọn dropdown-list chọn nhóm hàng
    wait element and click    ${dropdown_list_nhom_hang}

Click chọn dropdown-list chọn trạng thái
    wait element and click    ${dropdown_list_chon_trang_thai}

Click button close tắt popup bộ lọc
    wait element and click          ${button_close_popup_bo_loc}

Click button hủy trong popup bộ lọc
    wait element and click          ${button_huy_popup_bo_loc}

Click button đặt lại trong popup bộ lọc
    wait element and click          ${button_dat_lai}

Click button áp dụng bộ lọc trong popup bộ lọc
    wait element and click          ${button_ap_dung_bo_loc}

Click button trạng thái của sản phẩm đầu tiên trong bảng danh sách sản phẩm
    wait element and click          ${icon_trang_thai_cua_san_pham_dau_tien}
    wait until page finish loading

Chọn trạng thái Đang hiển thị trên website và click áp dụng bộ lọc
    wait element and click    ${dropdown_list_chon_trang_thai}
    wait element and click    ${option_dang_hien_thi_tren_website}
    wait element and click    ${button_ap_dung_bo_loc}
    wait until page finish loading

Tắt bộ lọc đang áp dụng
    wait element and click    ${button_close_filter}

Click checkbox chọn của nhóm hàng đầu tiên
    click element          ${checkbox_chon_nhom_hang_dau_tien}

Click button thao tác
    wait element and click    ${button_thao_tac}

Click button hiển thị hàng hóa trong dropdown-list thao tác
    wait element and click    ${button_hien_thi_hang_hoa}

Click button ẩn hàng hóa trong dropdown-list thao tác
    wait element and click    ${button_an_hang_hoa}

Click button hiển thị giá bán trong dropdown-list thao tác
    wait element and click    ${button_hien_thi_gia_ban}

Click button hiển thị giá liên hệ trong dropdown-list thao tác
    wait element and click    ${button_hien_thi_gia_lien_he}

Click button hiển thị nhóm hàng được chọn
    wait element and click          ${button_hien_thi}
    wait until element is visible   ${toast_da_hien_thi_1_san_pham}

Click button ẩn nhóm hàng được chọn
    wait element and click          ${button_an}
    wait until element is visible   ${toast_da_an_1_san_pham}

*** Variables ***
${icon_sort_ten_san_pham}                           (//*[text()="Tên sản phẩm"]/following-sibling::div)[1]
${textbox_search_ten_san_pham}                      //*[@placeholder="Nhập tên, mã sản phẩm"]
${button_bo_loc}                                    //button[text()="Bộ lọc"]
${button_dat_lai}                                   //button[text()="Đặt lại"]
${button_close_popup_bo_loc}                        //p[text()="Bộ lọc"]/following-sibling::button
${dropdown_list_nhom_hang}                          //*[@placeholder="Chọn nhóm hàng"]
${dropdown_list_chon_trang_thai}                    //*[@placeholder="Chọn trạng thái"]
${option_dang_hien_thi_tren_website}                //*[text()="Đang hiển thị trên website"]
${button_ap_dung_bo_loc}                            //button[text()="Áp dụng bộ lọc"]
${button_close_filter}                              //*[contains(@class,"MuiChip-deleteIcon")]
${button_huy_popup_bo_loc}                          //button[text()="Hủy"]
${icon_trang_thai_cua_san_pham_dau_tien}            (//tbody/tr[1]/td[5]//div)[last()]
${button_hien_thi}                                  //button[text()="Hiển thị"]
${button_an}                                        //button[text()="Ẩn"]
${toast_da_an}                                      //*[contains(text(),"Đã ẩn")]
${toast_da_hien_thi}                                //*[contains(text(),"Đã hiển thị")]
${checkbox_chon_nhom_hang_dau_tien}                 //tbody/tr[1]/td[1]//*[@type="checkbox"]
${toast_da_hien_thi_1_san_pham}                     //*[text()='Đã hiển thị 1 sản phẩm']
${toast_da_an_1_san_pham}                           //*[text()='Đã ẩn 1 sản phẩm']
${button_thao_tac}                                  //button[text()='Thao tác']
${button_hien_thi_hang_hoa}                         //*[text()='Hiển thị hàng hóa']
${button_an_hang_hoa}                               //*[text()='Ẩn hàng hóa']
${button_hien_thi_gia_ban}                          //*[text()='Hiển thị giá bán']
${button_hien_thi_gia_lien_he}                      //*[text()='Hiển thị giá liên hệ']
