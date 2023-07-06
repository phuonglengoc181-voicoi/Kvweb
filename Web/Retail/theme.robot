*** Settings ***
Resource    ../../Common/Lib/import.robot
*** Keywords ***
Mở website
    go to    ${website}
    wait until page finish loading
*** Variables ***
${textbox_tim_kiem_san_pham}        //input[@placeholder="Tìm kiếm sản phẩm"]
${button_danh_muc_san_pham}         //button[text()="Danh mục sản phẩm"]
