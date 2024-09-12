*** Settings ***
Resource           ../../Web/Page_builder/page_builder.robot
Resource           ../../Web/Page_builder/bai_viet.robot
Suite Setup        run keyword    Get BearerToken as suite variable    admin
*** Variables ***
${bo_cuc_bai_viet_kieu_1_pb}                           //*[text()='Bài viết kiểu 1']
${bo_cuc_bai_viet_kieu_2_pb}                           //*[text()='Bài viết kiểu 2']
${bo_cuc_bai_viet_kieu_3_pb}                           //*[text()='Bài viết kiểu 3']
${bo_cuc_bai_viet_kieu_4_pb}                           //*[text()='Bài viết kiểu 4']
${bo_cuc_bai_viet_kieu_1_tren_website}                 //*[@id="section_blogpost1"]
${bo_cuc_bai_viet_kieu_2_tren_website}                 //*[@id="section_blogpost2"]
${bo_cuc_bai_viet_kieu_3_tren_website}                 //*[@id="section_blogpost3"]
${bo_cuc_bai_viet_kieu_4_tren_website}                 //*[@id="section_blogpost4"]
${background_bai_viet_tren_website}                    //div[contains(@id,"section_blogpost")]
${title_cho_phep_thiet_lap_bai_viet_tren_website}      //p[text()='Cho phép thiết lập Bài viết hiển thị trên website']
*** Test Cases ***
Thay đổi bố cục bài viết
#    [Tags]    page_builder    bai_viet     bai_viet_01    retail     salon     hotel    dev    staging    live
    [Documentation]    chờ FE update id theo section trên theme
    Đi đến page builder
    Click menu bài viết
    Chọn kiểu bố cục hiển thị pattern bài viết                                     ${bo_cuc_bai_viet_kieu_1_pb}
    Click button back trong phần chọn bố cục
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    Kiểm tra website hiển thị pattern bài viết có bố cục đã chọn ở page builder    ${bo_cuc_bai_viet_kieu_1_tren_website}
    switch window                       ${windows}[0]
    Tắt popup áp dụng thành công

    Click menu bài viết
    Chọn kiểu bố cục hiển thị pattern bài viết                                     ${bo_cuc_bai_viet_kieu_2_pb}
    Click button back trong phần chọn bố cục
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[2]
    Kiểm tra website hiển thị pattern bài viết có bố cục đã chọn ở page builder    ${bo_cuc_bai_viet_kieu_2_tren_website}
    switch window                       ${windows}[0]
    Tắt popup áp dụng thành công

    Click menu bài viết
    Chọn kiểu bố cục hiển thị pattern bài viết                                     ${bo_cuc_bai_viet_kieu_3_pb}
    Click button back trong phần chọn bố cục
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[3]
    Kiểm tra website hiển thị pattern bài viết có bố cục đã chọn ở page builder    ${bo_cuc_bai_viet_kieu_3_tren_website}
    switch window                       ${windows}[0]
    Tắt popup áp dụng thành công

    Click menu bài viết
    Chọn kiểu bố cục hiển thị pattern bài viết                                     ${bo_cuc_bai_viet_kieu_4_pb}
    Click button back trong phần chọn bố cục
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[4]
    Kiểm tra website hiển thị pattern bài viết có bố cục đã chọn ở page builder    ${bo_cuc_bai_viet_kieu_4_tren_website}
    [Teardown]    close all browsers

Thay đổi màu nền pattern bài viết
    [Tags]    page_builder    bai_viet     bai_viet_02    retail     salon     hotel    dev    staging    live
    Đi đến page builder
    Click menu bài viết
    Đổi màu nền
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    Kiểm tra hiển thị màu nền mới trên website      ${background_color_pb}
    [Teardown]    close all browsers

Chỉnh sửa tiêu đề pattern bài viết
    [Tags]    page_builder    bai_viet     bai_viet_03    retail     salon     hotel    dev    staging    live
    Đi đến page builder
    Click menu bài viết
    Sửa tiêu đề pattern bài viết
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    Kiểm tra hiển thị tiêu đề mới sau khi sửa nội dung tiêu đề bài viết     ${tieu_de}
    [Teardown]    close all browsers

Kiểm tra button Quản lý danh sách bài viết
    [Tags]    page_builder    bai_viet     bai_viet_04    retail     salon     hotel    dev    staging    live
    Đi đến page builder
    Click menu bài viết
    Kiểm tra có hiển thị title chú thích hiển thị bài viết
    Click button 'quản lý danh sách bài viết'
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    Kiểm tra button 'quản lý danh sách bài viết' có hoạt động
    [Teardown]    close all browsers

*** Keywords ***
Kiểm tra website hiển thị pattern bài viết có bố cục đã chọn ở page builder
    [Arguments]    ${pattern_bai_viet_tren_theme}
    wait until page finish loading
    page should contain element    ${pattern_bai_viet_tren_theme}

Kiểm tra hiển thị màu nền mới trên website
    [Arguments]    ${mau_nen_trong_pb}
    ${background_bai_viet_theme}     Get CSS Property Value       ${background_bai_viet_tren_website}       background
    ${mau_nen_trong_pb}    remove string    ${mau_nen_trong_pb}    rgba  rgb    (    )
    ${background_bai_viet_theme}      remove string    ${background_bai_viet_theme}     rgba    rgb    (    ) none repeat scroll 0% 0% / auto padding-box border-box
    should contain      ${mau_nen_trong_pb}     ${background_bai_viet_theme}

Kiểm tra hiển thị tiêu đề mới sau khi sửa nội dung tiêu đề bài viết
    [Arguments]    ${tieu_de}
    scroll element into view    //div[contains(@id,'section_blogpost')]//p[text()='${tieu_de}']

Kiểm tra button 'quản lý danh sách bài viết' có hoạt động
    page should contain element     ${title_cho_phep_thiet_lap_bai_viet_tren_website}
    ${current_url}    get current url
    should be equal     ${current_url}     https://admin.kiotvietweb.vn/retail/admin-merchant/blogs