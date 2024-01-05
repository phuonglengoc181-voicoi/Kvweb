*** Settings ***
Resource    ../../../Common/Lib/import.robot
Resource    ../../../Api/Fnb/api_thong_tin_cua_hang_fnb.robot
Resource    ../../../Api/Fnb/api_hang_hoa_fnb.robot
*** Variables ***
${textbox_tim_kiem}                         (//input[@placeholder="Bạn đang cần tìm kiếm gì?"])[last()]
${button_don_hang}                          (//*[text()='Đơn hàng'])[last()]
${button_thuc_don}                          //*[text()='Thực đơn']
*** Keywords ***
Kiểm tra màn home hiển thị đúng UI
    page should contain element    ${textbox_tim_kiem}
    page should contain element    ${button_don_hang}
    page should contain element    ${button_thuc_don}

Kiểm tra hiển thị đúng ui hàng hóa còn hàng
    [Arguments]    ${ten_hang_hoa}
    scroll element into view    //*[text()='${ten_hang_hoa}']
    Kiểm tra hiển thị ảnh của sản phẩm trên màn home        ${ten_hang_hoa}
    Kiểm tra hiển thị button 'add to cart' của sản phẩm trên màn home   ${ten_hang_hoa}
    ${gia_sp}    Get giá sản phẩm trên giao diện website    ${ten_hang_hoa}
    ${gia_hang_hoa}    Lấy giá hàng hóa theo tên hàng hóa    ${ten_hang_hoa}
    ${gia_hang_hoa}    remove string    ${gia_hang_hoa}    .0
    should be equal    ${gia_hang_hoa}    ${gia_sp}

Kiểm tra hiển thị ảnh của sản phẩm trên màn home
    [Arguments]    ${ten_hang_hoa}
    page should contain element    //*[@alt='${ten_hang_hoa}']

Kiểm tra hiển thị button 'add to cart' của sản phẩm trên màn home
    [Arguments]    ${ten_hang_hoa}
    page should contain element    (//*[text()='${ten_hang_hoa}']/ancestor::div)[last()]/following-sibling::div//button

Get giá sản phẩm trên giao diện website
    [Arguments]    ${ten_hang_hoa}
    scroll element into view        //*[text()='${ten_hang_hoa}']
    ${gia_sp}    get text    (//*[text()='${ten_hang_hoa}']/ancestor::div)[last()]/following-sibling::div//p/span
    ${gia_sp}    remove string    ${gia_sp}    .    đ
    [Return]    ${gia_sp}

Lấy giá hàng hóa theo tên hàng hóa
    [Arguments]    ${ten_hang_hoa}
    ${resp}    API get thông tin hàng hóa theo tên hàng hóa     ${ten_hang_hoa}
    ${gia_hang_hoa}    get value from json      ${resp.json()}    $..CompareBasePrice
    ${gia_hang_hoa}    set variable            ${gia_hang_hoa}[0]
    ${gia_hang_hoa}    convert to string    ${gia_hang_hoa}
    [Return]    ${gia_hang_hoa}