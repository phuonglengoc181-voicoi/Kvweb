*** Settings ***
Resource    ../../../Common/Lib/import.robot
Resource    .././../Api/import_api.robot
Resource    ../../../Api/Fnb/api_thong_tin_cua_hang_fnb.robot
*** Variables ***
${textbox_tim_kiem}                         (//input[@placeholder="Bạn đang cần tìm kiếm gì?"])[last()]
${text_khong_co_ket_qua_phu_hop}            //*[text()='Không có kết quả phù hợp']
*** Keywords ***
Tìm kiếm sản phẩm trên weborder
    [Arguments]    ${ten_sp}
    wait element and click    ${textbox_tim_kiem}
    wait element and input text    ${textbox_tim_kiem}     ${ten_sp}
    press key       ${textbox_tim_kiem}    ENTER

Tìm kiếm sản phẩm không tồn tại và kiểm tra hiển thị đúng UI
    Tìm kiếm sản phẩm trên weborder    23525323525
    page should contain element    ${text_khong_co_ket_qua_phu_hop}



