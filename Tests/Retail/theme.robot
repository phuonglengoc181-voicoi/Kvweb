*** Settings ***
Resource    ../../Common/Lib/import.robot
Resource    ../../Api/import_api.robot
Resource    ../../Web/Retail/theme.robot
#Suite Setup        Get BearerToken as suite variable    admin
*** Variables ***
${ma_hh_kv}         SP000010
${ten_hh_kv}        Coca chai 390ml
${ten_danh_muc}     Nước ngọt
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
    [Teardown]    close all browsers

Hiển thị màn detail của sản phẩm tìm kiếm
    [Tags]    theme     Theme_07    retail    dev    staging    live
    Mở website      ${website}    ${browser}
    Nhập tìm kiếm hàng hóa và kiểm tra hiển thị đúng kết quả                ${ten_hh_kv}
    Click sản phẩm tìm kiếm và kiểm tra hiển thị màn detail của sản phẩm    ${ten_hh_kv}
    [Teardown]    close all browsers

Check hiển thị thông tin gian hàng
    [Tags]    theme     Theme_08    retail    dev    staging    live
    [Setup]    Get BearerToken as suite variable    admin
    Lấy thông tin địa chỉ và sdt của gian hàng
    Mở website      ${website}    ${browser}
    Kiểm tra hiển thị đúng thông tin gian hàng được đồng bộ qua giống với thông tin ở admin merchant
    [Teardown]    close all browsers

Check list danh mục - CLick tên danh mục
    [Tags]    theme     Theme_09    retail    dev    staging    live
    Mở website      ${website}    ${browser}
    Click xem tất cả trong danh mục sản phẩm "nước ngọt"
    [Teardown]    close all browsers

Check sản phẩm ở màn home - hàng hóa còn hàng
    [Tags]    theme     Theme_13    Theme_14    Theme_15        retail    dev    staging    live
    [Setup]    Get BearerToken as suite variable    admin
    Mở website      ${website}    ${browser}
    Kiểm tra hiển thị đúng UI hàng hóa còn hàng trên màn home      ${ten_hh_kv}
    Kiểm tra đúng luồng chọn mua khi click chọn mua hàng hóa còn hàng ở màn home    ${ten_hh_kv}
    Kiểm tra hiển thị màn detail khi click card sản phẩm còn hàng ở màn home        ${ten_hh_kv}
    [Teardown]    close all browsers

Check sản phẩm ở màn home - hàng hóa hết hàng
#    [Tags]    theme     Theme_09    retail    dev    staging    live
    [Setup]    Get BearerToken as suite variable    admin
    Lấy thông tin cấu hình thiết lập quản lý giao dịch
    Tùy chọn cho phép đặt hàng khi hết tồn kho
    [Teardown]    close all browsers

Hiển thị màn giỏ hàng đúng số lượng, thông tin sản phẩm đã được thêm vào
    [Tags]    theme     Theme_18    retail    dev    staging    live
    [Setup]    Get BearerToken as suite variable    admin
    Mở website      ${website}    ${browser}
    Kiểm tra hiển thị màn giỏ hàng đúng số lượng, thông tin sản phẩm đã được thêm vào    ${ten_hh_kv}
    [Teardown]    close all browsers

Màn category detail - check hiển thị đúng UI
    [Tags]    theme     Theme_20    retail    dev    staging    live
    Mở website      ${website}    ${browser}
    Đi đến màn category theo tên danh mục       ${ten_danh_muc}
    Check hiển thị đúng UI trong màn category detail        ${ten_hh_kv}
    [Teardown]    close all browsers

Màn category detail - Check hiển thị hàng hóa thuộc danh mục cấp 1
#    [Tags]    theme     Theme_21    retail    dev    staging    live
    Mở website      ${website}    ${browser}

Màn category detail - Check đúng luồng chọn mua sản phẩm
    [Tags]    theme     Theme_24    retail    dev    staging    live
    Mở website      ${website}    ${browser}
    Đi đến màn category theo tên danh mục       ${ten_danh_muc}
    Check đúng luồng chọn mua sản phẩm          ${ten_hh_kv}
    [Teardown]    close all browsers

Màn category detail - Hiển thị màn detail sản phẩm được chọn
    [Tags]    theme     Theme_25    retail    dev    staging    live
    Mở website      ${website}    ${browser}
    Đi đến màn category theo tên danh mục       ${ten_danh_muc}
    Click sản phẩm theo tên sản phẩm            ${ten_hh_kv}
    Check hiển thị màn detail sản phẩm được chọn        ${ten_hh_kv}
    [Teardown]    close all browsers

Màn detail sản phẩm - Check hiển thị đúng UI và thông tin sản phẩm
    [Tags]    theme     Theme_26    Theme_27    Theme_28   retail    dev    staging    live
    Mở website      ${website}    ${browser}
    Click sản phẩm theo tên sản phẩm            ${ten_hh_kv}
    Check hiển thị màn detail sản phẩm được chọn        ${ten_hh_kv}
    Kiểm tra tăng giảm hoặc nhập số lượng sản phẩm trong màn detail
    [Teardown]    close all browsers


*** Keywords ***
Lấy thông tin địa chỉ và sdt của gian hàng
    ${response}    Get thông tin cửa hàng
    ${address}    get value from json    ${response.json()}     $..address
    ${phone}    get value from json    ${response.json()}     $..phone
    set test variable   ${address}    ${address}[0]
    set test variable    ${phone}       ${phone}[0]

