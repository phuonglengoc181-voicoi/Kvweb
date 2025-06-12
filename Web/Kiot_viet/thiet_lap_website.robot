*** Settings ***
Resource    ../../Common/Lib/import.robot
Resource    ../Retail/theme.robot
Resource    ../Retail/admin.robot
*** Keywords ***
Đi đến iframe 'Thiết lập website'
    [Arguments]    ${RETAILER_NAME}     ${retailer_id}     ${bearertoken}       ${browser}=${browser}
    ${token_kv}    remove string    ${bearertoken}    Bearer    ${SPACE}
    Open browser url       https://www.mykiot.vn/iframe/index?retailer_code=${RETAILER_NAME}&retailer_id=${retailer_id}&tokenKV=${token_kv}&${ENV_SRC}    ${browser}
    wait until page finish loading
    Select iframe       ${iframe}

Select iframe
    [Arguments]                         ${iframe}
    wait until page contains element    ${iframe}    90s
    wait until keyword succeeds         1 minute     5 seconds    element should be visible    ${iframe}
    select frame                        ${iframe}

Đi đến 'Thiết lập website'
    go to   ${url_thiet_lap_website}
    wait until page finish loading

Đi đến 'Thiết lập cửa hàng'
    go to   ${url_thiet_lap_cua_hang}
    wait until page finish loading

Ngừng xuất bản website
    wait element and click      ${button_ngung_xuat_ban}
    wait element and click      ${button_xac_nhan_ngung_xuat_ban}
    wait until page finish loading

Click button ngừng xuất bản
    wait element and click      ${button_ngung_xuat_ban}

Click button ngừng xuất bản và click hủy
    wait element and click      ${button_ngung_xuat_ban}
    wait element and click      ${button_huy}

Click button Hủy trên popup Thiết lập hàng hóa hiển thị lên website
    wait element and click      ${button_huy}

Xuất bản website
    wait element and click      ${button_xuat_ban_website}
    page should contain element    ${text_xuat_ban_thanh_cong}
    wait until page finish loading

Kết nối tên miền và kiểm tra hiển thị màn kvpos tên miền
    wait element and click    ${button_ket_noi_ten_mien}
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    wait until page finish loading
    page should contain element         ${status_ten_mien_da_ket_noi}

Click chỉnh sửa thông tin website và kiểm tra hiển thị màn kvpos thông tin cửa hàng
    wait element and click    ${button_chinh_sua_thong_tin}
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    wait until page finish loading
    page should contain element         ${title_thong_tin_lien_he}

Click xem website và kiểm tra hiển thị website bán hàng
    wait element and click    ${button_xem_website}
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    wait until page finish loading
    page should contain element        ${menu_gio_hang}
    page should contain element        ${textbox_tim_kiem_san_pham}

Click thiết lập mở rộng
    wait element and click    ${button_thiet_lap_mo_rong}
    wait until page finish loading

Click chia sẻ website
    wait element and click    ${button_chia_se_website}     30s
    wait until page finish loading

Click đồng bộ và kiểm tra đồng bộ đang xử lý
    wait element and click    ${button_dong_bo}
    page should contain element    ${button_dang_dong_bo}
    page should contain element    ${text_dong_bo_dang_xy_ly}

Tick checkbox hàng hóa dịch vụ
    ${check}    run keyword and return status    page should contain element    ${checkbox_hang_hoa_dich_vu_unchecked}
    run keyword if    ${check}      click element    ${checkbox_hang_hoa_dich_vu_unchecked}
    run keyword and ignore error    Click button Lưu
    Click button Hủy trên popup Thiết lập hàng hóa hiển thị lên website

Bỏ tick checkbox hàng hóa dịch vụ
    ${check}    run keyword and return status    page should contain element    ${checkbox_hang_hoa_dich_vu_checked}
    run keyword if    ${check}      click element    ${checkbox_hang_hoa_dich_vu_checked}
    run keyword and ignore error    Click button Lưu
    run keyword and ignore error    Click button Hủy trên popup Thiết lập hàng hóa hiển thị lên website

Tắt thiết lập cho phép khách đặt mua khi hết hàng
    ${check}    run keyword and return status    page should contain element    ${radio_btn_cho_phep_khach_dat_mua_khi_het_hang_checked}
    run keyword if    ${check}      scroll element into view    ${radio_btn_cho_phep_khach_dat_mua_khi_het_hang_checked}
    run keyword if    ${check}      wait element and click    ${radio_btn_cho_phep_khach_dat_mua_khi_het_hang_checked}
    run keyword and ignore error    Click button Lưu
    run keyword and ignore error    Click button Hủy trên popup Thiết lập hàng hóa hiển thị lên website

