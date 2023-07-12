*** Settings ***
Resource    ../../Common/Lib/import.robot
Resource    ../../Api/import_api.robot
Resource    ../../Web/Retail/theme.robot
#Suite Setup        Get BearerToken as suite variable    admin
*** Variables ***
${ma_hh_kv}         SP000010
${ten_hh_kv}        Coca chai 390ml
*** Test Cases ***
Check màn home hiển thị đúng UI
    [Tags]    theme     Theme_01    retail    dev    staging    live
    Mở website      ${website}    ${browser}
    Kiểm tra giao diện hiển thị đúng UI
    [Teardown]    close all browsers

Check luồng tìm kiếm - nhập tìm kiếm hàng hóa - Check tìm kiếm gần đây
    [Tags]    theme     Theme_02    Theme_04    retail    dev    staging    live
#    [Setup]    run keywords      Get BearerToken as suite variable    admin
#    ...        AND    Kiểm tra hàng hóa KV đã được tạo     ${ma_hh_kv}     ${ten_hh_kv}
    Mở website      ${website}    ${browser}
    Nhập tìm kiếm hàng hóa và kiểm tra hiển thị đúng kết quả             ${ten_hh_kv}
    Tìm kiếm gần đây và kiểm tra hiển thị đúng kết quả                   ${ten_hh_kv}
    [Teardown]    close all browsers

Check luồng tìm kiếm - CLick Tìm kiếm phổ biến
    [Tags]    theme     Theme_03    retail    dev    staging    live
    Mở website      ${website}    ${browser}
    CLick Tìm kiếm phổ biến và kiểm tra hiển thị danh sách hàng hóa thuộc danh mục đã chọn
    [Teardown]    close all browsers

Check mua hàng từ luồng tìm kiếm > Click btn chọn mua hàng hóa đơn
    [Tags]    theme     Theme_05    retail    dev    staging    live
    Mở website      ${website}    ${browser}
    Chọn mua sản phẩm tìm kiếm và kiểm tra sản phẩm đã được thêm vào giỏ hàng             ${ten_hh_kv}

Hiển thị màn detail của sản phẩm tìm kiếm
    [Tags]    theme     Theme_07    retail    dev    staging    live
    Mở website      ${website}    ${browser}
    Nhập tìm kiếm hàng hóa và kiểm tra hiển thị đúng kết quả                ${ten_hh_kv}
    Click sản phẩm tìm kiếm và kiểm tra hiển thị màn detail của sản phẩm    ${ten_hh_kv}

Check hiển thị thông tin gian hàng
    [Tags]    theme     Theme_08    retail    dev    staging    live
    [Setup]    Get BearerToken as suite variable    admin
    Lấy thông tin địa chỉ và sdt của gian hàng
    Mở website      ${website}    ${browser}


Check list danh mục - CLick tên danh mục
    [Tags]    theme     Theme_09    retail    dev    staging    live
    Mở website      ${website}    ${browser}
    Click xem tất cả trong danh mục sản phẩm "nước ngọt"

Check sản phẩm ở màn home - check hiển thị hàng hóa còn hàng
#    [Tags]    theme     Theme_13    retail    dev    staging    live
    [Setup]    Get BearerToken as suite variable    admin
    Lấy thông tin cấu hình thiết lập quản lý giao dịch
    Tùy chọn cho phép đặt hàng khi hết tồn kho
    Mở website      ${website}    ${browser}

test
    [Tags]    1
    ${phone}    set variable    0923013710
    ${pre}	${post} =	Split String	${phone}	::	1

*** Keywords ***
Lấy thông tin địa chỉ và sdt của gian hàng
    ${response}    Get thông tin cửa hàng
    ${address}    get value from json    ${response.json()}     $..address
    ${phone}    get value from json    ${response.json()}     $..phone
    set test variable   ${address}    ${address}[0]
    set test variable    ${phone}       ${phone}[0]

