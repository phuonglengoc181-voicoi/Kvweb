*** Settings ***
Resource    ../../Common/Lib/import.robot
Resource    ../../Api/import_api.robot
*** Keywords ***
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

Click button thêm hàng hóa
    wait element and click      ${button_them_hang_hoa}

Click button xóa sản phẩm đầu tiên trong danh sách
    wait element and click    ${button_xoa_san_pham_dau_tien}

Click button xác nhận
    wait element and click    ${button_xac_nhan}

Click checkbox chọn tất cả sản phẩm trong trang chọn sản phẩm
    click element using js    ${checkbox_tat_ca_san_pham}

Tạo danh mục nổi bật
    [Arguments]    ${ten_danh_muc}=random    ${san_pham}=random
    Click button tạo danh mục
    ${random}   generate random string    10    [LETTERs][NUMBERS]
    ${ten_danh_muc}    set variable if    '${ten_danh_muc}'=='random'    ${random}    ${ten_danh_muc}
    wait element and input text    ${textbox_ten_danh_muc}    ${ten_danh_muc}
    Click button thêm hàng hóa
    wait until page finish loading
    run keyword if    '${san_pham}'=='random'    Click checkbox chọn tất cả sản phẩm trong trang chọn sản phẩm
    wait element and click    ${button_xong}
    wait element and click    ${button_xac_nhan}
    wait until element is visible    ${toast_tao_thanh_cong}
    set test variable    ${ten_danh_muc}    ${ten_danh_muc}

*** Variables ***
${button_dieu_chinh_thu_tu}                                 //*[text()="Điều chỉnh thứ tự"]
${button_tao_danh_muc}                                      //*[text()="Tạo danh mục"]
${toggle_tat_bat_danh_muc_sp_dau_tien}                       //tbody/tr[1]/td[3]//span[contains(@class,'PrivateSwitchBase')]
${button_xoa_danh_muc_dau_tien}                             //tbody/tr[1]/td[4]//*[text()="Xóa"]
${button_confirm_delete}                                    //button[text()="Xóa"]
${button_xong}                                              //button[text()="Xong"]
${button_huy}                                               //button[text()="Hủy"]
${button_sua_danh_muc_dau_tien}                             //tbody/tr[1]/td[5]//*[text()="Sửa"]
${button_di_chuyen_xuong_duoi_cua_danh_muc_sp_dau_tien}     (//tbody)[last()]/tr[1]/td[3]//div[@aria-label="Di chuyển xuống dưới"]/button
${textbox_nhap_ten_danh_muc_hien_thi}                       //input[@placeholder="Nhập tên danh mục hiển thị"]
${button_them_hang_hoa}                                     //button[text()='Thêm hàng hóa']
${button_xoa_san_pham_dau_tien}                             //tbody/tr[1]/td//*[text()="Xóa"]
${button_xac_nhan}                                          //button[text()="Xác nhận"]
${textbox_ten_danh_muc}                                     //input[@placeholder='Nhập tên danh mục hiển thị']
${checkbox_tat_ca_san_pham}                                 //p[text()='Tên sản phẩm']/parent::*/preceding-sibling::*//input
${toast_tao_thanh_cong}                                     //p[text()='Tạo thành công']
