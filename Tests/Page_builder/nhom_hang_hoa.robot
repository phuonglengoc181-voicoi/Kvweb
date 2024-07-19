*** Settings ***
Resource           ../../Web/Page_builder/page_builder.robot
Resource           ../../Web/Page_builder/cai_dat_chung.robot
Resource           ../../Web/Page_builder/nhom_hang_hoa.robot
Resource           ../../Web/Retail/admin_merchant_danh_sach_nhom_hang.robot
Suite Setup        run keywords    Get BearerToken as suite variable    admin
...                AND    Áp dụng giao diện Tạp hóa MINIMARK
*** Variables ***
${parttern_nhom_hang_hoa_theme}             //p[text()='Nhóm hàng hoá']
${background_color_nhom_hang_hoa_theme}     (//div[@id="section_catalog1"]/div)[last()]
${text_gioi_thieu_danh_sach_nhom_hang}      //p[text()='Tùy chỉnh hiển thị nhóm hàng lên website theo nhu cầu của bạn']
*** Test Cases ***
Bật/Tắt nhóm hàng hóa
    [Tags]    page_builder    pb_nhom_hang_hoa    nhom_hang_hoa_01    retail    dev    staging    live
    Đi đến page builder
    Bật nhóm hàng hóa tại màn hình cài đặt nội dung page builder
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    Kiểm tra có parttern nhóm hàng hóa trên website
    switch window                       ${windows}[0]
    Tắt popup áp dụng thành công
    Tắt nhóm hàng hóa tại màn hình cài đặt nội dung page builder
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[2]
    Kiểm tra không có nhóm hàng hóa trên website
    switch window                       ${windows}[0]
    Tắt popup áp dụng thành công
    Click menu nhóm hàng hóa
    Bật nhóm hàng hóa trong màn hình menu nhóm hàng hóa
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[3]
    Kiểm tra có parttern nhóm hàng hóa trên website
    switch window                       ${windows}[0]
    Tắt popup áp dụng thành công
    Click menu nhóm hàng hóa
    Tắt nhóm hàng hóa trong màn hình menu nhóm hàng hóa
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[4]
    Kiểm tra không có nhóm hàng hóa trên website
    [Teardown]    close all browsers

Thay đổi màu nền nhóm hàng hóa
    [Tags]    page_builder    pb_nhom_hang_hoa    nhom_hang_hoa_02    retail    dev    staging    live
    Đi đến page builder
    Click menu nhóm hàng hóa
    Bật nhóm hàng hóa trong màn hình menu nhóm hàng hóa
    Đổi màu nền banner chính
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    Kiểm tra nhóm hàng hóa hiển thị màu nền mới trên website        ${background_color_nhom_hang_hoa_pb}
    [Teardown]    close all browsers

kiểm tra button thiết lập nhóm hàng hóa và điều chỉnh thứ tự nhóm hàng hóa
    [Tags]    page_builder    pb_nhom_hang_hoa    nhom_hang_hoa_03    retail    dev    staging    live
    Đi đến page builder
    Click menu nhóm hàng hóa
    Bật nhóm hàng hóa trong màn hình menu nhóm hàng hóa
    Click button thiết lập nhóm hàng hóa
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    Kiểm tra khi click button thiết lập nhóm hàng hóa sẽ mở thêm tab Danh sách nhóm hàng
    Click button điều chỉnh thứ tự

    [Teardown]    close all browsers




*** Keywords ***
Kiểm tra khi click button thiết lập nhóm hàng hóa sẽ mở thêm tab Danh sách nhóm hàng
    page should contain element         ${text_gioi_thieu_danh_sach_nhom_hang}

Kiểm tra có parttern nhóm hàng hóa trên website
    page should contain element         ${parttern_nhom_hang_hoa_theme}

Kiểm tra không có nhóm hàng hóa trên website
    page should not contain element     ${parttern_nhom_hang_hoa_theme}

Kiểm tra nhóm hàng hóa hiển thị màu nền mới trên website
    [Arguments]    ${mau_nen_trong_pb}
    ${value}     Get CSS Property Value     ${background_color_nhom_hang_hoa_theme}              background-color
    should be equal    ${value}    ${mau_nen_trong_pb}