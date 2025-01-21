*** Settings ***
Resource    ../../../Common/Lib/import.robot
Resource    ../../../Api/Fnb/api_danh_sach_nhom_hang_fnb.robot

*** Variables ***
${icon_thuc_don}                //p[text()='Thực đơn']
${button_thuc_don}              //a[text()='Thực đơn']
${textbox_tim_kiem}             //*[@placeholder="Bạn đang cần tìm kiếm gì?"]
${popup_danh_muc_san_pham}      //*[text()='Danh mục sản phẩm']
*** Keywords ***
Tìm kiếm sản phẩm trên Weborder V2
    [Arguments]    ${ten_sp}
    ${check}    run keyword and return status    page should contain element    ${icon_thuc_don}
    run keyword if    '${check}'=='False'    wait element and click    ${button_thuc_don}
    run keyword if    '${check}'=='False'    wait until page contains element    ${icon_thuc_don}
    scroll down on page
    wait until page contains element        ${textbox_tim_kiem}
    click element    ${textbox_tim_kiem}
    scroll up on page
    wait element and input text    ${ten_sp}
    wait until page contains element    (//p[text()='${ten_sp}'])[1]

Click icon thực đơn và kiểm tra hiển thị popup danh mục sản phẩm + đủ số danh mục
    wait element and click    ${icon_thuc_don}
    page should contain element    ${popup_danh_muc_san_pham}
    ${resp}    API get thông tin danh sách nhóm hàng
    ${list_category}    get value from json     ${resp.json()}    $..categories..name
    ${length}    get length    ${list_category}
    FOR    ${i}    IN RANGE    ${length}
        page should contain element    //p[text()='Danh mục sản phẩm']//ancestor::h2/following-sibling::*//p[text()='${list_category}[${i}]']
    END