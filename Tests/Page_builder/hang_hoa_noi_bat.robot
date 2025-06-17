*** Settings ***
Resource           ../../Web/Page_builder/page_builder.robot
Resource           ../../Web/Page_builder/cai_dat_chung.robot
Resource           ../../Web/Page_builder/hang_hoa_noi_bat.robot
Suite Setup        run keyword    Get BearerToken as suite variable    admin


*** Test Cases ***
Thay đổi bố cục hàng hóa nổi bật
    [Tags]    page_builder    pb_hang_hoa_noi_bat    hang_hoa_noi_bat_01    retail    dev    staging    live
    Đi đến page builder
    Click menu hàng hóa nổi bật
    Kiểm tra pattern hàng hóa nổi bật đang tắt thì click togger để bật pattern hàng hóa nổi bật
    Click button thay đổi bố cục hiển thị
    Click chọn danh mục loại 1
    Kiểm tra màn preview hiển thị bố cục danh mục loại 1
    Click chọn danh mục loại 2
    Kiểm tra màn preview hiển thị bố cục danh mục loại 2
    Click chọn danh mục loại 3
    Kiểm tra màn preview hiển thị bố cục danh mục loại 3
    Click chọn danh mục loại 4
    Kiểm tra màn preview hiển thị bố cục danh mục loại 4
    Click chọn danh mục loại 5
    Kiểm tra màn preview hiển thị bố cục danh mục loại 5
    [Teardown]    close all browsers

Thay đổi màu nền hàng hóa nổi bật
    [Tags]    page_builder    pb_hang_hoa_noi_bat    hang_hoa_noi_bat_02    retail     salon     hotel    dev    staging    live    hex
    Đi đến page builder
    Click menu hàng hóa nổi bật
    Kiểm tra pattern hàng hóa nổi bật đang tắt thì click togger để bật pattern hàng hóa nổi bật
    Đổi màu nền
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    Kiểm tra hàng hóa nổi bật hiển thị màu nền mới trên website    ${background_color_pb}
    [Teardown]    close all browsers
*** Keywords ***
Kiểm tra hàng hóa nổi bật hiển thị màu nền mới trên website
    [Arguments]    ${mau_nen_trong_pb}
    ${value}     Get CSS Property Value       ${background_color_hh_noi_bat_theme}       background-color
    should be equal    ${value}    ${mau_nen_trong_pb}

Kiểm tra màn preview hiển thị bố cục danh mục loại 1
    select frame    ${iframe_pb_preview}
    wait until element is visible         ${section_danh_muc_loai_1}
    unselect frame

Kiểm tra màn preview hiển thị bố cục danh mục loại 2
    select frame    ${iframe_pb_preview}
    wait until element is visible         ${section_danh_muc_loai_2}
    unselect frame

Kiểm tra màn preview hiển thị bố cục danh mục loại 3
    select frame    ${iframe_pb_preview}
    wait until element is visible         ${section_danh_muc_loai_3}
    unselect frame

Kiểm tra màn preview hiển thị bố cục danh mục loại 4
    select frame    ${iframe_pb_preview}
    wait until element is visible         ${section_danh_muc_loai_4}
    unselect frame

Kiểm tra màn preview hiển thị bố cục danh mục loại 5
    select frame    ${iframe_pb_preview}
    wait until element is visible         ${section_danh_muc_loai_5}
    unselect frame

*** Variables ***
${section_danh_muc_loai_1}     //div[@data-section-name="FeaturedProduct1"]
${section_danh_muc_loai_2}     //div[@data-section-name="FeaturedProduct2"]
${section_danh_muc_loai_3}     //div[@data-section-name="FeaturedProduct3"]
${section_danh_muc_loai_4}     //div[@data-section-name="FeaturedProduct4"]
${section_danh_muc_loai_5}     //div[@data-section-name="FeaturedProduct5"]
${background_color_hh_noi_bat_theme}    (//div[contains(@data-section-name,'FeaturedProduct')]/div)[last()]