*** Settings ***
Resource    ../../../Common/Lib/import.robot
Resource    ../../../Api/Fnb/api_access_fnb.robot
Resource    ../../../Api/Fnb/api_thong_tin_cua_hang_fnb.robot

*** Variables ***
${link_huong_dan_lay_lien_ket_messenger}            //*[text()='Messenger']/following-sibling::a/*[text()='Hướng dẫn lấy liên kết']
${link_huong_dan_lay_lien_ket_zalo}                 //*[text()='Zalo']/following-sibling::a/*[text()='Hướng dẫn lấy liên kết']
${link_huong_dan_lay_lien_ket_instagram}            //*[text()='Instagram']/following-sibling::a/*[text()='Hướng dẫn lấy liên kết']
${link_huong_dan_lay_lien_ket_telegram}             //*[text()='Telegram']/following-sibling::a/*[text()='Hướng dẫn lấy liên kết']
${bai_viet_lay_link_fb}                             //h1[text()='Cách lấy link bài viết, trang cá nhân, fanpage trên Facebook đơn giản']
${bai_viet_lay_link_zalo}                           //h1[text()='Bật mí cách lấy link Zalo cực đơn giản mà bạn sẽ cần!']
${bai_viet_lay_link_instagram}                      //h1[text()='Cách lấy, sao chép link Instagram cá nhân hoặc của người khác']
${bai_viet_lay_link_telegram}                       //h1[text()='Bật mí cách lấy link Zalo cực đơn giản mà bạn sẽ cần!']
${toggle_messenger_enable}                          //*[text()='Messenger']/parent::div/following-sibling::div//span[contains(@class,'Mui-checked')]
${toggle_messenger}                                 (//*[text()='Messenger']/parent::div/following-sibling::div//span)[1]
${toggle_zalo_enable}                               //*[text()='Zalo']/parent::div/following-sibling::div//span[contains(@class,'Mui-checked')]
${toggle_zalo}                                      (//*[text()='Zalo']/parent::div/following-sibling::div//span)[1]
${toggle_instagram_enable}                          //*[text()='Instagram']/parent::div/following-sibling::div//span[contains(@class,'Mui-checked')]
${toggle_instagram}                                 (//*[text()='Instagram']/parent::div/following-sibling::div//span)[1]
${toggle_telegram_enable}                           //*[text()='Telegram']/parent::div/following-sibling::div//span[contains(@class,'Mui-checked')]
${toggle_telegram}                                  (//*[text()='Telegram']/parent::div/following-sibling::div//span)[1]
${toggle_hotline_enable}                            //*[text()='Hotline']/parent::div/following-sibling::div//span[contains(@class,'Mui-checked')]
${toggle_hotline}                                   (//*[text()='Hotline']/parent::div/following-sibling::div//span)[1]
${toast_luu_thay_doi_thanh_cong}                    //*[text()='Lưu thay đổi thành công']
${button_luu_thay_doi_lien_ket_mxh}                 //*[text()='Lưu thay đổi']
${textbox_nhap_link_messenger}                      //*[text()='Messenger']/parent::div/parent::div/following-sibling::div//input
${textbox_nhap_link_zalo}                           //*[text()='Zalo']/parent::div/parent::div/following-sibling::div//input
${textbox_nhap_link_instagram}                      //*[text()='Instagram']/parent::div/parent::div/following-sibling::div//input
${textbox_nhap_link_telegram}                       //*[text()='Telegram']/parent::div/parent::div/following-sibling::div//input

*** Keywords ***
Click button lưu thay đổi liên kết mạng xã hội
    wait element and click    ${button_luu_thay_doi_lien_ket_mxh}
    page should contain element     ${toast_luu_thay_doi_thanh_cong}

Bật toggle liên kết messenger
    ${check}    run keyword and return status    page should contain element    ${toggle_messenger_enable}
    run keyword if    '${check}'=='False'       click element    ${toggle_messenger}
    run keyword and ignore error    Click button lưu thay đổi liên kết mạng xã hội

Tắt toggle liên kết messenger
    ${check}    run keyword and return status    page should contain element    ${toggle_messenger_enable}
    run keyword if    '${check}'=='True'       click element    ${toggle_messenger_enable}
    run keyword and ignore error    Click button lưu thay đổi liên kết mạng xã hội

Nhập link messenger
    [Arguments]    ${facebook}=random
    ${random}    generate random string    10       [LETTERS][NUMBERS]
    ${facebook}    set variable if    '${facebook}'=='random'    ${random}    ${facebook}
    ${facebook}    run keyword if    '${facebook}'=='${random}'    catenate    https://www.facebook.com/${random}
    Press Keys      ${textbox_nhap_link_messenger}      CTRL+a
    sleep    1s
    press keys    None    BACKSPACE
    wait element and input text    ${textbox_nhap_link_messenger}    ${facebook}
    set test variable    ${facebook}    ${facebook}

Nhập link zalo
    [Documentation]    nhập sdt
    [Arguments]    ${so_dien_thoai}=random
    ${random}     generate random string     7     [NUMBERS]
    ${so_dien_thoai}     set variable if        '${so_dien_thoai}'=='random'    ${random}       ${so_dien_thoai}
    ${so_dien_thoai}    run keyword if    '${so_dien_thoai}'=='${random}'    catenate    098${random}
    ${zalo}    catenate    https://zalo.me/${so_dien_thoai}
    Press Keys      ${textbox_nhap_link_zalo}      CTRL+a
    sleep    1s
    press keys    None    BACKSPACE
    wait element and input text    ${textbox_nhap_link_zalo}    ${zalo}
    set test variable    ${zalo}    ${zalo}

Nhập link instagram
    [Arguments]    ${instagram}=https://www.instagram.com/_charmwae
    Press Keys      ${textbox_nhap_link_instagram}      CTRL+a
    sleep    1s
    press keys    None    BACKSPACE
    wait element and input text    ${textbox_nhap_link_instagram}    ${instagram}
    set test variable    ${instagram}    ${instagram}

Nhập link telegram
    [Arguments]    ${telegram}=https://t.me/grubngo
    Press Keys      ${textbox_nhap_link_telegram}      CTRL+a
    sleep    1s
    press keys    None    BACKSPACE
    wait element and input text    ${textbox_nhap_link_telegram}    ${telegram}
    set test variable    ${telegram}    ${telegram}

Bật toggle liên kết zalo
    ${check}    run keyword and return status    page should contain element    ${toggle_zalo_enable}
    run keyword if    '${check}'=='False'       click element    ${toggle_zalo}
    run keyword and ignore error    Click button lưu thay đổi liên kết mạng xã hội

Tắt toggle liên kết zalo
    ${check}    run keyword and return status    page should contain element    ${toggle_zalo_enable}
    run keyword if    '${check}'=='True'       click element    ${toggle_zalo_enable}
    run keyword and ignore error    Click button lưu thay đổi liên kết mạng xã hội

Bật toggle liên kết instagram
    ${check}    run keyword and return status    page should contain element    ${toggle_instagram_enable}
    run keyword if    '${check}'=='False'       click element    ${toggle_instagram}
    run keyword and ignore error    Click button lưu thay đổi liên kết mạng xã hội

Tắt toggle liên kết instagram
    ${check}    run keyword and return status    page should contain element    ${toggle_instagram_enable}
    run keyword if    '${check}'=='True'       click element    ${toggle_instagram_enable}
    run keyword and ignore error    Click button lưu thay đổi liên kết mạng xã hội

Bật toggle liên kết telegram
    ${check}    run keyword and return status    page should contain element    ${toggle_telegram_enable}
    run keyword if    '${check}'=='False'       click element    ${toggle_telegram}
    run keyword and ignore error    Click button lưu thay đổi liên kết mạng xã hội

Tắt toggle liên kết telegram
    ${check}    run keyword and return status    page should contain element    ${toggle_telegram_enable}
    run keyword if    '${check}'=='True'       click element    ${toggle_telegram_enable}
    run keyword and ignore error    Click button lưu thay đổi liên kết mạng xã hội

Bật toggle liên kết hotline
    ${check}    run keyword and return status    page should contain element    ${toggle_hotline_enable}
    run keyword if    '${check}'=='False'       click element    ${toggle_hotline}
    run keyword and ignore error    Click button lưu thay đổi liên kết mạng xã hội

Tắt toggle liên kết hotline
    ${check}    run keyword and return status    page should contain element    ${toggle_hotline_enable}
    run keyword if    '${check}'=='True'       click element    ${toggle_hotline}
    run keyword and ignore error    Click button lưu thay đổi liên kết mạng xã hội

Switch sang tab trình duyệt vừa mở
    @{windows}                          get window handles
    ${lenght}    get length    ${windows}
    ${lenght}    evaluate    ${lenght}-1
    switch window                       ${windows}[${lenght}]

Kiểm tra link hướng dẫn lấy liên kết messenger
    wait element and click    ${link_huong_dan_lay_lien_ket_messenger}
    Switch sang tab trình duyệt vừa mở
    wait until page contains element    ${bai_viet_lay_link_fb}

Kiểm tra link hướng dẫn lấy liên kết zalo
    wait element and click    ${link_huong_dan_lay_lien_ket_zalo}
    Switch sang tab trình duyệt vừa mở
    wait until page contains element    ${bai_viet_lay_link_zalo}

Kiểm tra link hướng dẫn lấy liên kết instagram
    wait element and click    ${link_huong_dan_lay_lien_ket_instagram}
    Switch sang tab trình duyệt vừa mở
    wait until page contains element    ${bai_viet_lay_link_instagram}

Kiểm tra link hướng dẫn lấy liên kết telegram
    wait element and click    ${link_huong_dan_lay_lien_ket_telegram}
    Switch sang tab trình duyệt vừa mở
    wait until page contains element    ${bai_viet_lay_link_telegram}




