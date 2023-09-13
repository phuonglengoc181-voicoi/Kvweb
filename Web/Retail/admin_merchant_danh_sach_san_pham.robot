*** Settings ***
Resource    ../../Common/Lib/import.robot
Resource    ../../Api/import_api.robot
*** Keywords ***
Click menu danh sách sản phẩm
    wait element and click          ${menu_danh_sach_san_pham}
    wait until page finish loading

Click icon sort tên sản phẩm
    wait element and click          ${icon_sort_ten_san_pham}
    wait until page finish loading

Click textbox search tên sản phẩm
    wait element and click          ${textbox_search_ten_san_pham}
    wait until page finish loading

Click button bộ lọc
    wait element and click          ${button_bo_loc}
    wait until page finish loading
#
#Click button điều chỉnh thứ tự
#    wait element and click          ${button_dieu_chinh_thu_tu}
#    wait until page finish loading
#
Click button trạng thái của sản phẩm đầu tiên trong bảng danh sách sản phẩm
    wait element and click          ${icon_trang_thai_cua_san_pham_dau_tien}
    wait until page finish loading

Chọn trạng thái Đang hiển thị trên website và click áp dụng bộ lọc
    wait element and click    ${dropdown_list_chon_trang_thai}
    wait element and click    ${option_dang_hien_thi_tren_website}
    wait element and click    ${button_ap_dung_bo_loc}

Tắt bộ lọc đang áp dụng
    wait element and click    ${button_close_filter}

#Click button thao tác xem sản phẩm của sản phẩm đầu tiên
#    wait element and click          ${thao_tac_xem_san_pham_cua_san_pham_dau_tien}
#    wait until page finish loading
#
#Click checkbox chọn của sản phẩm đầu tiên
#    wait element and click          ${checkbox_chon_san_pham_dau_tien}
#    wait until page finish loading
#
#Click button hiển thị sản phẩm được chọn
#    wait element and click          ${button_hien_thi}
#    wait until element is visible   ${toast_san_pham_da_hien_thi_tren_website}
#
#Click button ẩn sản phẩm được chọn
#    wait element and click          ${button_an}
#    wait until element is visible   ${toast_san_pham_da_an_tren_website}
*** Variables ***
${menu_danh_sach_san_pham}                          (//p[text()="Danh sách sản phẩm"])[1]
${icon_sort_ten_san_pham}                           (//*[text()="Tên sản phẩm"]/following-sibling::div)[1]
${textbox_search_ten_san_pham}                      //*[@placeholder="Nhập tên, mã sản phẩm"]
${button_bo_loc}                                    //button[text()="Bộ lọc"]
${dropdown_list_chon_trang_thai}                    //*[text()="Chọn trạng thái"]
${option_dang_hien_thi_tren_website}                //*[text()="Đang hiển thị trên website"]
${button_ap_dung_bo_loc}                            //button[text()="Áp dụng bộ lọc"]
${button_close_filter}                              //*[contains(@class,"MuiChip-deleteIcon")]
#${button_dieu_chinh_thu_tu}                         //*[text()="Điều chỉnh thứ tự"]
${icon_trang_thai_cua_san_pham_dau_tien}            (//tbody/tr[1]/td[5]//div)[last()]
#${thao_tac_xem_san_pham_cua_san_pham_dau_tien}     //tbody/tr[1]/td[4]//p
#${checkbox_chon_san_pham_dau_tien}                 //tbody/tr[1]/td[1]//*[@type="checkbox"]
#${button_hien_thi}                                  //button[text()="Hiển thị"]
#${button_an}                                        //button[text()="Ẩn"]
#${toast_san_pham_da_an_tren_website}               //*[contains(text(),"đã ẩn trên website")]
#${toast_san_pham_da_hien_thi_tren_website}         //*[contains(text(),"đã hiển thị trên website")]
