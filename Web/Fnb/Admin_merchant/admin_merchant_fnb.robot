*** Settings ***
Resource    ../../../Common/Lib/import.robot
Resource    ../../../Api/Fnb/api_access_fnb.robot

*** Variables ***
${menu_website_cua_toi_fnb}                 //*[text()='Website của tôi']
${menu_thong_tin_cua_hang_fnb}              //*[text()='Thiết lập hiển thị']/ancestor::*[@id="panel1a-header"]/following-sibling::div//*[text()='Thông tin cửa hàng']
${menu_thiet_lap_bang_gia_ban_fnb}          //*[text()='Thiết lập hiển thị']/ancestor::*[@id="panel1a-header"]/following-sibling::div//*[text()='Thiết lập bảng giá bán']
${menu_ban_va_ma_QR}                        //*[text()='Bán tại cửa hàng']/ancestor::*[@id="panel1a-header"]/following-sibling::div//*[text()='Bàn và mã QR']
${tab_thiet_lap_phi_van_chuyen}             //*[text()='Thiết lập phí vận chuyển']
${menu_thiet_lap_ten_mien}                  //*[text()='Bán trực tuyến']/ancestor::*[@id="panel1a-header"]/following-sibling::div//*[text()='Thiết lập tên miền']
${menu_mau_hien_thi_giao_dien_fnb}          (//*[text()='Mẫu hiển thị giao diện'])[1]
${menu_lien_ket_mang_xa_hoi_fnb}            //*[text()='Liên kết mạng xã hội']
${button_xem_thuc_don_dien_tu}              //*[text()='Xem thực đơn điện tử']
${button_xem_website_ban_hang}              //*[text()='Xem website bán hàng']
${text_ban_dang_ngoi_ban}                   //*[contains(text(),'Bạn đang ngồi bàn')]
${button_don_hang}                          (//*[text()='Đơn hàng'])[last()]
${button_bo_qua}                            //*[text()='Bỏ qua']
${menu_cai_dat_hien_thi}                    //*[text()='Thiết lập chung']/parent::div/parent::div/following-sibling::div//*[text()='Cài đặt hiển thị']
*** Keywords ***
Đi đến màn hình admin merchant FnB
    [Arguments]    ${token}=${access_token}
    ${token}    remove string    ${token}    Bearer    ${SPACE}
    Open browser url       ${URL_ADMIN_MERCHANT}/fnb/sso?platform=fnb&code=${token}    ${browser}
    wait until page finish loading

Mở admin merchant FnB trong tab mới
    [Arguments]    ${token}=${access_token}
    ${token}    remove string    ${token}    Bearer    ${SPACE}
    Open url in new tab     ${URL_ADMIN_MERCHANT}/fnb/sso?platform=fnb&code=${token}
    wait until page finish loading

Click menu cài đặt hiển thị
    wait element and click    ${menu_cai_dat_hien_thi}

Click menu thông tin cửa hàng FnB
    wait element and click    ${menu_thong_tin_cua_hang_fnb}

Click menu mẫu hiển thị giao diện FnB
    wait element and click    ${menu_mau_hien_thi_giao_dien_fnb}
    run keyword and ignore error    wait element and click    ${button_bo_qua}

Click xem thực đơn điện tử
    wait element and click    ${button_xem_thuc_don_dien_tu}

Click menu bàn và mã QR
    wait element and click    ${menu_ban_va_ma_QR}

Click menu thiết lập phí vận chuyển
    wait element and click    ${tab_thiet_lap_phi_van_chuyen}

Click menu thiết lập tên miền
    wait element and click    ${menu_thiet_lap_ten_mien}

Kiểm tra hiển thị sang màn theme emenu
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    page should contain element         ${text_ban_dang_ngoi_ban}
    @{window_titles}      get window titles
    should be equal    ${window_titles}[1]      KiotVietWeb - Home

Click xem website bán hàng
    wait element and click    ${button_xem_website_ban_hang}

Kiểm tra hiển thị sang màn website bán hàng
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    page should contain element         ${button_don_hang}
    @{window_titles}      get window titles
    should be equal    ${window_titles}[1]      KiotVietWeb - Home