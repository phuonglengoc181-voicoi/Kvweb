*** Settings ***
Resource    ../../Common/Lib/import.robot
*** Keywords ***
Đi đến 'Thiết lập giao diện website'
    go to   ${url_thiet_lap_giao_dien_website}
    wait until page finish loading

Đi đến 'Giao diện của tôi'
    go to   ${url_giao_dien_cua_toi}
    wait until page finish loading
*** Variables ***
${url_thiet_lap_giao_dien_website}          https://newadmin.kiotvietweb.vn/retail/admin-merchant/theme/store
${url_giao_dien_cua_toi}                    https://newadmin.kiotvietweb.vn/retail/admin-merchant/theme/my-theme
${menu_giao_dien_cua_toi}                   //div[text()="Giao diện của tôi"]
${menu_cho_giao_dien}                       //div[text()="Chợ giao diện"]
${button_kham_pha_them}                     //button[text()="Khám phá thêm"]



