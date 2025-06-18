*** Settings ***
Resource           ../../Web/Page_builder/page_builder.robot
Resource           ../../Web/Page_builder/cai_dat_chung.robot
Resource           ../../Web/Page_builder/banner_chinh.robot

Suite Setup        run keyword    Get BearerToken as suite variable    admin
*** Variables ***
${anh_1}                                    //img[@alt="ảnh 1"]
${background_color_banner_chinh_theme}      (//div[contains(@data-section-name,"Banner1")]/div)[last()]
${banner_tong_hop_1_on_theme}               //div[@data-section-name="Banner1"]
${banner_tong_hop_2_on_theme}               //div[@data-section-name="Banner2"]
${banner_tong_hop_3_on_theme}               //div[@data-section-name="Banner3"]
${banner_tong_hop_4_on_theme}               //div[@data-section-name="Banner4"]
${banner_tong_hop_5_on_theme}               //div[@data-section-name="Banner5"]
${banner_tong_hop_6_on_theme}               //div[@data-section-name="Banner6"]
${banner_tong_hop_7_on_theme}               //div[@data-section-name="Banner7"]
${banner_tong_hop_8_on_theme}               //div[@data-section-name="Banner8"]
*** Test Cases ***
Thay đổi bố cục banner chính
    [Tags]    page_builder    pb_banner_chinh    banner_chinh_01    retail     salon     hotel    dev    staging    live
    Đi đến page builder
    Click menu banner chính
    Click button thay đổi bố cục hiển thị
    Chọn bố cục hiển thị là banner tổng hợp 1
    Kiểm tra màn preview hiển thị banner chính là banner tổng hợp 1
    Chọn bố cục hiển thị là banner tổng hợp 2
    Kiểm tra màn preview hiển thị banner chính là banner tổng hợp 2
    Chọn bố cục hiển thị là banner tổng hợp 3
    Kiểm tra màn preview hiển thị banner chính là banner tổng hợp 3
    Chọn bố cục hiển thị là banner tổng hợp 4
    Kiểm tra màn preview hiển thị banner chính là banner tổng hợp 4
    Chọn bố cục hiển thị là banner tổng hợp 5
    Kiểm tra màn preview hiển thị banner chính là banner tổng hợp 5
    Chọn bố cục hiển thị là banner tổng hợp 6
    Kiểm tra màn preview hiển thị banner chính là banner tổng hợp 6
    Chọn bố cục hiển thị là banner tổng hợp 7
    Kiểm tra màn preview hiển thị banner chính là banner tổng hợp 7
    Chọn bố cục hiển thị là banner tổng hợp 8
    Kiểm tra màn preview hiển thị banner chính là banner tổng hợp 8
    [Teardown]    close all browsers

Thay đổi màu nền banner chính
    [Tags]    page_builder    pb_banner_chinh    banner_chinh_02    retail     salon     hotel    dev    staging    live    hex    fnb
    Đi đến page builder
    Click menu banner chính
    Click button thay đổi bố cục hiển thị
    Chọn bố cục hiển thị là banner tổng hợp 1
    Click button back chọn bố cục
    Click button Màu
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
Kiểm tra màn preview hiển thị banner chính là banner tổng hợp 1
    select frame    ${iframe_pb_preview}
    wait until element is visible         ${banner_tong_hop_1_on_theme}    15s
    unselect frame

Kiểm tra màn preview hiển thị banner chính là banner tổng hợp 2
    select frame    ${iframe_pb_preview}
    wait until element is visible         ${banner_tong_hop_2_on_theme}    15s
    unselect frame

Kiểm tra màn preview hiển thị banner chính là banner tổng hợp 3
    select frame    ${iframe_pb_preview}
    wait until element is visible         ${banner_tong_hop_3_on_theme}    15s
    unselect frame

Kiểm tra màn preview hiển thị banner chính là banner tổng hợp 4
    select frame    ${iframe_pb_preview}
    wait until element is visible         ${banner_tong_hop_4_on_theme}    15s
    unselect frame

Kiểm tra màn preview hiển thị banner chính là banner tổng hợp 5
    select frame    ${iframe_pb_preview}
    wait until element is visible         ${banner_tong_hop_5_on_theme}    15s
    unselect frame

Kiểm tra màn preview hiển thị banner chính là banner tổng hợp 6
    select frame    ${iframe_pb_preview}
    wait until element is visible         ${banner_tong_hop_6_on_theme}    15s
    unselect frame

Kiểm tra màn preview hiển thị banner chính là banner tổng hợp 7
    select frame    ${iframe_pb_preview}
    wait until element is visible         ${banner_tong_hop_7_on_theme}    15s
    unselect frame

Kiểm tra màn preview hiển thị banner chính là banner tổng hợp 8
    select frame    ${iframe_pb_preview}
    wait until element is visible         ${banner_tong_hop_8_on_theme}    15s
    unselect frame

Kiểm tra banner chính hiển thị màu nền mới trên website
    [Arguments]    ${mau_nen_trong_pb}
    ${value}     Get CSS Property Value       ${background_color_banner_chinh_theme}       background-color
    should be equal    ${value}    ${mau_nen_trong_pb}

Kiểm tra khi click ảnh slide 1 banner chính sẽ có đường dẫn mở ra tab mới
    [Arguments]    ${title}=Báo Dân trí
    wait element and click    ${anh_1}
    @{window_titles}                          Get Window Titles
    should contain    ${window_titles}[2]      ${title}
