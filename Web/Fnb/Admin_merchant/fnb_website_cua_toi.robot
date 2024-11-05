*** Settings ***
Resource    ../../../Common/Lib/import.robot
Resource    ../../../Api/Fnb/api_access_fnb.robot
Resource    ../../../Api/Fnb/api_thong_tin_cua_hang_fnb.robot

*** Variables ***
${button_dong_bo_thu_cong}                  //button[text()='Đồng bộ thủ công']
${xpath_anh_banner_cap_nhat_v2}             //*[text()='Chúng tôi đã có bản cập nhật Ver 2.0']/parent::div/parent::div
${banner_cap_nhat_ver2}                     //*[text()='Chúng tôi đã có bản cập nhật Ver 2.0']
${banner_chinh_sua_giao_dien_ver2}          //*[text()='Chỉnh sửa giao diện nhanh chóng & dễ dàng']
${text_quang_cao_chinh_sua_giao_dien}       //*[text()='Hãy tạo ra ấn tượng tốt với khách hàng và thúc đẩy họ thực hiện hành động trên trang web của bạn.']
${xpath_anh_banner_chinh_sua_giao_dien_v2}  //*[text()='Hãy tạo ra ấn tượng tốt với khách hàng và thúc đẩy họ thực hiện hành động trên trang web của bạn.']/parent::div/parent::div/parent::div
${text_quang_cao_ver2}                      //*[text()='Cập nhật các tính năng, giao diện website hoàn toàn mới. Đem đến trải nghiệm tốt hơn ']
${button_trai_nghiem_ngay}                  //button[text()='Trải nghiệm ngay']
${button_chinh_sua_giao_dien}               //button[text()='Chỉnh sửa giao diện']
${toggle_on_off_ban_tai_cua_hang}           //p[text()='Bán tại cửa hàng']/parent::div/following-sibling::div/span//input
${toggle_on_off_thuc_don_dien_tu}           //p[text()='Thực đơn điện tử']/parent::div/following-sibling::div/span//input
${toggle_on_off_ban_hang_truc_tuyen}        //p[text()='Bán hàng trực tuyến']/parent::div/following-sibling::div/span//input
${toggle_on_off_website_truc_tuyen}         //p[text()='Website trực tuyến']/parent::div/following-sibling::div/span//input
${button_xem_thuc_don_dien_tu}              //*[text()='Xem thực đơn điện tử']
${button_xem_website_ban_hang}              //*[text()='Xem website bán hàng']
${button_xem_website_truc_tuyen}            //*[text()='Xem website trực tuyến']
${button_xac_nhan}                          //button[text()='Xác nhận']
${tab_thiet_lap_bang_gia_ban}               //p[text()='Thiết lập bảng giá bán']
${tab_thiet_lap_phi_van_chuyen}             //*[text()='Thiết lập phí vận chuyển']
${button_tai_tat_ca_cac_ma_qr}              //button[text()='Tải tất cả mã QR']
${button_ban_va_ma_qr}                      //button[text()='Bàn và mã QR']
${button_phi_van_chuyen}                    //button[text()='Phí vận chuyển']
${button_ten_mien}                          //button[text()='Tên miền']
${title_gioi_thieu_ten_mien}                //*[text()='Tạo tên miền cá nhân để nâng cao khả năng tìm thấy trang web của bạn với khách hàng']
${icon_spinner_loading}                     //div[@class="bt-spinner"]
${button_copy_link_v1}                      //p[text()='Bán hàng trực tuyến']/parent::div/parent::div/following-sibling::div/div/*[@viewBox]
${button_copy_link_v2}                      //p[text()='Website trực tuyến']/parent::div/parent::div/following-sibling::div/div/*[@viewBox]
${toast_sao_chep_lien_ket_thanh_cong}       //p[text()='Sao chép liên kết thành công']
${title_chinh_sua_giao_dien}                //p[text()='Chỉnh sửa giao diện']

*** Keywords ***
Click button đồng bộ thủ công
    wait element and click      ${button_dong_bo_thu_cong}

