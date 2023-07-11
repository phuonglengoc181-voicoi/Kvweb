*** Settings ***
Resource    ../../Common/Lib/import.robot
Resource    ../../Api/import_api.robot
Resource    ../../Web/Retail/theme.robot
#Suite Setup        Get BearerToken as suite variable    admin
*** Variables ***
${ma_hh_kv}         SP000025
${ten_hh_kv}        Coca chai 390ml
*** Test Cases ***
Check màn home hiển thị đúng UI
    [Tags]    theme     Theme_01    retail    dev    staging    live
    Mở website      ${website}    ${browser}
    Kiểm tra giao diện hiển thị đúng UI
    [Teardown]    close all browsers

Check luồng tìm kiếm - nhập tìm kiếm hàng hóa
    [Tags]    theme     Theme_02    retail    dev    staging    live
#    [Setup]    run keywords      Get BearerToken as suite variable    admin
#    ...        AND    Kiểm tra hàng hóa KV đã được tạo     ${ma_hh_kv}     ${ten_hh_kv}
    Mở website      ${website}    ${browser}
    Nhập tìm kiếm hàng hóa và kiểm tra hiển thị đúng kết quả             ${ten_hh_kv}
    [Teardown]    close all browsers
    
Check luồng tìm kiếm - CLick Tìm kiếm phổ biến
    [Tags]    theme     Theme_03    retail    dev    staging    live
    Mở website      ${website}    ${browser}
    CLick Tìm kiếm phổ biến và kiểm tra hiển thị danh sách hàng hóa thuộc danh mục đã chọn
    [Teardown]    close all browsers

Check hiển thị thông tin gian hàng
    [Tags]    theme     Theme_08    retail    dev    staging    live
    [Setup]    Get BearerToken as suite variable    admin
    Get thông tin cửa hàng

Check list danh mục - CLick tên danh mục
    [Tags]    theme     Theme_09    retail    dev    staging    live
    Mở website      ${website}    ${browser}
    Click xem tất cả trong danh mục sản phẩm "nước ngọt"
