*** Settings ***
Resource           ../../Web/Page_builder/page_builder.robot
Resource           ../../Web/Page_builder/cai_dat_chung.robot
Resource           ../../Web/Page_builder/dau_trang.robot
Suite Setup        run keyword    Get BearerToken as suite variable    admin
*** Variables ***
${button_tim_kiem}                                              //button[text()="Tìm kiếm"]
${input_textbox_tim_kiem_san_pham}                              //input[@placeholder='Tìm kiếm sản phẩm']
${button_search}                                                //div[@id='header-pattern']//button[@btnsize='small'][2]
${header_pattern}                                               //div[@id='header-pattern']
${logo_anh_header}                                              //div[@id="section-header"]//img
${hotline_header}                                               //div[@id="header-pattern"]//a[@href]/p
${hotline_header_salon_hotel}                                   //p[contains(text(),'Hotline')]
${background_color_header2_theme_tap_hoa_MINIMARK}              rgba(0, 86, 218, 1)
*** Test Cases ***
Thay đổi bố cục đầu trang
    [Documentation]    chờ fe update id header
    [Tags]    page_builder    dau_trang     dau_trang_01    retail     dev    staging    live
    Đi đến page builder
    Click menu đầu trang
    Chọn bố cục hiển thị là đầu trang kiểu 1
    Click button back trong phần chọn bố cục
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    Kiểm tra website hiển thị đầu trang kiểu 1
    switch window                       ${windows}[0]
    Tắt popup áp dụng thành công
    Click menu đầu trang
    Chọn bố cục hiển thị là đầu trang kiểu 2
    Click button back trong phần chọn bố cục
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[2]
    Kiểm tra website hiển thị đầu trang kiểu 2      ${background_color_header2_theme_tap_hoa_MINIMARK}
    switch window                       ${windows}[0]
    Tắt popup áp dụng thành công
    Click menu đầu trang
    Chọn bố cục hiển thị là đầu trang kiểu 3
    Click button back trong phần chọn bố cục
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[3]
    Kiểm tra website hiển thị đầu trang kiểu 3
    switch window                       ${windows}[0]
    Tắt popup áp dụng thành công
    Click menu đầu trang
    Chọn bố cục hiển thị là đầu trang kiểu 4
    Click button back trong phần chọn bố cục
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[4]
    Kiểm tra website hiển thị đầu trang kiểu 4
    [Teardown]    close all browsers

Thay đổi bố cục đầu trang salon + hotel
    [Tags]    page_builder    dau_trang     dau_trang_011    salon     hotel     dev    staging    live
    Đi đến page builder
    Click menu đầu trang
    Chọn bố cục hiển thị là đầu trang kiểu 1
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    Kiểm tra website salon + hotel hiển thị đầu trang kiểu 1
    switch window                       ${windows}[0]
    Tắt popup áp dụng thành công
    Click menu đầu trang
    Chọn bố cục hiển thị là đầu trang kiểu 2
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[2]
    Kiểm tra website salon + hotel hiển thị đầu trang kiểu 2
    [Teardown]    close all browsers

Thay đổi giữa logo text và logo hình ảnh, sửa nội dung logo text trong pattern đầu trang
    [Tags]    page_builder      dau_trang     dau_trang_02    retail     salon     hotel    dev    staging    live
    Đi đến page builder
    Click menu đầu trang
    Show nội dung chỉnh sửa logo
    Click button hình ảnh
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    Kiểm tra đầu trang đang dùng logo hình ảnh
    switch window                       ${windows}[0]
    Tắt popup áp dụng thành công
    Click menu đầu trang
    Show nội dung chỉnh sửa logo
    Click button văn bản
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[2]
    Kiểm tra đầu trang đang dùng logo text
    switch window                       ${windows}[0]
    Tắt popup áp dụng thành công
    Click menu đầu trang
    Show nội dung chỉnh sửa logo
    Click button văn bản
    Sửa nội dung logo text
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[3]
    kiểm tra website update logo text mới    ${noi_dung_logo_text}
    [Teardown]    close all browsers

Sửa font chữ, font size, color Logotext trong pattern đầu trang
    [Tags]    page_builder      dau_trang     dau_trang_03    retail     salon     hotel    dev    staging    live
    Đi đến page builder
    Click menu đầu trang
    Show nội dung chỉnh sửa logo
    Click button văn bản
    Chọn font chữ cho logo text
    Chọn cỡ chữ cho logo text
    Đổi màu logo text
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    Kiểm tra website đã update font chữ                             ${font}
    Kiểm tra website đã update font size                            ${font_size}
    Kiểm tra website đã update màu logo text mới                    ${text_color}
    [Teardown]    close all browsers

