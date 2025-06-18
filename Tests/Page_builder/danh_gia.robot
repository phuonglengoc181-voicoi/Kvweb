*** Settings ***
Resource           ../../Web/Page_builder/page_builder.robot
Resource           ../../Web/Page_builder/danh_gia.robot
Suite Setup        run keyword    Get BearerToken as suite variable    admin
*** Variables ***
${pattern_danh_gia_tren_website}               //div[contains(@data-section-name,"Review") and @data-section-active="true"]
${bo_cuc_danh_gia_1_tren_website}              //*[@data-section-name="Review1"]
${bo_cuc_danh_gia_2_tren_website}              //*[@data-section-name="Review2"]
${bo_cuc_danh_gia_3_tren_website}              //*[@data-section-name="Review3"]
${bo_cuc_danh_gia_4_tren_website}              //*[@data-section-name="Review4"]
${background_danh_gia_tren_website}            //div[contains(@id,"section_review")]
*** Test Cases ***
Bật/Tắt đánh giá
    [Tags]    page_builder    danh_gia     danh_gia_01    retail     salon     hotel    dev    staging    live
    [Documentation]    chờ FE bỏ element hiển thị khi off pattern
    Đi đến page builder
    Click menu đánh giá
    Kiểm tra pattern đánh giá đang bật thì click togger để tắt pattern đánh giá
#    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    Kiểm tra không có pattern đánh giá hiển thị trên website
    @{windows}                          get window handles
    switch window                       ${windows}[0]
    Tắt popup áp dụng thành công
    Click menu đánh giá
    Kiểm tra pattern đánh giá đang tắt thì click togger để bật pattern đánh giá
#    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[2]
    Kiểm tra có pattern đánh giá hiển thị trên website
#    [Teardown]    close all browsers

Thay đổi bố cục pattern đánh giá
    [Documentation]    chờ Nam fix id section_review4
    [Tags]    page_builder    danh_gia     danh_gia_02    retail     salon     hotel    dev    staging    live
    Đi đến page builder
    Click menu đánh giá
    Kiểm tra pattern đánh giá đang tắt thì click togger để bật pattern đánh giá
    Chọn bố cục hiển thị pattern đánh giá là bố cục 1
    Click button back trong phần chọn bố cục
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    Kiểm tra website hiển thị pattern đánh giá có bố cục 1
    switch window                       ${windows}[0]
    Tắt popup áp dụng thành công

    Click menu đánh giá
    Kiểm tra pattern đánh giá đang tắt thì click togger để bật pattern đánh giá
    Chọn bố cục hiển thị pattern đánh giá là bố cục 2
    Click button back trong phần chọn bố cục
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[2]
    Kiểm tra website hiển thị pattern đánh giá có bố cục 2
    switch window                       ${windows}[0]
    Tắt popup áp dụng thành công

    Click menu đánh giá
    Kiểm tra pattern đánh giá đang tắt thì click togger để bật pattern đánh giá
    Chọn bố cục hiển thị pattern đánh giá là bố cục 3
    Click button back trong phần chọn bố cục
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[3]
    Kiểm tra website hiển thị pattern đánh giá có bố cục 3
    switch window                       ${windows}[0]
    Tắt popup áp dụng thành công

    Click menu đánh giá
    Kiểm tra pattern đánh giá đang tắt thì click togger để bật pattern đánh giá
    Chọn bố cục hiển thị pattern đánh giá là bố cục 4
    Click button back trong phần chọn bố cục
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[4]
    Kiểm tra website hiển thị pattern đánh giá có bố cục 4
    [Teardown]    close all browsers

Thay đổi màu nền pattern đánh giá
    [Tags]    page_builder    danh_gia     danh_gia_03    retail     salon     hotel    dev    staging    live    hex    fnb
    Đi đến page builder
    Click menu đánh giá
    Kiểm tra pattern đánh giá đang tắt thì click togger để bật pattern đánh giá
    Chọn bố cục hiển thị pattern đánh giá là bố cục 2
    Click button back trong phần chọn bố cục
    Đổi màu nền
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    Kiểm tra hiển thị màu nền mới trên website      ${background_color_pb}
    [Teardown]    close all browsers

