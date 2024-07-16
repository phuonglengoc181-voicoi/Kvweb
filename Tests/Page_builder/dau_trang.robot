*** Settings ***
Resource           ../../Web/Page_builder/page_builder.robot
Resource           ../../Web/Page_builder/cai_dat_chung.robot
Resource           ../../Web/Page_builder/dau_trang.robot
Suite Setup        run keywords    Get BearerToken as suite variable    admin
...                AND    Áp dụng giao diện Tạp hóa MINIMARK
*** Variables ***
${button_tim_kiem}                      //button[text()="Tìm kiếm"]
${input_textbox_tim_kiem_san_pham}      //input[@placeholder='Tìm kiếm sản phẩm']
${button_search}                        //div[@id='header-pattern']//button[@btnsize='small'][2]
${header_pattern}                       //div[@id='header-pattern']
${logo_anh_header}                      //div[@id="section-header"]//img
${input_textbox_noi_dung_logotext}          //p[text()='Nội dung']/following-sibling::div//input[@type="text" and @maxlength="50"]

*** Test Cases ***
Thay đổi bố cục đầu trang kiểu 1
    [Tags]    page_builder     dau_trang_01    retail    dev    staging    live
    Đi đến page builder
    Click menu đầu trang
    Chọn bố cục hiển thị là đầu trang kiểu 1
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    Kiểm tra website hiển thị đầu trang kiểu 1
    switch window                       ${windows}[0]
    Tắt popup áp dụng thành công
    Lấy màu sắc chủ đề đang chọn
    Click menu đầu trang
    Chọn bố cục hiển thị là đầu trang kiểu 2
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[2]
    Kiểm tra website hiển thị đầu trang kiểu 2      ${background_color}
    switch window                       ${windows}[0]
    Tắt popup áp dụng thành công
    Click menu đầu trang
    Chọn bố cục hiển thị là đầu trang kiểu 3
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[3]
    Kiểm tra website hiển thị đầu trang kiểu 3
    switch window                       ${windows}[0]
    Tắt popup áp dụng thành công
    Click menu đầu trang
    Chọn bố cục hiển thị là đầu trang kiểu 4
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[4]
    Kiểm tra website hiển thị đầu trang kiểu 4
    [Teardown]    close all browsers

Thay đổi giữa logo text và logo hình ảnh, sửa nội dung logo text
    [Tags]    page_builder     dau_trang_02    retail    dev    staging    live
    Đi đến page builder
    Click menu đầu trang
    Click button hình ảnh
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    Kiểm tra đầu trang đang dùng logo hình ảnh
    switch window                       ${windows}[0]
    Tắt popup áp dụng thành công
    Click menu đầu trang
    Click button văn bản
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[2]
    Kiểm tra đầu trang đang dùng logo text
    switch window                       ${windows}[0]
    Tắt popup áp dụng thành công
    Click menu đầu trang
    Click button văn bản
    Sửa nội dung logo text
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[3]
    kiểm tra website update logo text mới    ${noi_dung_logo_text}
    [Teardown]    close all browsers

Sửa font chữ, font size, color Logotext, thông tin cửa hàng (hotline)

*** Keywords ***
Kiểm tra website hiển thị đầu trang kiểu 1
    page should contain element        ${button_tim_kiem}

Kiểm tra website hiển thị đầu trang kiểu 2
    [Arguments]    ${header_pattern_background_color}
    page should not contain element    ${input_textbox_tim_kiem_san_pham}
    page should contain element        ${button_search}
    ${background_color}    Get CSS Property Value    ${header_pattern}    background-color
    should contain    ${background_color}    ${header_pattern_background_color}

Kiểm tra website hiển thị đầu trang kiểu 3
    page should not contain element    ${input_textbox_tim_kiem_san_pham}
    page should contain element    ${button_search}
    ${background_color}    Get CSS Property Value    ${header_pattern}    background-color
    should contain      ${background_color}    rgba(255, 255, 255, 1)

Kiểm tra website hiển thị đầu trang kiểu 4
    page should contain element    ${input_textbox_tim_kiem_san_pham}
    page should not contain element    ${button_search}
    page should not contain element    ${header_pattern}

Kiểm tra đầu trang đang dùng logo hình ảnh
    page should contain element    ${logo_anh_header}

Kiểm tra đầu trang đang dùng logo text
    ${response}    Get thông tin cửa hàng
    ${ten_cua_hang}    get value from json    ${response.json()}     $.merchant.name
    ${ten_cua_hang}    set variable    ${ten_cua_hang}[0]
    page should contain element    //div[@id='section-header']//p[text()='${ten_cua_hang}']

Sửa nội dung logo text
    [Arguments]    ${noi_dung_logo_text}=random
    ${random}    generate random string    3    [NUMBERS]
    ${noi_dung_logo_text}    set variable if    '${noi_dung_logo_text}'=='random'    ${random}       ${noi_dung_logo_text}
    Press Keys      ${input_textbox_noi_dung_logotext}      CTRL+a
    sleep    1s
    press keys    None    BACKSPACE
    wait element and input text    ${input_textbox_noi_dung_logotext}    Cửa hàng ${random}
    set test variable    ${noi_dung_logo_text}    Cửa hàng ${random}

kiểm tra website update logo text mới
    [Arguments]    ${noi_dung_logo_text}
    page should contain element    //div[@id='section-header']//p[text()='${noi_dung_logo_text}']
