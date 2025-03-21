*** Settings ***
Resource    ../../../Common/Lib/import.robot
Resource    ../../../Api/Fnb/api_access_fnb.robot
Resource    ../../../Api/Fnb/api_thong_tin_cua_hang_fnb.robot

*** Variables ***
${button_xem_thu_theme_thuc_don_ca_phe_KV}      //*[text()='Thực Đơn Cà Phê KV']/parent::div/parent::div/parent::div/parent::div/following-sibling::div/*[text()='Xem thử']
${button_tuy_chinh_giao_dien}                   //button[text()='Tùy chỉnh giao diện']
${button_dang_ap_dung_disable}                  //button[text()='Đang áp dụng' and @disabled]
${title_chon_mau_sac_chu_de}                    //*[text()='Chọn màu sắc chủ đề']
${button_ap_dung_disable}                       //button[text()='Áp dụng' and @disabled]
${button_ap_dung}                               //button[text()='Áp dụng']
${popup_ap_dung_mau_hien_thi_thanh_cong}        //*[text()='Áp dụng mẫu hiển thị thành công']
${background_theme_header}                      (//div[contains(@style,"transform")])[1]/preceding-sibling::div
${icon_chon_mau_theme_blue}                     //div[@style='background-color: rgb(0, 112, 244);']
${icon_chon_mau_theme_orange}                   //div[@style='background-color: rgb(204, 103, 11);']
${button_xem_website_ban_hang}                  //*[text()='Xem website bán hàng']
*** Keywords ***
Get tên theme FnB đang áp dụng
    ${resp}    Get thông tin cửa hàng trên theme FnB
    ${theme_name}    get value from json    ${resp.json()}    $..data.merchant.theme_name
    set test variable    ${theme_name}    ${theme_name}[0]
    [Return]    ${theme_name}

Check hiển thị theme đã áp dụng thì button 'Đang áp dụng' bị disable
    ${theme_name}   Get tên theme FnB đang áp dụng
    page should contain element    //*[text()='${theme_name}']/parent::div/parent::div/parent::div/parent::div/following-sibling::div/button[text()='Đang áp dụng' and @disabled]

Click xem theme đang áp dụng
    ${theme_name}   Get tên theme FnB đang áp dụng
    wait element and click    //*[text()='${theme_name}']

Kiểm tra hiển thị button Tùy chỉnh giao diện và button Đang áp dụng bị disable
    page should contain element    ${button_tuy_chinh_giao_dien}
    page should contain element    ${button_dang_ap_dung_disable}

Click button tùy chỉnh giao diện và kiểm tra hiển thị trang xem thử với btn 'Áp dụng' bị disable
    sleep    5s
    Click element using JS    ${button_tuy_chinh_giao_dien}
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    wait until page contains element    ${title_chon_mau_sac_chu_de}
    wait until page contains element    ${button_ap_dung_disable}

Click button xem thử theme Thực Đơn Cà Phê KV
    sleep    5s
    wait element and click    ${button_xem_thu_theme_thuc_don_ca_phe_KV}
    @{windows}                          get window handles
    switch window                       ${windows}[1]

Chọn màu sắc chủ đề khác với màu sắc chủ đề hiện tại
    ${check}    run keyword and return status    wait element and click    (//div[contains(@class,'active selected')]/following-sibling::div)[last()]
    run keyword if    '${check}'=='False'    wait element and click    (//div[contains(@class,'active selected')]/preceding-sibling::div)[1]

Kiểm tra button 'Áp dụng' enable và click áp dụng thành công
    page should not contain element    ${button_ap_dung_disable}
    page should contain element    ${button_ap_dung}
    wait element and click    ${button_ap_dung}
    wait until page contains element    ${popup_ap_dung_mau_hien_thi_thanh_cong}    15s

Kiểm tra hiển thị màu sắc mặc định của theme Thực Đơn Cà Phê KV
    select frame    ${iframe_theme_xem_thu}
    ${property_value}    Get CSS Property Value   ${background_theme_header}    background
    should contain    ${property_value}    rgb(204, 103, 11)

Chọn màu sắc chủ đề là màu xanh blue và kiểm tra theme hiển thị màu như đã chọn
    unselect frame
    wait element and click      ${icon_chon_mau_theme_orange}
    wait element and click      ${icon_chon_mau_theme_blue}
    sleep    5s
    page should not contain element    ${button_ap_dung_disable}
    page should contain element    ${button_ap_dung}
    select frame    ${iframe_theme_xem_thu}
    ${property_value}    Get CSS Property Value   ${background_theme_header}    background
    should contain    ${property_value}    rgb(0, 112, 244)

Click button áp dụng theme mới màu blue và kiểm tra giao diện theme thay đổi theo giao diện vừa áp dụng
    unselect frame
    wait element and click    ${button_ap_dung}
    page should contain element    ${popup_ap_dung_mau_hien_thi_thanh_cong}
    wait element and click    ${button_xem_website_ban_hang}
    @{windows}                          get window handles
    switch window                       ${windows}[2]
    ${property_value}    Get CSS Property Value   ${background_theme_header}    background
    should contain    ${property_value}    rgb(0, 112, 244)