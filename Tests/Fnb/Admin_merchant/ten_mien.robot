*** Settings ***
Resource    ../../../Common/Lib/import.robot
Resource    ../../../Api/import_api.robot
Resource    ../../../Api/Fnb/api_access_fnb.robot
Resource    ../../../Web/Fnb/Admin_merchant/admin_merchant_fnb.robot
Resource    ../../../Web/Fnb/Admin_merchant/fnb_thiet_lap_ten_mien.robot
Suite Setup        run keyword    Get accessToken login by FnB as suite variable    admin

*** Variables ***

*** Test Cases ***
Bán trực tuyến - Thiết lập tên miền - Check đường dẫn mặc định
    [Tags]    admin_fnb     AD_FNB_29    FnB    dev    staging    live
    Đi đến màn hình admin merchant FnB
    Click menu thiết lập tên miền
    Kiểm tra đường dẫn mặc định theo đúng cầu trúc ban đầu (tên gian hàng _ retailerID_ branchID)
    [Teardown]    close all browsers

Bán trực tuyến - Thiết lập tên miền - Check validate
    [Tags]    admin_fnb     AD_FNB_30   AD_FNB_31   AD_FNB_32   AD_FNB_33    FnB    dev    staging    live
    Đi đến màn hình admin merchant FnB
    Click menu thiết lập tên miền
    Check bỏ trống path báo validate
    Check cho phép nhập tên path bằng số
    Check chỉ cho phép nhập path có ký tự "-" ở giữa các ký tự
    Check nhập ký tự đặc biệt báo validate
    [Teardown]    run keywords    Sửa liên kết website bán hàng về đường dẫn mặc định
    ...    AND    close all browsers

Bán trực tuyến - Thiết lập tên miền - Check btn sao chép
    [Tags]    admin_fnb     AD_FNB_34   FnB    dev    staging    live
    Đi đến màn hình admin merchant FnB
    Click menu thiết lập tên miền
    Kiểm tra click button sao chép và hiển thị toast sao chép thành công
    [Teardown]    close all browsers

Bán trực tuyến - Thiết lập tên miền - Check btn xem website
    [Tags]    admin_fnb     AD_FNB_35   FnB    dev    staging    live
    Đi đến màn hình admin merchant FnB
    Click menu thiết lập tên miền
    Click button xem website và kiểm tra hiển thị đúng website
    [Teardown]    close all browsers

Bán trực tuyến - Thiết lập tên miền - Check sửa liên kết
    [Tags]    admin_fnb     AD_FNB_36   AD_FNB_37   AD_FNB_38   FnB    dev    staging    live
    Đi đến màn hình admin merchant FnB
    Click menu thiết lập tên miền
    Nhập tên path mới vào textbox chỉnh sửa liên kết website bán hàng
    Click button Lưu thay đổi thiết lập tên miền và kiểm tra lưu thành công
    Nhập tên path mới vào textbox chỉnh sửa liên kết website bán hàng
    Click button Lưu thay đổi thiết lập tên miền và click button "Không"
    Kiểm tra tên path giữ nguyên như sau chỉnh sửa liên kết khi click button không đồng ý thay đổi liên kết     ${ten_path}
    [Teardown]    run keywords    Sửa liên kết website bán hàng về đường dẫn mặc định
    ...    AND    close all browsers

Bán trực tuyến - Thiết lập tên miền - Check sau khi chỉnh sửa liên kết
#    [Tags]    admin_fnb     AD_FNB_39   AD_FNB_40   FnB    dev    staging    live
    Đi đến màn hình admin merchant FnB
    Click menu thiết lập tên miền
    Đi đến website sử dụng tên miền hiện tại đang liên kết và kiểm tra link đang hoạt động
    Tạo biến thứ tự cho tên path      ${value}   1
    go back
    Nhập tên path mới vào textbox chỉnh sửa liên kết website bán hàng
    Click button Lưu thay đổi thiết lập tên miền và kiểm tra lưu thành công
    Đi đến website sử dụng tên miền hiện tại đang liên kết và kiểm tra link đang hoạt động
#    Kiểm tra link cũ không hoạt động sau khi thay đổi tên miền      ${ten_path_1}
    [Teardown]    run keywords      Đi đến màn hình admin merchant FnB
    ...    AND    Click menu thiết lập tên miền
    ...    AND    Sửa liên kết website bán hàng về đường dẫn mặc định
    ...    AND    close all browsers
