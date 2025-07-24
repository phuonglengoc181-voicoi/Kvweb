*** Settings ***
Resource        ../../Common/Lib/common_web_keywords.robot
Resource        ../../Common/Lib/common_kiotviet_keywords.robot
Resource        ../../Resources/Environment_Data/Env_Product/${env}.robot

*** Keywords ***
Nhập 'Tên gian hàng'
    [Arguments]     ${user_name}
    wait element and input text      ${textbox_ten_gian_hang}        ${user_name}

Nhập 'Tên đăng nhập'
    [Arguments]     ${merchant_name}
    wait element and input text      ${textbox_ten_dang_nhap}        ${merchant_name}

Nhập 'Mật khẩu'
    [Arguments]     ${password}
    SeleniumLibrary.input text      ${textbox_password}             ${password}

Đăng nhập quản lý
    SeleniumLibrary.click button    ${button_quan_ly}
    SeleniumLibrary.wait until page contains element    ${title_kiotviet}

Đăng nhập quản lý FnB trên Kiotviet
    [Arguments]     ${URL}     ${merchant_name}     ${user_name}    ${password}
    Open browser url      ${URL}   ${browser}
    Wait until page finish loading
    Nhập 'Tên gian hàng'    ${merchant_name}
    Nhập 'Tên đăng nhập'    ${user_name}
    Nhập 'Mật khẩu'         ${password}
    Đăng nhập quản lý
    Wait until page finish loading
    Tắt quảng cáo

Đăng nhập vào quản lý
    [Arguments]     ${user_name}    ${password}
    Nhập 'Tên đăng nhập'    ${user_name}
    Nhập 'Mật khẩu'         ${password}
    Đăng nhập quản lý
    Wait until page finish loading
    wait until element is visible    ${label_tong_quan}        30s
    Wait until page finish loading

Đăng nhập lần đầu trên Kiotviet
    [Arguments]     ${URL}    ${user_name}    ${password}
    Nhập 'Tên đăng nhập'        ${user_name}
    Nhập 'Mật khẩu'             ${password}
    Đăng nhập quản lý
    Tạo dữ liệu mẫu
#    Wait Element And Click      ${button_hoan_thanh}        30s
    Wait until page finish loading

Tạo dữ liệu mẫu
    run keyword and ignore error    wait until element is visible    ${popup_tao_du_lieu_mau}
    ${count}    get element count       ${popup_tao_du_lieu_mau}
    run keyword if    ${count}>0    run keywords    click element    ${radio_sap_mo}
    ...     AND     click element    ${combo_box_tai_cua_hang}
    ...     AND     click element    ${radio_it_hon_5}
    ...     AND     click element    ${button_hoan_thanh_data_mau}

Tắt quảng cáo
    ${check}    ${none}    run keyword and ignore error      wait element and click      ${popup_quang_cao}     20s
    run keyword if      '${check}'=='PASS'    execute javascript click on element by xpath     ${button_close_qc}
    Wait until page finish loading

Click đăng xuất tài khoản
    Wait Element And Click              ${button_nguoi_dung}
    wait element and click              ${button_dang_xuat}
    wait until element is visible       ${textbox_ten_dang_nhap}

Đăng ký dùng thử bán online
    wait element and click              ${label_ban_online}
    wait element and click              ${button_dung_thu_ngay_ban_onl}
    wait element and click              ${button_dung_thu_ngay_popup}
#    wait element and click              ${button_hoan_thanh}

Hiện thị đăng ký dùng thử thành công
    wait until element is visible       ${label_dang_ky_dung_thu_success}

Click vào thiết lập kênh bán trên popup
    wait element and click              ${button_thiet_lap_kenh_ban}

Kiểm tra đi tới màn hình thiết lập
    wait until element is visible       ${label_tich_hop_kenh_ban}

Select iframe fnb
    [Arguments]                         ${iframe}
    wait until page contains element    ${iframe}    90s
    wait until keyword succeeds         1 minute     5 seconds    element should be visible    ${iframe}
    select frame                        ${iframe}

Kiểm tra đi tới iframe website bán hàng từ màn hình Dashboard Fnb
    Kiểm tra có popup đăng ký vay vốn VPBank
    mouse over                ${menu_ban_online}
    wait element and click    ${menu_website_ban_hang}
    wait until page finish loading
    Select iframe fnb         ${kvw-iframe-wrapper}
    wait until element is visible    ${button_xem_thuc_don_dien_tu_fnb}

Kiểm tra có popup đăng ký vay vốn VPBank
    ${check}    run keyword and return status    page should contain element    ${popup_dang_ky_vay_von_vpbank}
    run keyword if    '${check}'=='True'    click element using js    ${button_close_qc}

*** Variables ***
${popup_dang_ky_vay_von_vpbank}      //img[@src="https://cdn-ktarget.citigo.com.vn/cms/image/20250718/17528518161707-vp-popup-desktop-1687a6568a65b9.png"]
${kvw-iframe-wrapper}                //div[@id="kvw-iframe-wrapper"]/iframe
${button_xem_thuc_don_dien_tu_fnb}   //button[text()='Xem thực đơn điện tử']
${menu_ban_online}                   //a[normalize-space()='Bán Online']
${menu_website_ban_hang}             //a[normalize-space()='Website bán hàng']
${textbox_ten_dang_nhap}             //*[@id='UserName']
${textbox_password}                  //*[@id='Password']
${textbox_ten_gian_hang}             //*[@id='Retailer']
${button_quan_ly}                    //button[@id='btn-login']
${title_kiotviet}                    //img[@title='Phần mềm quản lý bán hàng']
${label_tong_quan}                   //a[text()='Tổng quan']
${button_xem_ngay}                   //button[text()='Xem ngay']
${button_nguoi_dung}                 //*[@id="mainHeader"]//a[@class="dpib userName"]
${button_dang_xuat}                  (//a[@ng-click="logout()"])[1]
${popup_quang_cao}                   //label[normalize-space()='Không hiển thị lại lần sau']
${button_close_qc}                   (//span[@class='vodal-close'])[1]
${button_hoan_thanh}                 //a[@ng-click='confirmIntitialData()']
${label_ban_online}                  //span[normalize-space()='Bán online']
${button_dung_thu_ngay_ban_onl}      (//a[normalize-space()='Dùng thử ngay'])[1]
${button_dung_thu_ngay_popup}        //omni-channel-popup-register-trial//button[text()=' Dùng thử ngay ']
${label_dang_ky_dung_thu_success}    //span[text()='Đăng kí dùng thử thành công']
${button_thiet_lap_kenh_ban}         //a[text()='Thiết lập kênh bán']
${label_tich_hop_kenh_ban}           //h3[text()='Tích hợp kênh bán']
${popup_tao_du_lieu_mau}             //h3[text()='Tạo dữ liệu mẫu']
${radio_sap_mo}                      //label[text()='Sắp mở']
${combo_box_tai_cua_hang}            //label[text()='Tại cửa hàng']
${radio_it_hon_5}                    //label[text()='Ít hơn 5']
${button_hoan_thanh_data_mau}        //a[normalize-space()='Hoàn thành']