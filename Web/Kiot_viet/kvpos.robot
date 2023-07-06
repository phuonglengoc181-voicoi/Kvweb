*** Settings ***
Resource    ../../Common/Lib/import.robot
*** Keywords ***
Đi đến 'Thiết lập cửa hàng'
    go to   ${url_thiet_lap_cua_hang}
    wait until page finish loading

Đi đến 'Thiết lập cửa hàng'
    go to   ${url_thiet_lap_website}
    wait until page finish loading

*** Variables ***
${button_web_ban_hang}          //button[@class="mk-create-btn"]
${button_xem_website}           //button[text()="Xem website"]
${button_thiet_lap_website}     //button[text()="Thiết lập website"]
${button_dung_thu_ngay}         //button[text()="Dùng thử ngay"]
${url_thiet_lap_cua_hang}       ${web_url}/PosParameter#tab-product
${url_thiet_lap_website}        ${web_url}/PosParameter#tab-mykiot
