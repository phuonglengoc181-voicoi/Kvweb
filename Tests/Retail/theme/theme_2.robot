*** Settings ***
Resource    ../../../Common/Lib/import.robot
Resource    ../../../Api/import_api.robot
Resource    ../../../Web/Retail/theme.robot
Resource    ../../../Web/Retail/gio_hang.robot
Resource    ../../../Web/Retail/xac_nhan_don_hang.robot
Resource    ../../../Web/Kiot_viet/dang_nhap.robot
Resource    ../../../Web/Retail/admin.robot
Suite Setup        run keywords    Get BearerToken as suite variable    admin
...                AND    Áp dụng giao diện Tạp hóa MINIMARK
...                AND    Kiểm tra hàng hóa KV đã được tạo     ${ma_hh_kv}     ${ten_hh_kv}     Nước ngọt    7000    6500
...                AND    Kiểm tra hàng hóa KV đã được tạo     ${ma_hh_het_hang}     ${ten_hh_het_hang}     Nước ngọt    7000    1000    0
*** Variables ***
${ma_hh_kv}             coca390
${ten_hh_kv}            Coca chai 390ml
${handler_id_coca390}   64b65326a19cb5a7860eacf7
${ten_danh_muc}         Nước ngọt
${ma_hh_het_hang}       pepsi390
${ten_hh_het_hang}      Pepsi chai 390ml
${ten_hh_km_web}        Chai nước km web
${ma_hh_km_web}         chaikmweb
*** Test Cases ***
Check sản phẩm ở màn home - hàng hóa còn hàng
    [Tags]    theme     Theme_13    Theme_14    Theme_15        retail    dev    staging    live
    Điều chỉnh thứ tự cho bảng giá Nước ngọt lên đầu trang
    Mở website      ${website}    ${browser}
    Kiểm tra hiển thị đúng UI hàng hóa còn hàng trên màn home                       ${ten_hh_kv}
    Kiểm tra đúng luồng chọn mua khi click chọn mua hàng hóa còn hàng ở màn home    ${ten_hh_kv}
    Kiểm tra hiển thị màn detail khi click card sản phẩm còn hàng ở màn home        ${ten_hh_kv}
    [Teardown]    close all browsers

Check sản phẩm ở màn home - hàng hóa hết hàng
#    [Tags]    theme     Theme_16    retail    dev    staging    live
    Lấy thông tin cấu hình thiết lập quản lý giao dịch
    Tùy chọn cho phép đặt hàng khi hết tồn kho
    [Teardown]    close all browsers

Hiển thị màn giỏ hàng đúng số lượng, thông tin sản phẩm đã được thêm vào
    [Tags]    theme     Theme_18    retail    dev    staging    live
    Điều chỉnh thứ tự cho bảng giá Nước ngọt lên đầu trang
    Mở website      ${website}    ${browser}
    Kiểm tra hiển thị màn giỏ hàng đúng số lượng, thông tin sản phẩm đã được thêm vào    ${ten_hh_kv}   2
    [Teardown]    close all browsers

Màn category detail - check hiển thị đúng UI
    [Tags]    theme     Theme_20    retail    dev    staging    live
    Mở website      ${website}    ${browser}
    Đi đến màn category theo tên danh mục                   ${ten_danh_muc}
    Check hiển thị đúng UI trong màn category detail        ${ten_danh_muc}
    [Teardown]    close all browsers

#Màn category detail - Check hiển thị hàng hóa thuộc danh mục cấp 1
#    [Tags]    theme     Theme_21    retail    dev    staging    live
#    Mở website      ${website}    ${browser}

Màn category detail - Check đúng luồng chọn mua sản phẩm
    [Tags]    theme     Theme_24    retail    dev    staging    live
    Mở website      ${website}    ${browser}
    Đi đến màn category theo tên danh mục       ${ten_danh_muc}
    Check đúng luồng chọn mua sản phẩm
    [Teardown]    close all browsers

Màn category detail - Hiển thị màn detail sản phẩm được chọn
    [Tags]    theme     Theme_25    retail    dev    staging    live
    Mở website      ${website}    ${browser}
    Đi đến màn category theo tên danh mục               ${ten_danh_muc}
    Click sản phẩm theo tên sản phẩm                    ${ten_hh_kv}
    Check hiển thị màn detail sản phẩm được chọn        ${ten_hh_kv}
    [Teardown]    close all browsers

Màn detail sản phẩm - Check hiển thị đúng UI và thông tin sản phẩm
    [Tags]    theme     Theme_26    Theme_27    Theme_28    Theme_29    Theme_30    retail    dev    staging    live
    Điều chỉnh thứ tự cho bảng giá Nước ngọt lên đầu trang
    Mở website      ${website}    ${browser}
    Click sản phẩm theo tên sản phẩm                    ${ten_hh_kv}
    Check hiển thị màn detail sản phẩm được chọn        ${ten_hh_kv}
    Kiểm tra tăng giảm hoặc nhập số lượng sản phẩm trong màn detail
    Nhập số lượng mua và thêm vào giỏ hàng trong màn detail sản phẩm        1
    Click "Mua ngay" trong màn detail và kiểm tra hiển thị màn xác nhận đơn hàng
    [Teardown]    close all browsers

Màn tìm kiếm sản phẩm - Check hiển thị khi không có kết quả phù hợp
    [Tags]    theme     Theme_35    retail    dev    staging    live
    Mở website      ${website}    ${browser}
    Tìm kiếm sản phẩm theo tên sản phẩm     fgsdagag
    Kiểm tra màn hình tìm kiếm đúng UI khi không có kết quả tìm kiếm phù hợp
    [Teardown]    close all browsers

Màn tìm kiếm sản phẩm - Check hiển thị khi không có kết quả phù hợp
    [Tags]    theme     Theme_36    Theme_37    Theme_38    retail    dev    staging    live
    Mở website      ${website}    ${browser}
    Tìm kiếm sản phẩm theo tên sản phẩm                                             ${ten_hh_kv}
    Click sản phẩm tìm kiếm và kiểm tra hiển thị màn detail của sản phẩm            ${ten_hh_kv}
    go back
    Kiểm tra hiển thị đúng luồng chọn mua khi click chọn mua ở màn hình tìm kiếm    ${ten_hh_kv}
    [Teardown]    close all browsers

*** Keywords ***
Lấy thông tin địa chỉ và sdt của gian hàng
    ${response}    Get thông tin cửa hàng
    ${address}    get value from json    ${response.json()}     $.branch.address
    ${phone}    get value from json    ${response.json()}     $.branch.phone
    set test variable   ${address}    ${address}[0]
    set test variable    ${phone}       ${phone}[0]

Thay đổi giá sản phẩm KV
    [Arguments]     ${ma_sp_kv}     ${gia_ban}=random
    ${price}                  generate random string      2    12345
    ${gia_ban}    set variable if     '${gia_ban}'!='random'     ${gia_ban}    ${price}
    set test variable           ${gia_ban}     ${gia_ban}000
    Update product thr API      none  ${ma_sp_kv}  none  ${gia_ban}   none

Sửa trạng thái hàng hóa
    [Documentation]    ${status}=false : không tích chọn bán trực tiếp
    [Arguments]    ${ma_sp_kv}    ${status}
    Update product thr API      none  ${ma_sp_kv}  none  none   none      ban_truc_tiep=${status}