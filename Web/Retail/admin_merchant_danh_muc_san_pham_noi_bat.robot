*** Settings ***
Resource    ../../Common/Lib/import.robot
Resource    ../../Api/import_api.robot
*** Keywords ***
Click button điều chỉnh thứ tự
    wait element and click    ${button_tao_danh_muc}

Click button tạo danh mục
    wait element and click    ${button_tao_danh_muc}

Click toggle tắt/bật danh mục sản phẩm đầu tiên
    wait element and click    ${toggle_tat_bat_danh_muc_sp_dau_tien}

Click thao tác xóa danh mục nổi bật đầu tiên và ấn nút hủy
    wait element and click      ${button_xoa_danh_muc_dau_tien}
    wait element and click      ${button_huy}

Click sửa danh mục nổi bật đầu tiên
    wait element and click      ${button_sua_danh_muc_dau_tien}

Click button di chuyển xuống dưới của danh mục sản phẩm đầu tiên
    wait element and click      ${button_di_chuyen_xuong_duoi_cua_danh_muc_sp_dau_tien}

Click button hủy
    wait element and click      ${button_huy}

Click textbox nhập tên danh mục hiển thị
    wait element and click      ${textbox_nhap_ten_danh_muc_hien_thi}

Click button thêm sản phẩm
    wait element and click      ${button_them_san_pham}

Click button xóa sản phẩm đầu tiên trong danh sách
    wait element and click    ${button_xoa_san_pham_dau_tien}

Click button xác nhận
    wait element and click    ${button_xac_nhan}
*** Variables ***
${button_dieu_chinh_thu_tu}                                 //*[text()="Điều chỉnh thứ tự"]
${button_tao_danh_muc}                                      //*[text()="Tạo danh mục"]
${toggle_tat_bat_danh_muc_sp_dau_tien}                       //tbody/tr[1]/td[3]//span[contains(@class,'PrivateSwitchBase')]
${button_xoa_danh_muc_dau_tien}                             //tbody/tr[1]/td[4]//*[text()="Xóa"]
${button_confirm_delete}                                    //button[text()="Xóa"]
${button_huy}                                               //button[text()="Hủy"]
${button_sua_danh_muc_dau_tien}                             //tbody/tr[1]/td[5]//*[text()="Sửa"]
${button_di_chuyen_xuong_duoi_cua_danh_muc_sp_dau_tien}     (//tbody)[last()]/tr[1]/td[3]//div[@aria-label="Di chuyển xuống dưới"]/button
${textbox_nhap_ten_danh_muc_hien_thi}                       //input[@placeholder="Nhập tên danh mục hiển thị"]
${button_them_san_pham}                                     //button[text()="Thêm sản phẩm"]
${button_xoa_san_pham_dau_tien}                             //tbody/tr[1]/td//*[text()="Xóa"]
${button_xac_nhan}                                          //button[text()="Xác nhận"]
