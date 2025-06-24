*** Settings ***
Resource           ../../Web/Page_builder/page_builder.robot
Resource           ../../Web/Page_builder/chan_trang.robot
Suite Setup        run keyword    Get BearerToken as suite variable    admin
*** Variables ***
${pattern_footer_1_theme}                                       //div[@data-section-name="Footer1"]
${pattern_footer_2_theme}                                       //div[@data-section-name="Footer2"]
${pattern_footer_3_theme}                                       //div[@data-section-name="Footer3"]
${menu_dieu_huong_tren_theme}                                   (//div[contains(@data-section-name,'Footer')]/div[2]/div/div[1]/div[last()]//p)[1]
${background_color_chan_trang_theme}                            //div[contains(@data-section-name,"Footer")]
*** Test Cases ***
Thay đổi bố cục chân trang
#    [Tags]    page_builder    chan_trang     chan_trang_01    retail     salon     hotel    dev    staging    live
    [Documentation]    chờ FE sửa id section-footer-3 (đang nhầm thành 2)
    Đi đến page builder
    Click menu chân trang
    Chọn bố cục hiển thị là chân trang kiểu 1
#    Click button back trong phần chọn bố cục
#    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    Kiểm tra website hiển thị pattern chân trang có bố cục đã chọn ở page builder    ${pattern_footer_1_theme}
    switch window                       ${windows}[0]
    Tắt popup áp dụng thành công

    Click menu chân trang
    Chọn bố cục hiển thị là chân trang kiểu 2
#    Click button back trong phần chọn bố cục
#    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[2]
    Kiểm tra website hiển thị pattern chân trang có bố cục đã chọn ở page builder    ${pattern_footer_2_theme}
    switch window                       ${windows}[0]
    Tắt popup áp dụng thành công

    Click menu chân trang
    Chọn bố cục hiển thị là chân trang kiểu 3
#    Click button back trong phần chọn bố cục
#    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[3]
    Kiểm tra website hiển thị pattern chân trang có bố cục đã chọn ở page builder    ${pattern_footer_3_theme}
#    [Teardown]    close all browsers

Chỉnh sửa thông tin liên hệ pattern chân trang retail
    [Tags]    page_builder    chan_trang     chan_trang_02    retail     dev    staging    live
    Đi đến page builder
    Click menu chân trang
    Chọn bố cục hiển thị là chân trang kiểu 1
    Click button back chọn bố cục
    Sửa thông tin liên hệ pattern chân trang
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    Kiểm tra footer hiển thị thông tin liên hệ mới sau khi sửa thông tin liên hệ pattern chân trang     ${sdt}    ${facebook}    ${zalo}    ${email}
    [Teardown]    close all browsers

Chỉnh sửa thông tin liên hệ pattern chân trang salon + hotel
    [Tags]    page_builder    chan_trang     chan_trang_02.1    salon     hotel   dev    staging    live
    Đi đến page builder
    Click menu chân trang
    Chọn bố cục hiển thị là chân trang kiểu 1
    Click button back chọn bố cục
    Sửa thông tin liên hệ pattern chân trang
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    Kiểm tra footer hiển thị thông tin liên hệ mới sau khi sửa thông tin liên hệ pattern chân trang     ${sdt}    ${facebook}    ${zalo}
    [Teardown]    close all browsers

Chỉnh sửa bản quyền pattern chân trang
    [Tags]    page_builder    chan_trang     chan_trang_03    retail     salon     hotel    dev    staging    live
    Đi đến page builder
    Click menu chân trang
    Chọn bố cục hiển thị là chân trang kiểu 1
    Click button back chọn bố cục
    Sửa bản quyền pattern chân trang
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    Kiểm tra footer hiển thị thông tin bản quyền mới sau khi sửa bản quyền pattern chân trang       ${ban_quyen}
    [Teardown]    close all browsers

Kiểm tra bật/tắt menu điều hướng, thêm/xóa điều hướng và chỉnh sửa tiêu đề menu điều hướng trong pattern chân trang
    [Tags]    page_builder    chan_trang     chan_trang_04    retail     dev    staging    live
    Đi đến page builder
    Click menu chân trang
    Chọn bố cục hiển thị là chân trang kiểu 1
    Click button back chọn bố cục
    Kiểm tra Toggle menu điều hướng đang bật thì click togger để tắt menu điều hướng
    Kiểm tra không có menu điều hướng trên theme preview
    Kiểm tra Toggle menu điều hướng đang tắt thì click togger để bật menu điều hướng
    Thêm điều hướng
    Kiểm tra có hiển thị menu điều hướng trên theme preview
    Sửa tiêu đề menu điều hướng
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    Kiểm tra footer hiển thị tiêu đề menu điều hướng mới sau khi thay đổi    ${tieu_de}
    Kiểm tra điều hướng trên footer     ${ten_dieu_huong}    ${link}
    switch window                       ${windows}[0]
    Tắt popup áp dụng thành công
    Click menu chân trang
    Sửa liên kết điều hướng             ${ten_dieu_huong}
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    Switch window to new open tab
    Kiểm tra điều hướng trên footer     ${ten_dieu_huong}    ${link}
    switch window                       ${windows}[0]
    Tắt popup áp dụng thành công
    Click menu chân trang
    Xóa điều hướng                      ${ten_dieu_huong}
    Click button lưu nháp
    Click button áp dụng trong page builder
    [Teardown]     close all browsers

Thay ảnh menu chân trang
    [Tags]    page_builder    chan_trang     chan_trang_05    retail     salon     hotel    dev    staging    live
    Đi đến page builder
    Click menu chân trang
    Chọn bố cục hiển thị là chân trang kiểu 2
    Click button back trong phần chọn bố cục
    Thay ảnh slide 1 pattern chân trang
    Chọn và sử dụng ảnh unsplash 1 trong kho ảnh mẫu
    Lấy link hình ảnh slide 1 trong pattern chân trang ở page builder
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    Kiểm tra link ảnh slide 1 trong footer trên website giống với link ảnh trong page builder       ${link}
    [Teardown]    close all browsers

Thay đổi màu nền chân trang
    [Tags]    page_builder    chan_trang    chan_trang_06    retail     salon     hotel    dev    staging    live    hex    fnb
    Đi đến page builder
    Click menu chân trang
    Chọn bố cục hiển thị là chân trang kiểu 2
    Click button back trong phần chọn bố cục
    Click button dropdown-list Nền
    Click button Màu
    Đổi màu nền
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    Kiểm tra chân trang hiển thị màu nền mới trên website       ${background_color_pb}
    [Teardown]    close all browsers

*** Keywords ***
Kiểm tra chân trang hiển thị màu nền mới trên website
    [Arguments]    ${mau_nen_trong_pb}
    ${value}     Get CSS Property Value     ${background_color_chan_trang_theme}              background-color
    should be equal    ${value}    ${mau_nen_trong_pb}

Kiểm tra có hiển thị menu điều hướng trên theme preview
    select frame    ${iframe_pb_preview}
    ${check}    run keyword and return status    element should be visible    ${bo_cuc_header_5_on_website}
    run keyword if    ${check}    wait element and click    ${button_x_header_5_retail_on_website}
    wait until element is visible    ${menu_dieu_huong_tren_theme}
    unselect frame

Kiểm tra không có menu điều hướng trên theme preview
    select frame    ${iframe_pb_preview}
    ${check}    run keyword and return status    element should be visible    ${bo_cuc_header_5_on_website}
    run keyword if    ${check}    wait element and click    ${button_x_header_5_retail_on_website}
    wait until element is not visible    ${menu_dieu_huong_tren_theme}
    unselect frame

Kiểm tra website hiển thị pattern chân trang có bố cục đã chọn ở page builder
    [Arguments]    ${pattern_chan_trang_tren_theme}
    wait until page finish loading
    wait until element is visible    ${pattern_chan_trang_tren_theme}

Kiểm tra hiển thị màu nền mới trên website
    [Arguments]    ${mau_nen_trong_pb}
    ${background_bai_viet_theme}     Get CSS Property Value       ${background_bai_viet_tren_website}       background
    ${mau_nen_trong_pb}    remove string    ${mau_nen_trong_pb}    rgba  rgb    (    )
    ${background_bai_viet_theme}      remove string    ${background_bai_viet_theme}     rgba    rgb    (    ) none repeat scroll 0% 0% / auto padding-box border-box
    should contain      ${mau_nen_trong_pb}     ${background_bai_viet_theme}

Kiểm tra hiển thị tiêu đề mới sau khi sửa nội dung tiêu đề chân trang
    [Arguments]    ${tieu_de}
    scroll element into view    //div[contains(@id,'section_blogpost')]//p[text()='${tieu_de}']

Kiểm tra button 'quản lý danh sách chân trang' có hoạt động
    page should contain element     ${title_cho_phep_thiet_lap_bai_viet_tren_website}
    ${current_url}    get current url
    should be equal     ${current_url}     https://admin.kiotvietweb.vn/retail/admin-merchant/blogs

Kiểm tra footer hiển thị thông tin liên hệ mới sau khi sửa thông tin liên hệ pattern chân trang
    [Arguments]    ${sdt}    ${facebook}    ${zalo}    ${email}=optional
    wait until page finish loading
    page should contain element    //div[contains(@id,"section-footer")]//p[translate(normalize-space(text()), ' ', '')='${sdt}']
    page should contain element    //div[contains(@id,"section-footer")]//p[translate(normalize-space(text()), ' ', '')='${facebook}']
    page should contain element    //div[contains(@id,"section-footer")]//p[translate(normalize-space(text()), ' ', '')='${zalo}']
    run keyword if    '${platform}'=='retail'    page should contain element    //div[contains(@id,"section-footer")]//p[translate(normalize-space(text()), ' ', '')='${email}']

Kiểm tra footer hiển thị thông tin bản quyền mới sau khi sửa bản quyền pattern chân trang
    [Arguments]    ${ban_quyen}
    wait until page finish loading
    page should contain element    //*[text()='${ban_quyen}']

Kiểm tra footer hiển thị tiêu đề menu điều hướng mới sau khi thay đổi
    [Arguments]    ${tieu_de}
    wait until page finish loading
    scroll element into view         //*[text()='${tieu_de}']
    wait until element is visible    //*[text()='${tieu_de}']

Kiểm tra điều hướng trên footer
    [Arguments]    ${ten_dieu_huong}        ${link}
    wait until page finish loading
    scroll element into view       //p[text()='${ten_dieu_huong}']
    wait until element is visible  //p[text()='${ten_dieu_huong}']
    wait element and click         //p[text()='${ten_dieu_huong}']
    Switch window to new open tab
    ${current_url}      get current url
    should be equal     ${current_url}    ${link}

Kiểm tra link ảnh slide 1 trong footer trên website giống với link ảnh trong page builder
    [Arguments]    ${link}
    wait until page finish loading
    page should contain element    (//img[@src="${link}"])[last()]