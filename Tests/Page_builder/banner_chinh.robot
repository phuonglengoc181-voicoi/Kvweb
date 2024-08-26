*** Settings ***
Resource           ../../Web/Page_builder/page_builder.robot
Resource           ../../Web/Page_builder/cai_dat_chung.robot
Resource           ../../Web/Page_builder/banner_chinh.robot

Suite Setup        run keyword    Get BearerToken as suite variable    admin
*** Variables ***
${anh_1}                                    //img[@alt="ảnh 1"]
${anh_small_1}                              //img[@alt="ảnh small 1"]
${anh_small_2}                              //img[@alt="ảnh small 2"]
${background_color_banner_chinh_theme}      (//div[@id="section-banner"]/div)[last()]

*** Test Cases ***
Thay đổi bố cục banner chính
    [Tags]    page_builder    pb_banner_chinh    banner_chinh_01    retail     salon     hotel    dev    staging    live
    Đi đến page builder
    Click menu banner chính
    Chọn bố cục hiển thị là banner tổng hợp 1
    Click button back trong phần chọn bố cục
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    Kiểm tra website hiển thị banner chính là banner tổng hợp 1
    switch window                       ${windows}[0]
    Tắt popup áp dụng thành công
    Click menu banner chính
    Chọn bố cục hiển thị là banner tổng hợp 2
    Click button back trong phần chọn bố cục
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[2]
    Kiểm tra website hiển thị banner chính là banner tổng hợp 2
    switch window                       ${windows}[0]
    Tắt popup áp dụng thành công
    Click menu banner chính
    Chọn bố cục hiển thị là banner tổng hợp 3
    Click button back trong phần chọn bố cục
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[3]
    Kiểm tra website hiển thị banner chính là banner tổng hợp 3
    switch window                       ${windows}[0]
    Tắt popup áp dụng thành công
    Click menu banner chính
    Chọn bố cục hiển thị là banner 1 hình ảnh
    Click button back trong phần chọn bố cục
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[4]
    Kiểm tra website hiển thị banner chính là banner 1 hình ảnh
    [Teardown]    close all browsers

Thay đổi màu nền banner chính
    [Tags]    page_builder    pb_banner_chinh    banner_chinh_02    retail     salon     hotel    dev    staging    live
    Đi đến page builder
    Click menu banner chính
    Đổi màu nền
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    Kiểm tra banner chính hiển thị màu nền mới trên website    ${background_color_pb}
    [Teardown]    close all browsers

Kiểm tra tính năng đường dẫn link banner chính
    [Tags]    page_builder    pb_banner_chinh    banner_chinh_03    retail     salon     hotel    dev    staging    live
    Đi đến page builder
    Click menu banner chính
    Nhập link đường dẫn ảnh slide 1 trong banner chính
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    Kiểm tra khi click ảnh slide 1 banner chính sẽ có đường dẫn mở ra tab mới
    [Teardown]    close all browsers

*** Keywords ***
Kiểm tra website hiển thị banner chính là banner tổng hợp 1
    page should contain element    ${anh_1}
    page should contain element    ${anh_small_1}
    page should contain element    ${anh_small_2}
    ${property_value}    Get CSS Property Value    ${anh_1}    height
    should contain    ${property_value}    372

Kiểm tra website hiển thị banner chính là banner tổng hợp 2
    page should contain element    ${anh_1}
    page should contain element    ${anh_small_1}
    page should contain element    ${anh_small_2}
    ${property_value}    Get CSS Property Value    ${anh_1}    height
    should contain    ${property_value}    480

Kiểm tra website hiển thị banner chính là banner tổng hợp 3
    page should contain element    ${anh_1}
    page should contain element    ${anh_small_1}
    page should contain element    ${anh_small_2}
    ${property_value}    Get CSS Property Value    ${anh_1}    height
    should contain    ${property_value}    281

Kiểm tra website hiển thị banner chính là banner 1 hình ảnh
    page should contain element    ${anh_1}
    page should not contain element    ${anh_small_1}
    page should not contain element    ${anh_small_2}

Kiểm tra banner chính hiển thị màu nền mới trên website
    [Arguments]    ${mau_nen_trong_pb}
    ${value}     Get CSS Property Value       ${background_color_banner_chinh_theme}       background-color
    should be equal    ${value}    ${mau_nen_trong_pb}

Kiểm tra khi click ảnh slide 1 banner chính sẽ có đường dẫn mở ra tab mới
    [Arguments]    ${title}=Báo Dân trí
    wait element and click    ${anh_1}
    @{window_titles}                          Get Window Titles
    should contain    ${window_titles}[2]      ${title}
