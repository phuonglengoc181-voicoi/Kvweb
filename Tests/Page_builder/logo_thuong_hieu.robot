*** Settings ***
Resource           ../../Web/Page_builder/page_builder.robot
#Resource           ../../Web/Page_builder/cai_dat_chung.robot
Resource           ../../Web/Page_builder/logo_thuong_hieu.robot
Suite Setup        run keyword    Get BearerToken as suite variable    admin
*** Variables ***
${pattern_logo_thuong_hieu_tren_website}               //div[contains(@id,"section-banner-brand")]
${background_banner_phu}                               //p[text()='THƯƠNG HIỆU']/parent::div/following-sibling::div/div
${anh_logo_1_tren_website}                             (//div[contains(@id,"section-banner-brand")]//img)[1]


*** Test Cases ***
Bật/Tắt logo thương hiệu
#    [Tags]    page_builder    logo_thuong_hieu     logo_thuong_hieu_01    retail    dev    staging    live
    [Documentation]    chờ FE bỏ element hiển thị khi off pattern
    Đi đến page builder
    Click menu logo thương hiệu
    Kiểm tra logo thương hiệu đang bật thì click togger để tắt logo thương hiệu
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    Kiểm tra không có logo thương hiệu hiển thị trên website
    @{windows}                          get window handles
    switch window                       ${windows}[0]
    Tắt popup áp dụng thành công
    Click menu banner phụ
    Kiểm tra logo thương hiệu đang tắt thì click togger để bật logo thương hiệu
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[2]
    Kiểm tra có logo thương hiệu hiển thị trên website
    [Teardown]    close all browsers

Thay đổi màu nền logo thương hiệu
    [Tags]    page_builder    logo_thuong_hieu     logo_thuong_hieu_02    retail    dev    staging    live
    Đi đến page builder
    Click menu logo thương hiệu
    Kiểm tra logo thương hiệu đang tắt thì click togger để bật logo thương hiệu
    Đổi màu nền logo thương hiệu
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    Kiểm tra hiển thị màu nền mới trên website      ${background_color_banner_brand_pb}
    [Teardown]    close all browsers

Thay ảnh logo thương hiệu
    [Tags]    page_builder    logo_thuong_hieu     logo_thuong_hieu_03    retail    dev    staging    live
    Đi đến page builder
    Click menu logo thương hiệu
    Kiểm tra logo thương hiệu đang tắt thì click togger để bật logo thương hiệu
    Thay ảnh 1 logo thương hiệu
    Chọn và sử dụng ảnh unsplash 1 trong kho ảnh mẫu
    Lấy link hình ảnh 1 của pattern logo thương hiệu trong page builder
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    Kiểm tra link hình ảnh 1 của logo thương hiệu trên website giống với link ảnh trong page builder    ${link}
    [Teardown]    close all browsers


*** Keywords ***
Kiểm tra không có logo thương hiệu hiển thị trên website
    wait until page finish loading
    page should not contain element    ${pattern_logo_thuong_hieu_tren_website}

Kiểm tra có logo thương hiệu hiển thị trên website
    wait until page finish loading
    page should contain element    ${pattern_logo_thuong_hieu_tren_website}

Kiểm tra hiển thị màu nền mới trên website
    [Arguments]    ${mau_nen_trong_pb}
    ${background_banner_phu_theme}     Get CSS Property Value       ${background_banner_phu}       background-color
    should be equal    ${background_banner_phu_theme}    ${mau_nen_trong_pb}

Kiểm tra link hình ảnh 1 của logo thương hiệu trên website giống với link ảnh trong page builder
    [Arguments]    ${link}
    ${link_anh}    get element attribute          ${anh_logo_1_tren_website}     src
    should contain    ${link_anh}     ${link}