Chỉnh sửa tiêu đề và thay ảnh pattern đánh giá
    [Tags]    page_builder    danh_gia    danh_gia_04    retail     salon     hotel    dev    staging    live
    Đi đến page builder
    Click menu đánh giá
    Kiểm tra pattern đánh giá đang tắt thì click togger để bật pattern đánh giá
    Chọn bố cục hiển thị pattern đánh giá là bố cục 3
    Click button back trong phần chọn bố cục
    Sửa tiêu đề pattern đánh giá
    Thay ảnh 1 pattern đánh giá
    Chọn và sử dụng ảnh unsplash 1 trong kho ảnh mẫu
    Lấy link hình ảnh đánh giá 1 trong page builder
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    Kiểm tra hiển thị tiêu đề mới sau khi sửa nội dung tiêu đề đánh giá               ${tieu_de}
    Kiểm tra tồn tại link hình ảnh trong pattern đánh giá trên website giống với link ảnh trong page builder    ${link}
    [Teardown]    close all browsers

Thêm đánh giá, xóa đánh giá, chỉnh sửa tên khách hàng và văn bản đánh giá
    [Tags]    page_builder    danh_gia    danh_gia_05    retail     salon     hotel    dev    staging    live
    Đi đến page builder
    Click menu đánh giá
    Kiểm tra pattern đánh giá đang tắt thì click togger để bật pattern đánh giá
    Thêm đánh giá
    Xóa đánh giá        ${i}
    reload page
    wait until table finish loading
    Click menu đánh giá
    Kiểm tra pattern đánh giá đang tắt thì click togger để bật pattern đánh giá
    Chỉnh sửa tên khách hàng đánh giá
    Chỉnh sửa văn bản đánh giá
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    Kiểm tra tồn tại tên khách hàng đánh giá mới sau khi sửa tên khách hàng đánh giá    ${ten_khach_hang}
    Kiểm tra tồn tại văn bản đánh giá mới sau khi sửa văn bản đánh giá      ${van_ban}
    [Teardown]    close all browsers
*** Keywords ***
Kiểm tra không có pattern đánh giá hiển thị trên website
    wait until page finish loading
    page should not contain element    ${pattern_danh_gia_tren_website}

Kiểm tra có pattern đánh giá hiển thị trên website
    wait until page finish loading
    page should contain element    ${pattern_danh_gia_tren_website}

Kiểm tra website hiển thị pattern đánh giá có bố cục 1
    wait until page finish loading
    page should contain element    ${bo_cuc_danh_gia_1_tren_website}

Kiểm tra website hiển thị pattern đánh giá có bố cục 2
    wait until page finish loading
    page should contain element    ${bo_cuc_danh_gia_2_tren_website}

Kiểm tra website hiển thị pattern đánh giá có bố cục 3
    wait until page finish loading
    page should contain element    ${bo_cuc_danh_gia_3_tren_website}

Kiểm tra website hiển thị pattern đánh giá có bố cục 4
    wait until page finish loading
    page should contain element    ${bo_cuc_danh_gia_4_tren_website}

Kiểm tra hiển thị màu nền mới trên website
    [Arguments]    ${mau_nen_trong_pb}
    ${background_danh_gia_theme}     Get CSS Property Value       ${background_danh_gia_tren_website}       background
    ${mau_nen_trong_pb}    remove string    ${mau_nen_trong_pb}    rgba  rgb    (    )
    ${background_danh_gia_theme}      remove string    ${background_danh_gia_theme}     rgba    rgb    (    ) none repeat scroll 0% 0% / auto padding-box border-box
    should contain      ${mau_nen_trong_pb}     ${background_danh_gia_theme}

Kiểm tra hiển thị tiêu đề mới sau khi sửa nội dung tiêu đề đánh giá
    [Arguments]    ${tieu_de}
    scroll element into view    //div[contains(@id,'section_review')]//p[text()='${tieu_de}']

Kiểm tra tồn tại link hình ảnh trong pattern đánh giá trên website giống với link ảnh trong page builder
    [Arguments]    ${link}
    wait until page finish loading
    page should contain element    (//*[@src='${link}'])[last()]

Kiểm tra tồn tại tên khách hàng đánh giá mới sau khi sửa tên khách hàng đánh giá
    [Arguments]       ${ten_khach_hang}
    wait until page finish loading
    page should contain element    (//p[text()='${ten_khach_hang}'])[last()]

Kiểm tra tồn tại văn bản đánh giá mới sau khi sửa văn bản đánh giá
    [Arguments]    ${van_ban}
    wait until page finish loading
    page should contain element    //p[contains(text(),'${van_ban}')][last()]