Bật thiết lập Ẩn hàng hóa đã hết lên website
    ${check}    run keyword and return status    page should contain element    ${radio_btn_an_hang_hoa_da_het_len_website_uncheck}
    run keyword if    ${check}      scroll element into view    ${radio_btn_an_hang_hoa_da_het_len_website_uncheck}
    run keyword if    ${check}      wait element and click    ${radio_btn_an_hang_hoa_da_het_len_website_uncheck}
    run keyword and ignore error    Click button Lưu
    run keyword and ignore error    Click button Hủy trên popup Thiết lập hàng hóa hiển thị lên website

Click button Lưu thay đổi
    scroll element into view    ${button_luu_thay_doi}
    wait element and click    ${button_luu_thay_doi}
    wait until page finish loading

Click button Lưu
    wait element and click    ${button_luu}
    wait until page finish loading

Switch sang tab trình duyệt vừa mở
    @{windows}                          get window handles
    ${lenght}    get length    ${windows}
    ${lenght}    evaluate    ${lenght}-1
    switch window                       ${windows}[${lenght}]

*** Variables ***
${button_dung_thu_ngay}                     //button[text()="Dùng thử ngay"]
${url_thiet_lap_website}                    ${web_url}/PosParameter#tab-mykiot
${button_ket_noi_ten_mien}                  //p[text()="Kết nối tên miền"]
${button_chinh_sua_thong_tin}               //button[text()="Chỉnh sửa thông tin"]
${button_xem_website}                       //a/button[text()="Xem website"]
${button_chia_se_website}                   //button[text()="Chia sẻ website"]
${button_dong_bo}                           //button[text()="Đồng bộ"]
${button_dang_dong_bo}                      //button[text()="Đang đồng bộ..."]
${text_dong_bo_dang_xy_ly}                  //p[text()="Quá trình đồng bộ đang được xử lý. Vui lòng kiểm tra lại sau"]
${button_thiet_lap_mo_rong}                 //button[text()="Thiết lập mở rộng"]
${button_menu_website}                      //button[@class="mk-create-btn"]
${button_thiet_lap_website}                 //button[text()="Thiết lập website"]
${url_thiet_lap_cua_hang}                   ${web_url}/PosParameter#tab-product
${button_xuat_ban_website}                  //button[text()="Xuất bản website"]
${text_xuat_ban_thanh_cong}                 //p[text()="Xuất bản thành công!"]
${button_ngung_xuat_ban}                    (//button[text()="Ngừng xuất bản"])[1]
${button_xac_nhan_ngung_xuat_ban}           (//button[text()="Ngừng xuất bản"])[last()]
${button_huy}                               //button[text()="Hủy"]
${button_xong}                              //button[text()="Xong"]
${button_chia_se_website}                   //button[text()="Chia sẻ website"]
${checkbox_hang_hoa_combo}                  //p[text()="Combo - Đóng gói"]/preceding-sibling::span/input
${checkbox_hang_hoa_dich_vu}                //p[text()="Dịch vụ"]/preceding-sibling::span/input
${checkbox_hang_hoa_dich_vu_checked}        //p[text()="Dịch vụ"]/preceding-sibling::span/input[@checked]
${checkbox_hang_hoa_dich_vu_unchecked}      //p[text()="Dịch vụ"]/preceding-sibling::span/input[not(@checked)]
${radio_btn_cho_phep_dat_hang_khi_het_ton_kho}              //p[text()="Cho phép khách có thể đặt mua khi hết hàng"]/preceding-sibling::span/span[1]
${radio_btn_cho_phep_khach_dat_mua_khi_het_hang_checked}      //p[text()="Cho phép khách đặt mua khi hết hàng"]/preceding-sibling::span/span[contains(@class,"Mui-checked")]
${radio_btn_an_hang_hoa_da_het_len_website_uncheck}     //p[text()="Ẩn hàng hóa đã hết lên website"]/preceding-sibling::span/span[1][not(contains(@class,"Mui-checked"))]
${radio_btn_an_hang_hoa_da_het_len_website}             //p[text()="Ẩn hàng hóa đã hết lên website"]/preceding-sibling::span/span[1]
${button_luu_thay_doi}                      //button[text()="Lưu thay đổi"]
${status_ten_mien_da_ket_noi}               //p[text()="Đã kết nối"]
${button_luu}                               //button[text()="Lưu"]