Sửa thông tin cửa hàng (hotline) trong pattern đầu trang
    [Tags]    page_builder      dau_trang     dau_trang_04    retail     dev    staging    live
    Đi đến page builder
    Click menu đầu trang
    Chọn bố cục hiển thị là đầu trang kiểu 1
    Click button lưu nháp
    Click button áp dụng trong page builder
    Tắt popup áp dụng thành công
    Click menu đầu trang
    Show nội dung chỉnh sửa hotline
    Nhập thông tin hotline cửa hàng
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    Kiểm tra website đã update thông tin cửa hàng (hotline) mới     ${hotline}
    [Teardown]    close all browsers

*** Keywords ***
Kiểm tra website hiển thị đầu trang kiểu 1
    page should contain element                      ${button_tim_kiem}

Kiểm tra website salon + hotel hiển thị đầu trang kiểu 1
    page should not contain element                  ${hotline_header_salon_hotel}

Kiểm tra website salon + hotel hiển thị đầu trang kiểu 2
    page should contain element                      ${hotline_header_salon_hotel}

Kiểm tra website hiển thị đầu trang kiểu 2
    [Arguments]    ${header_pattern_background_color}
    page should not contain element                  ${input_textbox_tim_kiem_san_pham}
    page should contain element                      ${button_search}
    ${background_color}    Get CSS Property Value    ${header_pattern}    background-color
    should be equal                                  ${background_color}    ${header_pattern_background_color}

Kiểm tra website hiển thị đầu trang kiểu 3
    page should not contain element                  ${input_textbox_tim_kiem_san_pham}
    page should contain element                      ${button_search}
    ${background_color}    Get CSS Property Value    ${header_pattern}    background-color
    should contain                                   ${background_color}    rgba(255, 255, 255, 1)

Kiểm tra website hiển thị đầu trang kiểu 4
    page should contain element                      ${input_textbox_tim_kiem_san_pham}
    page should not contain element                  ${button_search}
    page should not contain element                  ${header_pattern}

Kiểm tra đầu trang đang dùng logo hình ảnh
    page should contain element                      ${logo_anh_header}

Kiểm tra đầu trang đang dùng logo text
    ${response}    Get thông tin cửa hàng
    ${ten_cua_hang}    get value from json           ${response.json()}     $.merchant.name
    ${ten_cua_hang}    set variable                  ${ten_cua_hang}[0]
    page should contain element                      //div[@id='section-header']//p[text()='${ten_cua_hang}']

kiểm tra website update logo text mới
    [Arguments]    ${noi_dung_logo_text}
    page should contain element                      //div[@id='section-header']//p[text()='${noi_dung_logo_text}']

Kiểm tra website đã update font chữ
    [Arguments]    ${font}
    ${response}    Get thông tin cửa hàng
    ${ten_cua_hang}    get value from json           ${response.json()}     $.merchant.name
    ${ten_cua_hang}    set variable                  ${ten_cua_hang}[0]
    ${xpath_logo_text}    set variable if           '${platform}'=='Retail'        //div[@id="header-pattern"]//p[text()='${ten_cua_hang}']        //div[@id="section-header"]//p[text()='${ten_cua_hang}']
    ${font_chu_hien_tai}    Get CSS Property Value   ${xpath_logo_text}       font-family
    should contain                                   ${font_chu_hien_tai}    ${font}

Kiểm tra website đã update font size
    [Arguments]    ${font_size}
    ${response}    Get thông tin cửa hàng
    ${ten_cua_hang}    get value from json          ${response.json()}     $.merchant.name
    ${ten_cua_hang}    set variable                 ${ten_cua_hang}[0]
    ${xpath_logo_text}    set variable if           '${platform}'=='Retail'        //div[@id="header-pattern"]//p[text()='${ten_cua_hang}']        //div[@id="section-header"]//p[text()='${ten_cua_hang}']
    ${font_size_hien_tai}     Get CSS Property Value       ${xpath_logo_text}       font-size
    ${font_size}    convert to string               ${font_size}
    should contain                                  ${font_size_hien_tai}    ${font_size}

Kiểm tra website đã update màu logo text mới
    [Arguments]    ${color}
    ${response}    Get thông tin cửa hàng
    ${ten_cua_hang}    get value from json          ${response.json()}     $.merchant.name
    ${ten_cua_hang}    set variable                 ${ten_cua_hang}[0]
    ${xpath_logo_text}    set variable if           '${platform}'=='Retail'        //div[@id="header-pattern"]//p[text()='${ten_cua_hang}']        //div[@id="section-header"]//p[text()='${ten_cua_hang}']
    ${mau_logotext_hien_tai}     Get CSS Property Value       ${xpath_logo_text}       color
    should be equal                                 ${mau_logotext_hien_tai}    ${color}

Kiểm tra website đã update thông tin cửa hàng (hotline) mới
    [Arguments]    ${sdt}
    ${hotline}    wait element and get text         ${hotline_header}
    ${hotline}    remove string                     ${hotline}      ${SPACE}
    should be equal                                 ${hotline}    ${sdt}