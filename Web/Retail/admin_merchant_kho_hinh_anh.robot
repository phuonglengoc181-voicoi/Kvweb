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

Vào menu ảnh của tôi trong popup thiết kế hình ảnh
    wait element and click          ${menu_anh_cua_toi}

Vào menu hình minh họa trong popup thiết kế hình ảnh
    wait element and click          ${menu_hinh_minh_hoa}

Vào menu mẫu thiết kế trong popup thiết kế hình ảnh
    wait element and click          ${menu_mau_thiet_ke}

Click textbox tìm kiếm từ khóa
    wait element and click          ${textbox_tim_kiem_tu_khoa}

Click button thêm hình ảnh
    wait element and click          ${button_them_hinh_anh}

Click tab hình họa trang trí
    wait element and click          ${tab_hinh_hoa_trang_tri}

Click tab hình nền
    wait element and click          ${tab_hinh_nen}
*** Variables ***
${url_thiet_ke_hinh_anh}                                            https://newadmin.kiotvietweb.vn/design-photo?fr=stock-photo
${button_menu_thiet_ke_hinh_anh}                                    //p[text()="Thiết kế hình ảnh"]
${button_sua_ten_ban_thiet_ke}                                      //p[text()="Tên bản thiết kế"]/following-sibling::button
${button_tao_mau_moi}                                               //button[text()="Tạo mẫu mới"]
${button_luu_vao_thu_vien}                                          //button[text()="Lưu vào thư viện"]
${menu_anh_cua_toi}                                                 //*[text()="Ảnh của tôi"]
${menu_hinh_minh_hoa}                                               //*[text()="Hình minh hoạ"]
${menu_mau_thiet_ke}                                                //*[text()="Mẫu thiết kế"]
${textbox_tim_kiem_tu_khoa}                                         //*[@placeholder="Tìm kiếm từ khoá"]
${button_them_hinh_anh}                                             //*[text()="Thêm hình ảnh"]
${tab_hinh_hoa_trang_tri}                                           //*[text()="Hình hoạ trang trí"]
${tab_hinh_nen}                                                     //*[text()="Hình nền"]