Kiểm tra hiển thị banner quảng cáo website ver2.0
    wait until page contains element    ${banner_cap_nhat_ver2}
    wait until page contains element    ${text_quang_cao_ver2}
    ${property_value}    Get CSS Property Value    ${xpath_anh_banner_cap_nhat_v2}    background-image
    should contain    ${property_value}    https://cdn.kiotvietweb.vn/public/production/admin-merchant/static/media/banner-upgrade-theme.b75efda96a8484464558.png

Kiểm tra button trải nghiệm ngay trên banner quảng cáo website ver2.0
    page should contain element    ${button_trai_nghiem_ngay}

Kiểm tra hiển thị banner chỉnh sửa giao diện v2
    wait until page contains element    ${banner_chinh_sua_giao_dien_ver2}
    wait until page contains element    ${text_quang_cao_chinh_sua_giao_dien}
    ${property_value}    Get CSS Property Value    ${xpath_anh_banner_chinh_sua_giao_dien_v2}    background-image
    should contain    ${property_value}    https://cdn.kiotvietweb.vn/public/production/admin-merchant/static/media/banner-edit-theme.0c128bfd25c9ffe80cc3.png

Kiểm tra button chỉnh sửa giao diện trên banner quảng cáo chỉnh sửa giao diện
    page should contain element    ${button_chinh_sua_giao_dien}
    click element    ${button_chinh_sua_giao_dien}
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    wait until page contains element    ${title_chinh_sua_giao_dien}

Chờ cho đến khi trang admin FnB load xong
    wait until page does not contain element   ${icon_spinner_loading}    30s

V1 - Kiểm tra tính năng Bán tại cửa hàng đang tắt
    ${check}    run keyword and return status      page should contain element    ${button_xem_thuc_don_dien_tu}
    FOR    ${i}    IN RANGE    ${retry}
        exit for loop if    '${check}'=='False'
        click element using js    ${toggle_on_off_ban_tai_cua_hang}
        ${status}    run keyword and return status    wait element and click    ${button_xac_nhan}
        exit for loop if    ${status}
    END
    run keyword if    ${check}    wait until page does not contain element    ${button_xem_thuc_don_dien_tu}    30s
    Chờ cho đến khi trang admin FnB load xong

V2 - Kiểm tra tính năng Thực đơn điện tử đang tắt
    ${check}    run keyword and return status      page should contain element    ${button_xem_thuc_don_dien_tu}
    FOR    ${i}    IN RANGE    ${retry}
        exit for loop if    '${check}'=='False'
        click element using js    ${toggle_on_off_thuc_don_dien_tu}
        ${status}    run keyword and return status    wait element and click    ${button_xac_nhan}
        exit for loop if    ${status}
    END
    run keyword if    ${check}    wait until page does not contain element    ${button_xem_thuc_don_dien_tu}    30s
    Chờ cho đến khi trang admin FnB load xong

V1 - Kiểm tra tính năng Bán tại cửa hàng đang bật
    ${check}    run keyword and return status      page should not contain element    ${button_xem_thuc_don_dien_tu}
    FOR    ${i}    IN RANGE    ${retry}
        exit for loop if    '${check}'=='False'
        click element using js    ${toggle_on_off_ban_tai_cua_hang}
        ${status}    run keyword and return status    wait until page contains element    ${button_xem_thuc_don_dien_tu}    30s
        exit for loop if    ${status}
    END
    Chờ cho đến khi trang admin FnB load xong

V2 - Kiểm tra tính năng Thực đơn điện tử đang bật
    ${check}    run keyword and return status      page should not contain element    ${button_xem_thuc_don_dien_tu}
    FOR    ${i}    IN RANGE    ${retry}
        exit for loop if    '${check}'=='False'
        click element using js    ${toggle_on_off_thuc_don_dien_tu}
        ${status}    run keyword and return status    wait until page contains element    ${button_xem_thuc_don_dien_tu}    30s
        exit for loop if    ${status}
    END
    Chờ cho đến khi trang admin FnB load xong

