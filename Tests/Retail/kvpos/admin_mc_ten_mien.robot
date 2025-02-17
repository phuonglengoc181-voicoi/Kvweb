*** Settings ***
Resource    ../../../Web/Retail/kvpos.robot
Resource    ../../../Web/Retail/theme.robot
Resource    ../../../Web/Retail/admin_merchant_ten_mien.robot
Suite Setup        run keyword    Get BearerToken as suite variable    admin
*** Variables ***
${ip_custom}                    199.27.135.247
*** Test Cases ***
Tên miền - Check hiển thị - Đúng UI
    [Tags]    kvpos     Pos_21    retail    hotel    salon    dev    staging    live
    Đi đến màn hình admin merchant
    Click menu tên miền
    Check hiển thị đúng UI tên miền
    [Teardown]    close all browsers

Tên miền - Check tên miền mặc định - Đúng tên miền mặc định
    [Tags]    kvpos     Pos_22    retail    hotel    salon    dev    staging    live    smoke
    Mở website      ${website}    ${browser}
    Lấy current URL
    close all browsers
    Đi đến màn hình admin merchant
    Click menu tên miền
    Kiểm tra hiển thị đúng tên miền mặc định                ${current_url}
    Kiểm tra click tên miền hiện tại sẽ mở trên tab mới     ${current_url}
    [Teardown]    close all browsers

Tên miền - Thay đổi tên miền với domain free
    [Tags]    kvpos     Pos_22.1    retail    hotel    salon    dev    staging    live    smoke
    Đi đến màn hình admin merchant
    Click menu tên miền
    Click button thay đổi tên miền hiện tại và chọn thay đổi tên miền free
    Check hiển thị đúng UI phần tên miền miễn phí do Kiotviet cung cấp
    Thay đổi tên miền miễn phí gicungban.vn do Kiotviet cung cấp
    Click button xem website trên popup và Kiểm tra website đã được thay đổi tên miền
    Kiểm tra UI tên miền : xuất hiện tên miền hiện tại là tên miền vừa kết nối    ${ten_mien}
    Click button thay đổi tên miền hiện tại và chọn thay đổi tên miền free
    Kiểm tra khi thay đổi tên website thì đề xuất tên miền thay đổi theo
    [Teardown]    close all browsers

Tên miền - Thay đổi tên miền với domain custom
    [Tags]    kvpos     Pos_22.2    retail    hotel    salon    dev    staging    live    smoke
    Đi đến màn hình admin merchant
    Click menu tên miền
    Click button thay đổi tên miền hiện tại và chọn thay đổi tên miền bạn đã sở hữu
    Nhập vào textbox tên miền đã sở hữu và ấn tiếp tục      ${ten_mien_so_huu}
    Kiểm tra đã hiển thị được ip custom ở admin merchant và ấn kết nối     ${ip_custom}
    Chờ đến khi hệ thống kết nối xong tên miền mặc định với domain custom
    Kiểm tra truy cập website với domain custom thành công  ${ten_mien_so_huu}
    [Teardown]    run keywords    Đi đến màn hình admin merchant
...  AND    Click menu tên miền
...  AND    Gỡ tên miền
...  AND    close all browsers

*** Keywords ***
Kiểm tra truy cập website với domain custom thành công
    [Arguments]    ${ten_mien_so_huu}
    Mở website      https://${ten_mien_so_huu}    ${browser}
    wait until page contains element    (//*[contains(@src,'${URL_CDN}')])[1]

