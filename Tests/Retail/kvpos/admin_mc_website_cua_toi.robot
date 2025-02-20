*** Settings ***
Resource    ../../../Common/Lib/import.robot
Resource    ../../../Api/import_api.robot
Resource    ../../../Web/Retail/kvpos.robot
Resource    ../../../Web/Retail/theme.robot
Resource    ../../../Web/Kiot_viet/dang_nhap.robot
Suite Setup        run keywords    Get BearerToken as suite variable    admin
...                AND    Áp dụng giao diện Tạp hóa MINIMARK
*** Variables ***
${title_xem_che_do_demo}                  //*[text()='Bạn đang xem chế độ demo']
*** Test Cases ***
Check iframe trên MHQL Retail
    [Tags]    kvpos     Pos_01    retail    dev    staging    live    smoke
    Đăng nhập quản lý trên Kiotviet    ${web_url}    ${account}    ${password}
    Click menu Website bán hàng
    Kiểm tra hiển thị iframe trên MHQL Retail        ${iframe}
    [Teardown]    close all browsers

Check phần chung - check gian hàng đã xuất bản - check hiển thị
    [Tags]    kvpos     Pos_05    retail    dev    staging    live     system
    Đi đến màn hình admin merchant
    Click menu website của tôi
    Click button xem website
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    Kiểm tra giao diện hiển thị đúng UI
    [Teardown]  run keywords    capture page screenshot
    ...    AND    close all browsers

Check phần chung - check gian hàng đã xuất bản - check chia sẻ website
    [Tags]    kvpos     Pos_06    retail    dev    staging    live    system
    Đi đến màn hình admin merchant
    Click menu website của tôi
    Click chia sẻ website
    Kiểm tra đúng luồng chia sẻ website
    [Teardown]    close all browsers

Check màn website của tôi - Check ngừng hoạt động website và xuất bản lại website
    [Tags]    kvpos     Pos_07    retail    dev    staging    live
    Đi đến màn hình admin merchant
    Click menu website của tôi
    Kiểm tra website đang active và ấn ngừng xuất bản website
    Click button xem website
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    Kiểm tra website xem ở chế độ demo
    switch window                       ${windows}[0]
    Xuất bản website
    Click button xem website
    @{windows}                          get window handles
    switch window                       ${windows}[2]
    Kiểm tra hiển thị website bán hàng
    [Teardown]      run keywords    Teardown xuất bản website
    ...    AND    close all browsers

Check màn website của tôi - Check ấn btn đồng bộ
    [Tags]    kvpos     Pos_08    retail    dev    staging    live    system
    Đi đến màn hình admin merchant
    Click menu website của tôi
    Click button đồng bộ
    Kiểm tra Btn đồng bộ disable + chạy % và Đồng bộ xong thì enable btn
    [Teardown]    close all browsers

*** Keywords ***
Kiểm tra website xem ở chế độ demo
    wait until page contains element        ${title_xem_che_do_demo}