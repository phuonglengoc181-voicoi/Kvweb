*** Settings ***
Resource    ../../../Web/Retail/kvpos.robot
Resource    ../../../Web/Retail/theme.robot
Resource    ../../../Web/Retail/admin_merchant_chinh_sua_giao_dien.robot
Suite Setup        run keyword    Get BearerToken as suite variable    admin
*** Variables ***
${title_chon_mau_sac_chu_de_pb}             //p[text()='Chọn màu sắc chủ đề:']
*** Test Cases ***
Check màn Chỉnh sửa giao diện - Check ấn btn chỉnh sửa giao diện
    [Tags]    kvpos     Pos_03    retail    dev    staging    live    system
    Đi đến màn hình admin merchant
    Click menu chỉnh sửa giao diện
    Click button chỉnh sửa giao diện
    Kiểm tra vào page builder thành công
    [Teardown]    close all browsers
*** Keywords ***
Kiểm tra vào page builder thành công
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    wait until page contains element    ${title_chon_mau_sac_chu_de_pb}