V1 - Kiểm tra tính năng Bán hàng trực tuyến đang tắt
    ${check}    run keyword and return status      page should contain element    ${button_xem_website_ban_hang}
    FOR    ${i}    IN RANGE    ${retry}
        exit for loop if    '${check}'=='False'
        click element using js    ${toggle_on_off_ban_hang_truc_tuyen}
        ${status}    run keyword and return status    wait element and click    ${button_xac_nhan}
        exit for loop if    ${status}
    END
    run keyword if    ${check}    wait until page does not contain element    ${button_xem_website_ban_hang}    30s
    Chờ cho đến khi trang admin FnB load xong

V2 - Kiểm tra tính năng Website trực tuyến đang tắt
    ${check}    run keyword and return status      page should contain element    ${button_xem_website_truc_tuyen}
    FOR    ${i}    IN RANGE    ${retry}
        exit for loop if    '${check}'=='False'
        click element using js    ${toggle_on_off_website_truc_tuyen}
        ${status}    run keyword and return status    wait element and click    ${button_xac_nhan}
        exit for loop if    ${status}
    END
    run keyword if    ${check}    wait until page does not contain element    ${button_xem_website_truc_tuyen}    30s
    Chờ cho đến khi trang admin FnB load xong

V1 - Kiểm tra tính năng Bán hàng trực tuyến đang bật
    ${check}    run keyword and return status      page should not contain element    ${button_xem_website_ban_hang}
    FOR    ${i}    IN RANGE    ${retry}
        exit for loop if    '${check}'=='False'
        click element using js    ${toggle_on_off_ban_hang_truc_tuyen}
        ${status}    run keyword and return status    wait until page contains element    ${button_xem_website_ban_hang}    30s
        exit for loop if    ${status}
    END
    Chờ cho đến khi trang admin FnB load xong

V2 - Kiểm tra tính năng Website trực tuyến đang bật
    ${check}    run keyword and return status      page should not contain element    ${button_xem_website_truc_tuyen}
    FOR    ${i}    IN RANGE    ${retry}
        exit for loop if    '${check}'=='False'
        click element using js    ${toggle_on_off_website_truc_tuyen}
        ${status}    run keyword and return status    wait until page contains element    ${button_xem_website_truc_tuyen}    30s
        exit for loop if    ${status}
    END
    Chờ cho đến khi trang admin FnB load xong

Kiểm tra click button 'Bảng giá bán' ở trên sẽ điều hướng sang menu Cài đặt hiển thị - Thiết lập bảng giá bán
    wait element and click    (//*[text()='Bảng giá bán'])[1]
    wait until page contains element    ${tab_thiet_lap_bang_gia_ban}

Kiểm tra click button 'Bàn và mã QR' sẽ điều hướng sang menu Cài đặt hiển thị - Thiết lập bảng giá bán
    wait element and click    ${button_ban_va_ma_qr}
    wait until page contains element        ${button_tai_tat_ca_cac_ma_qr}

Kiểm tra click button 'Bảng giá bán' ở dưới sẽ điều hướng sang menu Cài đặt hiển thị - Thiết lập bảng giá bán
    wait element and click    (//*[text()='Bảng giá bán'])[last()]
    wait until page contains element    ${tab_thiet_lap_bang_gia_ban}

Kiểm tra click button 'Phí vận chuyển' sẽ điều hướng sang menu Cài đặt hiển thị - Thiết lập phí vận chuyển
    wait element and click    ${button_phi_van_chuyen}
    wait until page contains element        ${tab_thiet_lap_phi_van_chuyen}

Kiểm tra click button 'Tên miền' sẽ điều hướng sang menu Tên miền
    wait element and click    ${button_ten_mien}
    wait until page contains element        ${title_gioi_thieu_ten_mien}

Click button copy link ở giao diện V1 và kiểm tra sao chép thành công
    wait element and click    ${button_copy_link_v1}
    wait until page contains element    ${toast_sao_chep_lien_ket_thanh_cong}

Click button copy link ở giao diện V2 và kiểm tra sao chép thành công
    wait element and click    ${button_copy_link_v2}
    wait until page contains element    ${toast_sao_chep_lien_ket_thanh_cong}