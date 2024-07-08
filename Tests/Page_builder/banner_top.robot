*** Settings ***
Resource           ../../Web/Page_builder/page_builder.robot
Resource           ../../Web/Page_builder/cai_dat_chung.robot
Resource           ../../Web/Page_builder/banner_top.robot
Suite Setup        run keywords    Get BearerToken as suite variable    admin
...                AND    Áp dụng giao diện Tạp hóa MINIMARK
*** Variables ***
${banner_top_tren_website}                   //div[@id='section-banner-top']/div[2]
${slide_banner_top_running_website}          //div[@id="section-banner-top"]//div[contains(@style,'--play: running')][1]
${banner_top_hinh_anh_tren_website}          //div[@id='section-banner-top']/div//img
${background_banner_top}                     //div[@id='section-banner-top']/div[2]/div
*** Test Cases ***
Bật/Tắt banner top
    [Tags]    page_builder     banner_top_01    retail    dev    staging    live
    Đi đến page builder
    Click menu banner top
    Kiểm tra banner top đang bật thì click togger để tắt banner top
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    Kiểm tra không có banner top hiển thị trên website
    @{windows}                          get window handles
    switch window                       ${windows}[0]
    Tắt popup áp dụng thành công
    Click menu banner top
    Kiểm tra banner top đang tắt thì click togger để bật banner top
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[2]
    Kiểm tra có banner top hiển thị trên website
    [Teardown]    close all browsers

Kiểm tra tính năng chạy slide banner top văn bản
    [Tags]    page_builder     banner_top_02    retail    dev    staging    live
    Đi đến page builder
    Click menu banner top
    Kiểm tra tính năng chạy slide đang bật
    Đi đến trang chủ
    Kiểm tra banner top có chạy slide
    [Teardown]    close all browsers

Thay đổi bố cục hiển thị Banner top giữa Văn bản và Hình ảnh
    [Tags]    page_builder     banner_top_03    retail    dev    staging    live
    Đi đến page builder
    Click menu banner top
    Chọn bố cục hiển thị là banner hình ảnh
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    Kiểm tra hiển thị banner top hình ảnh trên website
    @{windows}                          get window handles
    switch window                       ${windows}[0]
    Tắt popup áp dụng thành công
    Click menu banner top
    Chọn bố cục hiển thị là banner văn bản
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[2]
    Kiểm tra không hiển thị banner top hình ảnh trên website
    [Teardown]    close all browsers

Đổi màu nền banner top
    [Tags]    page_builder     banner_top_04    retail    dev    staging    live
    Đi đến page builder
    Click menu banner top
    Đổi màu nền banner top
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    Kiểm tra hiển thị màu nền mới trên website    ${background_color_banner_top_pb}
    [Teardown]    close all browsers

*** Keywords ***
Kiểm tra hiển thị màu nền mới trên website
    [Arguments]    ${mau_nen_trong_pb}
    ${background_banner_top_theme}     Get CSS Property Value       ${background_banner_top}       background-color
    should be equal    ${background_banner_top_theme}    ${mau_nen_trong_pb}
Kiểm tra không có banner top hiển thị trên website
    wait until page finish loading
    page should not contain element    ${banner_top_tren_website}

Kiểm tra có banner top hiển thị trên website
    wait until page finish loading
    page should contain element    ${banner_top_tren_website}

Kiểm tra banner top có chạy slide
    wait until page finish loading
    page should contain element    ${slide_banner_top_running_website}

Kiểm tra hiển thị banner top hình ảnh trên website
    wait until page finish loading
    page should contain element    ${banner_top_hinh_anh_tren_website}

Kiểm tra không hiển thị banner top hình ảnh trên website
    wait until page finish loading
    page should not contain element    ${banner_top_hinh_anh_tren_website}

