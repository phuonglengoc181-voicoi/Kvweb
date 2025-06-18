*** Settings ***
Resource           ../../Web/Page_builder/page_builder.robot
Resource           ../../Web/Page_builder/cai_dat_chung.robot
Resource           ../../Web/Page_builder/banner_top.robot
Suite Setup        run keyword    Get BearerToken as suite variable    admin
*** Variables ***
${banner_top_tren_website}                   //div[@id='section-banner-top']/div[2]
${slide_banner_top_running_website}          //div[@id="section-banner-top"]//div[contains(@style,'--play: running')][1]
${banner_top_hinh_anh_tren_website}          //div[@id='section-banner-top']/div//img
${background_banner_top}                     //div[@id='section-banner-top']/div[2]/div
${text_banner_top_theme}                     (//div[@class='rfm-child'])[last()]/p
*** Test Cases ***
Bật/Tắt banner top
    [Tags]    page_builder    banner_top     banner_top_01    retail    dev    staging    live
    Đi đến page builder
    Click menu banner top
    Kiểm tra banner top đang bật thì click togger để tắt banner top
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    Kiểm tra không có banner top hiển thị trên website
    switch window                       ${windows}[0]
    Tắt popup áp dụng thành công
    Click menu banner top
    Kiểm tra banner top đang tắt thì click togger để bật banner top
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[2]
    Kiểm tra có banner top hiển thị trên website
    [Teardown]    close all browsers

Thay đổi bố cục hiển thị Banner top giữa Văn bản và Hình ảnh
    [Tags]    page_builder    banner_top    banner_top_02    retail    dev    staging    live
    Đi đến page builder
    Click menu banner top
    Kiểm tra banner top đang tắt thì click togger để bật banner top
    Chọn bố cục hiển thị là banner hình ảnh
    Click button back trong phần chọn bố cục
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    Kiểm tra hiển thị banner top hình ảnh trên website
    switch window                       ${windows}[0]
    Tắt popup áp dụng thành công
    Click menu banner top
    Chọn bố cục hiển thị là banner văn bản
    Click button back trong phần chọn bố cục
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[2]
    Kiểm tra không hiển thị banner top hình ảnh trên website
    [Teardown]    close all browsers

Đổi màu nền và màu văn bản banner top
    [Tags]    page_builder     banner_top     banner_top_03    retail    dev    staging    live    hex    fnb
    Đi đến page builder
    Click menu banner top
    Kiểm tra banner top đang tắt thì click togger để bật banner top
    Chọn bố cục hiển thị là banner văn bản
    Click button back trong phần chọn bố cục
    Đổi màu nền
    Đổi màu văn bản banner top
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    Kiểm tra hiển thị màu nền mới trên website    ${background_color_pb}
    Kiểm tra hiển thị màu văn bản mới trên website    ${mau_van_ban_banner_top_pb}
    [Teardown]    close all browsers

Sửa nội dung văn bản, kiểm tra tính năng đường dẫn văn bản và tính năng chạy slide banner top
    [Tags]    page_builder    banner_top     banner_top_04    retail    dev    staging    live
    Đi đến page builder
    Click menu banner top
    Kiểm tra banner top đang tắt thì click togger để bật banner top
    Kiểm tra bố cục hiển thị Banner top đang là Banner văn bản
    Kiểm tra tính năng chạy slide đang bật
    Nhập link đường dẫn trong banner top
    Sửa nội dung văn bản banner top
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    Kiểm tra banner top có chạy slide
    Kiểm tra hiển thị văn bản mới sau khi sửa nội dung banner top    ${noi_dung}
    @{windows}    get window handles
    Kiểm tra khi click banner top sẽ có đường dẫn mở ra tab mới
    [Teardown]    close all browsers

*** Keywords ***
Kiểm tra khi click banner top sẽ có đường dẫn mở ra tab mới
    [Arguments]    ${title}=Báo Dân trí
    scroll element into view    ${text_banner_top_theme}
    wait element and click    ${text_banner_top_theme}
    sleep    1s
    @{window_titles}                          Get Window Titles
    should contain    ${window_titles}[2]      ${title}

Kiểm tra hiển thị văn bản mới sau khi sửa nội dung banner top
    [Arguments]    ${noi_dung}
    ${text_banner_top}    wait element and get text    (//div[@class='rfm-child'])[last()]/p
    should be equal    ${text_banner_top}    ${noi_dung}

Kiểm tra hiển thị màu nền mới trên website
    [Arguments]    ${mau_nen_trong_pb}
    ${background_banner_top_theme}     Get CSS Property Value       ${background_banner_top}       background-color
    should be equal    ${background_banner_top_theme}    ${mau_nen_trong_pb}

Kiểm tra hiển thị màu văn bản mới trên website
    [Arguments]    ${mau_trong_pb}
    ${background_banner_top_theme}     Get CSS Property Value       ${text_banner_top_theme}       color
    should be equal    ${background_banner_top_theme}    ${mau_trong_pb}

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

