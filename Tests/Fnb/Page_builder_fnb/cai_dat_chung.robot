*** Settings ***
Resource           ../../../Web/Fnb/Admin_merchant/admin_merchant_fnb.robot
Suite Setup        run keyword    Get accessToken login by FnB as suite variable    admin
*** Variables ***
${title_chinh_sua_giao_dien}        //p[text()='Chỉnh sửa giao diện']
${button_xem_truoc}                 //button[text()='Xem trước']
${button_ap_dung}                   //button[text()='Áp dụng']
*** Test Cases ***
Check truy cập vào Page Builder FnB
    [Tags]    page_builder      cai_dat_chung     page_builder_00    fnb    dev    staging    live       smoke
    Đi đến màn hình admin merchant FnB
    Click menu chỉnh sửa giao diện
    Click button chỉnh sửa giao diện
    @{windows}          get window handles
    switch window       ${windows}[1]
    wait until page finish loading
    Kiểm tra đang ở giao diện Page Builder
    [Teardown]    close all browsers

*** Keywords ***
Kiểm tra đang ở giao diện Page Builder
    wait until page contains element    ${title_chinh_sua_giao_dien}     30s
    wait until page contains element    ${button_xem_truoc}              30s
    wait until page contains element    ${button_ap_dung}                30s
