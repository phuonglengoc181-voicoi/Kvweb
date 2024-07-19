*** Settings ***
Resource    ../../Common/Lib/import.robot
Resource    ../../Api/import_api.robot
*** Keywords ***
Click menu danh sách nhóm hàng
    wait element and click          ${menu_danh_sach_nhom_hang}
    wait until page finish loading

Click icon sort tên nhóm hàng
    wait element and click          ${icon_sort_ten_nhom_hang}
    wait until page finish loading

Click textbox search tên nhóm hàng
    wait element and click          ${textbox_search_ten_nhom_hang}
    wait until page finish loading

Click button điều chỉnh thứ tự
    wait element and click          ${button_dieu_chinh_thu_tu}
    wait until element is visible   ${title_gioi_thieu_popup_dieu_chinh_thu_tu}

#Lấy tên nhóm hàng của hàng đầu tiên trong popup điều chỉnh thứ tự
        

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
*** Variables ***
${menu_danh_sach_nhom_hang}                         (//p[text()="Danh sách nhóm hàng"])[1]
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
