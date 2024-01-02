*** Settings ***
Resource    ../../../Common/Lib/import.robot
Resource    ../../../Api/Fnb/api_thong_tin_cua_hang_fnb.robot
*** Variables ***
${textbox_tim_kiem}                         (//input[@placeholder="Bạn đang cần tìm kiếm gì?"])[last()]
${button_don_hang}                          (//*[text()='Đơn hàng'])[last()]
${button_thuc_don}                          //*[text()='Thực đơn']
*** Keywords ***
Kiểm tra màn home hiển thị đúng UI
    page should contain element    ${textbox_tim_kiem}
    page should contain element    ${button_don_hang}
    page should contain element    ${button_thuc_don}
