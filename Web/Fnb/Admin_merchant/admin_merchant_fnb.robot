*** Settings ***
Resource    ../../../Common/Lib/import.robot
Resource    ../../../Api/Fnb/api_access_fnb.robot

*** Variables ***
${menu_website_cua_toi_fnb}                 //div[@role="button"]//*[text()='Website của tôi']
${menu_thiet_lap_dong_bo}                   //div[contains(@class,'MuiListItemButton')]//p[text()='Thiết lập đồng bộ']
${menu_thong_tin_lien_he_fnb}               //div[@aria-label="tabs-settings-display"]//p[text()='Thông tin liên hệ']
${menu_thiet_lap_bang_gia_ban_fnb}          //div[@aria-label="tabs-settings-display"]//p[text()='Thiết lập bảng giá bán']
${menu_ngon_ngu_va_tien_te_fnb}             //div[@aria-label="tabs-settings-display"]//p[text()='Ngôn ngữ & tiền tệ']
${menu_lien_ket_mang_xa_hoi_fnb}            //div[@aria-label="tabs-settings-display"]//p[text()='Liên kết mạng xã hội']
${menu_ban_va_ma_QR}                        //*[text()='Thiết lập chung']/ancestor::div[@role='button']/following-sibling::div//p[text()='Bàn và mã QR']
${menu_chinh_sua_giao_dien}                 //p[text()='Trang trí cửa hàng']/ancestor::div[@role='button']/following-sibling::div//p[text()='Chỉnh sửa giao diện']
${button_chinh_sua_giao_dien}               //button[text()='Chỉnh sửa giao diện']
${tab_thiet_lap_phi_van_chuyen}             //*[text()='Thiết lập phí vận chuyển']
${menu_thiet_lap_ten_mien}                  //*[text()='Thiết lập chung']/ancestor::div[@role='button']/following-sibling::div//p[text()='Tên miền']
${menu_kho_giao_dien_fnb}                   //p[text()='Trang trí cửa hàng']/ancestor::div[@role='button']/following-sibling::div//p[text()='Kho giao diện']
${menu_lien_ket_mang_xa_hoi_fnb}            //*[text()='Liên kết mạng xã hội']
${button_xem_thuc_don_dien_tu}              //*[text()='Xem thực đơn điện tử']
${button_xem_website_ban_hang}              //*[text()='Xem website bán hàng']
${button_xem_website_truc_tuyen}            //*[text()='Xem website trực tuyến']
${text_ban_dang_ngoi_ban}                   //*[contains(text(),'Bạn đang ngồi bàn')]
${button_don_hang}                          (//*[text()='Đơn hàng'])[last()]
${button_thuc_don}                          //*[text()='Thực đơn']
${button_bo_qua}                            //*[text()='Bỏ qua']
${menu_cai_dat_hien_thi}                    //*[text()='Thiết lập chung']/parent::div/parent::div/following-sibling::div//*[text()='Cài đặt hiển thị']
${img-feature-release}                      //*[contains(@src,'admin_merchant/img-new-feature')]
${button_close_img-feature-release}         //*[contains(@src,'admin_merchant/img-new-feature')]/following-sibling::button
*** Keywords ***
Đi đến màn hình admin merchant FnB
    [Arguments]    ${token}=${access_token}
    ${token}    remove string    ${token}    Bearer    ${SPACE}
    Open browser url       ${URL_ADMIN_MERCHANT}/fnb/sso?platform=fnb&code=${token}    ${browser}
    wait until page finish loading
    Kiểm tra có popup new feature và đóng popup

Mở admin merchant FnB trong tab mới
    [Arguments]    ${token}=${access_token}
    ${token}    remove string    ${token}    Bearer    ${SPACE}
    Open url in new tab     ${URL_ADMIN_MERCHANT}/fnb/sso?platform=fnb&code=${token}
    wait until page finish loading
    Kiểm tra có popup new feature và đóng popup

Kiểm tra có popup new feature và đóng popup
    ${check}    run keyword and return status    page should contain element    ${img-feature-release}
    run keyword if    ${check}   Đóng popup new feature

Đóng popup new feature
    wait element and click    ${button_close_img-feature-release}

Click menu website của tôi
    wait element and click    ${menu_website_cua_toi_fnb}

Click menu thiết lập đồng bộ
    wait element and click    ${menu_thiet_lap_dong_bo}

Click menu cài đặt hiển thị
    wait element and click    ${menu_cai_dat_hien_thi}

Click menu thông tin liên hệ FnB
    wait element and click    ${menu_thong_tin_lien_he_fnb}

Click menu thiết lập bảng giá bán
    wait element and click    ${menu_thiet_lap_bang_gia_ban_fnb}

Click menu ngôn ngữ và tiền tệ
    wait element and click    ${menu_ngon_ngu_va_tien_te_fnb}

Click menu liên kết mạng xã hội
    wait element and click    ${menu_lien_ket_mang_xa_hoi_fnb}

Click menu kho giao diện FnB
    wait element and click    ${menu_kho_giao_dien_fnb}

Click xem thực đơn điện tử
    wait element and click    ${button_xem_thuc_don_dien_tu}

Click menu bàn và mã QR
    wait element and click    ${menu_ban_va_ma_QR}

Click menu chỉnh sửa giao diện
    wait element and click    ${menu_chinh_sua_giao_dien}

Click button chỉnh sửa giao diện
    wait element and click    ${button_chinh_sua_giao_dien}

Click menu thiết lập phí vận chuyển
    wait element and click    ${tab_thiet_lap_phi_van_chuyen}

Click menu thiết lập tên miền
    wait element and click    ${menu_thiet_lap_ten_mien}

Kiểm tra hiển thị sang màn theme emenu
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    wait until page contains element         ${text_ban_dang_ngoi_ban}    30s
#    @{window_titles}      get window titles
#    should be equal    ${window_titles}[1]      theme.kiotvietweb.vn/fnb/${retailer_id}-${BRANCH_ID}-_all

Click xem website bán hàng
    wait element and click    ${button_xem_website_ban_hang}

Click xem website trực tuyến
    wait element and click    ${button_xem_website_truc_tuyen}

Kiểm tra hiển thị sang màn website bán hàng
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    wait until page contains element         ${button_don_hang}     30s
#    @{window_titles}      get window titles
#    should be equal    ${window_titles}[1]      KiotVietWeb - Home

Kiểm tra hiển thị sang màn website trực tuyến
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    FOR    ${i}    IN RANGE    5
        ${check}    run keyword and return status     wait until element is visible        ${button_thuc_don}     10s
        exit for loop if    ${check}
        run keyword if     '${i}'=='4'    fail
        reload page
    END
