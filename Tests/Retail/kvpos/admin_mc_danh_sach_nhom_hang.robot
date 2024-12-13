*** Settings ***
Resource    ../../../Common/Lib/import.robot
Resource    ../../../Api/import_api.robot
Resource    ../../../Web/Retail/kvpos.robot
Resource    ../../../Web/Retail/admin_merchant_danh_sach_nhom_hang.robot
Suite Setup        run keywords    Get BearerToken as suite variable    admin
...                AND    Áp dụng giao diện Tạp hóa MINIMARK
...                AND    Kiểm tra hàng hóa KV đã được tạo     ${ma_hh_kv}     ${ten_hh_kv}     Nước ngọt    7000    6500
...                AND    Kiểm tra hàng hóa KV đã được tạo     ${ma_hh_het_hang}     ${ten_hh_het_hang}     Nước ngọt    7000    1000    0
*** Variables ***
${ten_nhom_hang_thuoc_la}                   Thuốc lá
${ten_nhom_hang_nuoc_ngot}                  Nước ngọt
${ma_hh_kv}                                 coca390
${ten_hh_kv}                                Coca chai 390ml
${ma_hh_het_hang}                           pepsi390
${ten_hh_het_hang}                          Pepsi chai 390ml
*** Test Cases ***
Tìm kiếm nhóm hàng - Ẩn/hiện nhóm hàng
    [Tags]    kvpos     Pos_34      retail    dev    staging    live
    Đi đến màn hình admin merchant
    Click menu danh sách nhóm hàng
    Tìm kiếm nhóm hàng và kiểm tra hiển thị nhóm hàng trong màn hình danh sách nhóm hàng        ${ten_nhom_hang_thuoc_la}
    Ẩn nhóm hàng theo tên nhóm hàng                                                             ${ten_nhom_hang_thuoc_la}
    Click menu website của tôi
    wait element and click                                                                      ${button_xem_website_admin_merchant}
    @{windows}        get window handles
    switch window     ${windows}[1]
    Kiểm tra không hiển thị nhóm hàng hóa trên website                                          ${ten_nhom_hang_thuoc_la}
    switch window     ${windows}[0]
    Click menu danh sách nhóm hàng
    Hiển thị nhóm hàng theo tên nhóm hàng                                                       ${ten_nhom_hang_thuoc_la}
    switch window     ${windows}[1]
    Kiểm tra có hiển thị nhóm hàng hóa trên website                                             ${ten_nhom_hang_thuoc_la}
    [Teardown]    close all browsers

Xem hàng hóa từ màn hình danh sách nhóm hàng
    [Tags]    kvpos     Pos_35      retail    dev    staging    live
    Đi đến màn hình admin merchant
    Click menu danh sách nhóm hàng
    Click button xem hàng hóa theo tên nhóm hàng                                                ${ten_nhom_hang_nuoc_ngot}
    Kiểm tra hiển thị danh sách hàng hóa sau khi click xem hàng hóa theo tên nhóm hàng          ${ten_hh_kv}
    [Teardown]    close all browsers

*** Keywords ***
Kiểm tra không hiển thị nhóm hàng hóa trên website
    [Arguments]    ${ten_nhom_hang}
    page should not contain element    //p[text()='${ten_nhom_hang}']

Kiểm tra có hiển thị nhóm hàng hóa trên website
    [Arguments]    ${ten_nhom_hang}
    reload page
    wait until page finish loading
    page should contain element    //*[text()='${ten_nhom_hang}']

Kiểm tra hiển thị danh sách hàng hóa sau khi click xem hàng hóa theo tên nhóm hàng
    [Arguments]    ${ten_hh}
    ${ten_hh}    convert to lower case    ${ten_hh}
    page should contain element    //p[text()='${ten_hh}']
