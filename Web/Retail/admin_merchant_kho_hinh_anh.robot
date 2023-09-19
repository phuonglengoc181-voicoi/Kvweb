*** Settings ***
Resource    ../../Common/Lib/import.robot
Resource    ../../Api/import_api.robot
*** Keywords ***
Đi đến màn hình thiết kế hình ảnh
    go to     ${url_thiet_ke_hinh_anh}
    wait until page finish loading

Click button menu thiết kế hình ảnh
    wait element and click          ${button_menu_thiet_ke_hinh_anh}

Click button sửa tên bản thiết kế
    wait element and click          ${button_sua_ten_ban_thiet_ke}

Click button tạo mẫu mới
    wait element and click          ${button_tao_mau_moi}

Click button lưu vào thư viện
    wait element and click          ${button_luu_vao_thu_vien}
*** Variables ***
${url_thiet_ke_hinh_anh}                                            https://newadmin.kiotvietweb.vn/design-photo?fr=stock-photo
${button_menu_thiet_ke_hinh_anh}                                    //p[text()="Thiết kế hình ảnh"]
${button_sua_ten_ban_thiet_ke}                                      //p[text()="Tên bản thiết kế"]/following-sibling::button
${button_tao_mau_moi}                                               //button[text()="Tạo mẫu mới"]
${button_luu_vao_thu_vien}                                          //button[text()="Lưu vào thư viện"]
${menu_anh_cua_toi}                                                 //button[text()="Ảnh của tôi"]
${textbox_tim_kiem_tu_khoa}                                         //*[@placeholder="Tìm kiếm từ khoá"]
