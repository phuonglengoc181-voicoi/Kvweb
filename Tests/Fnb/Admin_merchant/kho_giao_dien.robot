*** Settings ***
Resource    ../../../Common/Lib/import.robot
Resource    ../../../Api/import_api.robot
Resource    ../../../Api/Fnb/api_access_fnb.robot
Resource    ../../../Web/Fnb/Admin_merchant/admin_merchant_fnb.robot
Resource    ../../../Web/Fnb/Admin_merchant/fnb_mau_hien_thi_giao_dien.robot
Resource    ../../../Api/Fnb/api_mau_hien_thi_giao_dien.robot
Suite Setup        run keyword    Get accessToken login by FnB as suite variable    admin

*** Variables ***

*** Test Cases ***
Mẫu hiển thị giao diện - Kho giao diện - Check hiển thị
    [Tags]    admin_fnb     AD_FNB_07    FnB    dev    staging    live
    Đi đến màn hình admin merchant FnB
    Click menu kho giao diện FnB
    Check hiển thị theme đã áp dụng thì button 'Đang áp dụng' bị disable
    [Teardown]    close all browsers

Mẫu hiển thị giao diện - Kho giao diện - theme đã áp dụng - Check popup xem thử
#    [Tags]    admin_fnb     AD_FNB_08   AD_FNB_09   AD_FNB_10    FnB    dev    staging    live
    API áp dụng theme Thực Đơn Cơ Bản KV
    Đi đến màn hình admin merchant FnB
    Click menu kho giao diện FnB
    Click xem theme đang áp dụng
    Kiểm tra hiển thị button Tùy chỉnh giao diện và button Đang áp dụng bị disable
    Click button tùy chỉnh giao diện và kiểm tra hiển thị trang xem thử với btn 'Áp dụng' bị disable
    Chọn màu sắc chủ đề khác với màu sắc chủ đề hiện tại
    Kiểm tra button 'Áp dụng' enable và click áp dụng thành công
    [Teardown]    close all browsers

Mẫu hiển thị giao diện - Kho giao diện - theme chưa áp dụng - Check popup xem thử
#    [Tags]    admin_fnb     AD_FNB_11   AD_FNB_12   AD_FNB_13    FnB    dev    staging    live
    [Documentation]    đang lỗi production bug, khi nào fix xong sẽ mở lại case auto này (M2-15600)
    API áp dụng theme Thực Đơn Cơ Bản KV
    Đi đến màn hình admin merchant FnB
    Click menu kho giao diện FnB
    Click button xem thử theme Thực Đơn Cà Phê KV
    Kiểm tra hiển thị màu sắc mặc định của theme Thực Đơn Cà Phê KV
    Chọn màu sắc chủ đề là màu xanh blue và kiểm tra theme hiển thị màu như đã chọn
    Click button áp dụng theme mới màu blue và kiểm tra giao diện theme thay đổi theo giao diện vừa áp dụng
    [Teardown]    close all browsers
