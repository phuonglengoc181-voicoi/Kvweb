*** Settings ***
Resource    ../../../Common/Lib/import.robot
Resource    ../../../Api/import_api.robot
Resource    ../../../Api/Fnb/api_access_fnb.robot
Resource    ../../../Web/Fnb/Admin_merchant/admin_merchant_fnb.robot
Resource    ../../../Web/Fnb/Admin_merchant/fnb_thiet_lap_dong_bo.robot
Resource    ../../../Api/Fnb/api_hang_hoa_fnb.robot
Suite Setup        run keyword    Get accessToken login by FnB as suite variable    admin

*** Variables ***

*** Test Cases ***
Kiểm tra button đồng bộ lại
    [Tags]    admin_fnb     AD_FNB_41    FnB    dev    staging    live
    Đi đến màn hình admin merchant FnB
    Click menu thiết lập đồng bộ
    Kiểm tra button đồng bộ lại

Bán tại cửa hàng - Check trạng thái đồng bộ - Giao diện
    [Tags]    admin_fnb     AD_FNB_41.1    FnB    dev    staging    live
    API Tạo nhóm hàng FnB
    Đi đến màn hình admin merchant FnB
    Click menu thiết lập đồng bộ
    Click tab Bán tại cửa hàng
    Kiểm tra có thông báo còn nhóm hàng chưa đồng bộ
    Đồng bộ thêm tất cả nhóm hàng
    Kiểm tra đã đồng bộ nhóm hàng mới sang phần thiết lập đồng bộ FnB    ${ten_nhom_hang}
    [Teardown]    run keywords    Kiểm tra nhóm hàng FnB đã được xóa    ${ten_nhom_hang}
    ...    AND    close all browsers

Bán trực tuyến - Check trạng thái đồng bộ - Giao diện
    [Tags]    admin_fnb     AD_FNB_41.2    FnB    dev    staging    live
    API Tạo nhóm hàng FnB
    Đi đến màn hình admin merchant FnB
    Click menu thiết lập đồng bộ
    Click tab Bán trực tuyến
    Kiểm tra có thông báo còn nhóm hàng chưa đồng bộ
    Đồng bộ thêm tất cả nhóm hàng
    Kiểm tra đã đồng bộ nhóm hàng mới sang phần thiết lập đồng bộ FnB    ${ten_nhom_hang}
    [Teardown]    run keywords    Kiểm tra nhóm hàng FnB đã được xóa    ${ten_nhom_hang}
    ...    AND    close all browsers

*** Keywords ***
Kiểm tra đã đồng bộ nhóm hàng mới sang phần thiết lập đồng bộ FnB
    [Arguments]    ${ten_nhom_hang}
    FOR    ${i}    IN RANGE    ${retry}
        ${check}    run keyword and return status    wait until page contains element    //p[text()='${ten_nhom_hang}']
        exit for loop if    ${check}
        run keyword if     '${i}'=='4'    fail
    END



