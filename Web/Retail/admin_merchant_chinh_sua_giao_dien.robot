*** Settings ***
Resource    ../../Common/Lib/import.robot
Resource    ../../Api/import_api.robot
*** Keywords ***
Click button chỉnh sửa giao diện
    wait element and click          ${button_chinh_sua_giao_dien}

*** Variables ***
${button_chinh_sua_giao_dien}               //button[text()='Chỉnh sửa giao diện']
