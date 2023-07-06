*** Settings ***
Resource    ../../Common/Lib/import.robot
*** Keywords ***
Đi đến 'Thiết lập website'
    go to   ${url_thiet_lap_website}
    wait until page finish loading

*** Variables ***
${button_dung_thu_ngay}         //button[text()="Dùng thử ngay"]
${url_thiet_lap_website}        ${web_url}/PosParameter#tab-mykiot
${button_ket_noi_ten_mien}      //p[text()="Kết nối tên miền"]
${button_chinh_sua_thong_tin}   //button[text()="Chỉnh sửa thông tin"]
${button_xem_website}           //a/button[text()="Xem website"]
${button_chia_se_website}       //button[text()="Chia sẻ website"]
${button_dong_bo}               //button[text()="Đồng bộ"]
${button_thiet_lap_mo_rong}     //button[text()="Thiết lập mở rộng"]





