*** Settings ***
Resource           ../../Web/Page_builder/page_builder.robot
#Resource           ../../Web/Page_builder/cai_dat_chung.robot
Resource           ../../Web/Page_builder/banner_phu.robot
Suite Setup        run keyword    Get BearerToken as suite variable    admin
*** Variables ***
${anh_banner_phu_1_theme}                    //*[@alt="Banner phụ 1"]
${banner_phu_1_theme_on}                          //*[@data-section-name="BannerExtra1" and @data-section-active="true"]
${banner_phu_2_theme_on}                          //*[@data-section-name="BannerExtra2" and @data-section-active="true"]
${banner_phu_3_theme_on}                          //*[@data-section-name="BannerExtra3" and @data-section-active="true"]
${banner_phu_4_theme_on}                          //*[@data-section-name="BannerExtra4" and @data-section-active="true"]
${background_banner_phu}                     //p[text()='BANNER PHỤ']/parent::div/following-sibling::div/div
${banner_phu_theme_on}                      //*[contains(@data-section-name,"BannerExtra") and @data-section-active="true"]
*** Test Cases ***
Bật/Tắt banner top
    [Tags]    page_builder    banner_phu     banner_phu_01    retail     salon     hotel    dev    staging    live
    Đi đến page builder
    Click menu banner phụ
    Kiểm tra banner phụ đang bật thì click togger để tắt banner phụ
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    Kiểm tra không có banner phụ hiển thị trên website
    @{windows}                          get window handles
    switch window                       ${windows}[0]
    Tắt popup áp dụng thành công
    Click menu banner phụ
    Kiểm tra banner phụ đang tắt thì click togger để bật banner phụ
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[2]
    Kiểm tra có banner phụ hiển thị trên website
    [Teardown]    close all browsers

Thay đổi bố cục banner phụ
    [Tags]    page_builder    banner_phu     banner_phu_02    retail     salon     hotel    dev    staging    live
    Đi đến page builder
    Click menu banner phụ
    Kiểm tra banner phụ đang tắt thì click togger để bật banner phụ
    Chọn bố cục hiển thị là banner phụ kiểu 1
#    Click button back trong phần chọn bố cục
#    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    Kiểm tra hiển thị banner phụ kiểu 1 trên website
    switch window                       ${windows}[0]
    Tắt popup áp dụng thành công
    Click menu banner phụ
    Kiểm tra banner phụ đang tắt thì click togger để bật banner phụ
    Chọn bố cục hiển thị là banner phụ kiểu 2
#    Click button back trong phần chọn bố cục
#    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[2]
    Kiểm tra hiển thị banner phụ kiểu 2 trên website
    switch window                       ${windows}[0]
    Tắt popup áp dụng thành công
    Click menu banner phụ
    Kiểm tra banner phụ đang tắt thì click togger để bật banner phụ
    Chọn bố cục hiển thị là banner phụ kiểu 3
#    Click button back trong phần chọn bố cục
#    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[3]
    Kiểm tra hiển thị banner phụ kiểu 3 trên website

    switch window                       ${windows}[0]
    Tắt popup áp dụng thành công
    Click menu banner phụ
    Kiểm tra banner phụ đang tắt thì click togger để bật banner phụ
    Chọn bố cục hiển thị là banner phụ kiểu 4
#    Click button back trong phần chọn bố cục
#    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[4]
    Kiểm tra hiển thị banner phụ kiểu 4 trên website
    [Teardown]    close all browsers

Thay đổi màu nền banner phụ
    [Tags]    page_builder    banner_phu     banner_phu_03    retail     salon     hotel    dev    staging    live
    Đi đến page builder
    Click menu banner phụ
    Kiểm tra banner phụ đang tắt thì click togger để bật banner phụ
    Chọn bố cục hiển thị là banner phụ kiểu 1
    Click button back chọn bố cục
    Đổi màu nền
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    Kiểm tra hiển thị màu nền mới trên website      ${background_color_pb}
    [Teardown]    close all browsers

Thay ảnh banner phụ
    [Tags]    page_builder    banner_phu     banner_phu_04    retail     salon     hotel    dev    staging    live
    Đi đến page builder
    Click menu banner phụ
    Kiểm tra banner phụ đang tắt thì click togger để bật banner phụ
    Chọn bố cục hiển thị là banner phụ kiểu 1
    Click button back chọn bố cục
    Thay ảnh banner phụ
    Chọn và sử dụng ảnh unsplash 1 trong kho ảnh mẫu
    Lấy link hình ảnh banner phụ 1 trong page builder
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    Kiểm tra link hình ảnh banner phụ trên website giống với link ảnh trong page builder    ${link}
    [Teardown]    close all browsers

*** Keywords ***
Kiểm tra không có banner phụ hiển thị trên website
    wait until page finish loading
    page should not contain element    ${banner_phu_theme_on}

Kiểm tra có banner phụ hiển thị trên website
    wait until page finish loading
    page should contain element    ${banner_phu_theme_on}

Kiểm tra hiển thị banner phụ kiểu 1 trên website
    wait until page finish loading
    page should contain element    ${banner_phu_1_theme_on}

Kiểm tra hiển thị banner phụ kiểu 2 trên website
    wait until page finish loading
    page should contain element    ${banner_phu_2_theme_on}

Kiểm tra hiển thị banner phụ kiểu 3 trên website
    wait until page finish loading
    page should contain element    ${banner_phu_3_theme_on}

Kiểm tra hiển thị banner phụ kiểu 4 trên website
    wait until page finish loading
    page should contain element    ${banner_phu_4_theme_on}

Kiểm tra hiển thị màu nền mới trên website
    [Arguments]    ${mau_nen_trong_pb}
    ${background_banner_phu_theme}     Get CSS Property Value       ${background_banner_phu}       background-color
    should be equal    ${background_banner_phu_theme}    ${mau_nen_trong_pb}

Kiểm tra link hình ảnh banner phụ trên website giống với link ảnh trong page builder
    [Arguments]    ${link}
    scroll element into view    ${anh_banner_phu_1_theme}
    ${link_anh}    get element attribute          ${anh_banner_phu_1_theme}     src
    should contain    ${link_anh}     ${link}
