*** Settings ***
Resource    ../../../Common/Lib/import.robot
Resource    ../../../Api/Fnb/api_access_fnb.robot
Resource    ../../../Api/Fnb/api_thong_tin_cua_hang_fnb.robot

*** Variables ***
${button_dong_bo_lai}                           //button[text()='Đồng bộ lại']
${button_them_nhom_hang}                        //button[text()='Thêm nhóm hàng']
${icon_loading_dong_bo_lai}                     //span[contains(@class,'MuiButton-startIcon')]
${tab_ban_tai_cua_hang}                         //button[text()='Bán tại cửa hàng']
${tab_ban_truc_tuyen}                           //button[text()='Bán hàng trực tuyến']
${xpath_con_nhom_hang_chua_dong_bo}             //*[text()[contains(.,'chưa đồng bộ')]]
${checkbox_all_nhom_hang_dong_bo}               (//p[text()='Nhóm hàng đồng bộ'])[last()]/parent::*/preceding-sibling::*//input
${checkbox_all_nhom_hang_dong_bo_checked}       (//p[text()='Nhóm hàng đồng bộ'])[last()]/parent::*/preceding-sibling::*//input[@checked]
${button_them_nhom_hang_trong_popup}            (//button[text()='Thêm nhóm hàng'])[last()]
*** Keywords ***
Kiểm tra button đồng bộ lại
    Click button đồng bộ lại
    page should not contain    ${icon_loading_dong_bo_lai}

Click button đồng bộ lại
    wait element and click      ${button_dong_bo_lai}

Click tab Bán tại cửa hàng
    wait element and click      ${tab_ban_tai_cua_hang}

Click tab Bán trực tuyến
    wait element and click      ${tab_ban_truc_tuyen}

Kiểm tra có thông báo còn nhóm hàng chưa đồng bộ
    page should contain element    ${xpath_con_nhom_hang_chua_dong_bo}

Đồng bộ thêm tất cả nhóm hàng
    wait element and click    ${button_them_nhom_hang}
    wait until page contains element    ${checkbox_all_nhom_hang_dong_bo}
    click element    ${checkbox_all_nhom_hang_dong_bo}
    wait until page contains element    ${checkbox_all_nhom_hang_dong_bo_checked}
    click element    ${button_them_nhom_hang_trong_popup}
