*** Settings ***
Resource    ../../../Common/Lib/import.robot
Resource    ../../../Api/Fnb/api_access_fnb.robot
Resource    ../../../Api/Fnb/api_thong_tin_cua_hang_fnb.robot

*** Variables ***
${button_xem_ma_QR_dau_tien}                    (//*[text()='Xem mã'])[1]
${button_tai_xuong_ma_QR_dau_tien}              (//*[text()='Tải xuống'])[1]
${toast_tai_xuong_ma_QR_thanh_cong}             //*[text()='Tải mã QR thành công']
${ma_QR_goi_mon}                                //*[contains(@alt,'cdn-prod.mykiot.vn')]
${button_close_ma_QR}                           //*[contains(@alt,'cdn-prod.mykiot.vn')]/parent::div/parent::div/preceding-sibling::div/button
${button_tai_tat_ca_ma_QR}                      //*[text()='Tải tất cả mã QR']
*** Keywords ***
Click button xem mã đầu tiên trong danh sách mã QR
    wait element and click      ${button_xem_ma_QR_dau_tien}

Click button tải xuống mã đầu tiên trong danh sách mã QR và kiểm tra tải xuống thành công
    wait element and click      ${button_tai_xuong_ma_QR_dau_tien}
    page should contain element    ${toast_tai_xuong_ma_QR_thanh_cong}

Kiểm tra hiển thị ra mã QR
    wait until page contains element    ${ma_QR_goi_mon}

Click button close mã QR
    wait element and click      ${button_close_ma_QR}

Click button tải tất cả mã QR và kiếm tra tải xuống thành công
    wait until page does not contain element    ${toast_tai_xuong_ma_QR_thanh_cong}     10s
    wait element and click      ${button_tai_tat_ca_ma_QR}
    wait until page contains element    ${toast_tai_xuong_ma_QR_thanh_cong}



