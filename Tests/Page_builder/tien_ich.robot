*** Settings ***
Resource           ../../Web/Page_builder/page_builder.robot
Resource           ../../Web/Page_builder/tien_ich.robot
Suite Setup        run keyword    Get BearerToken as suite variable    admin
*** Variables ***
${pattern_tien_ich_tren_website}                            //div[contains(@id,"section_groupservice")]
${pattern_tien_ich_bo_cuc_tron_tren_website}                //div[@id="section_groupservice1"]
${pattern_tien_ich_bo_cuc_bau_duc_tren_website}             //div[@id="section_groupservice2"]
${pattern_tien_ich_bo_cuc_chu_nhat_tren_website}            //div[@id="section_groupservice3"]
${background_tien_ich_tren_website}                         (//div[contains(@id,"section_groupservice")]/div)[last()]

*** Test Cases ***
Bật/Tắt pattern Tiện ích
    [Documentation]    đợi fe ẩn pattern trên theme
#    [Tags]    page_builder    tien_ich     tien_ich_01         hotel    dev    staging    live
    Đi đến page builder
    Click menu Tiện ích
    Kiểm tra pattern Tiện ích đang bật thì click togger để tắt pattern Tiện ích
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    Kiểm tra không có pattern Tiện ích hiển thị trên website
    @{windows}                          get window handles
    switch window                       ${windows}[0]
    Tắt popup áp dụng thành công
    Click menu Tiện ích
    Kiểm tra pattern Tiện ích đang tắt thì click togger để bật pattern Tiện ích
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[2]
    Kiểm tra có pattern Tiện ích hiển thị trên website
    [Teardown]    close all browsers

Thay đổi bố cục Tiện ích
    [Tags]    page_builder    tien_ich     tien_ich_02         hotel    dev    staging    live
    Đi đến page builder
    Click menu Tiện ích
    Kiểm tra pattern Tiện ích đang tắt thì click togger để bật pattern Tiện ích
    Chọn bố cục hiển thị là bố cục tròn
    Click button back trong phần chọn bố cục
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    Kiểm tra website hiển thị Tiện ích có bố cục tròn
    switch window                       ${windows}[0]
    Tắt popup áp dụng thành công

    Click menu Tiện ích
    Chọn bố cục hiển thị là bố cục bầu dục
    Click button back trong phần chọn bố cục
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[2]
    Kiểm tra website hiển thị Tiện ích có bố cục bầu dục
    switch window                       ${windows}[0]
    Tắt popup áp dụng thành công

    Click menu Tiện ích
    Chọn bố cục hiển thị là bố cục chữ nhật
    Click button back trong phần chọn bố cục
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[3]
    Kiểm tra website hiển thị Tiện ích có bố cục chữ nhật
    [Teardown]    close all browsers

Thay đổi màu nền Tiện ích
    [Tags]    page_builder    tien_ich     tien_ich_03       hotel    dev    staging    live
    Đi đến page builder
    Click menu Tiện ích
    Kiểm tra pattern Tiện ích đang tắt thì click togger để bật pattern Tiện ích
    Đổi màu nền
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    Kiểm tra hiển thị màu nền mới trên website      ${background_color_pb}
    [Teardown]    close all browsers

Thay tên và ảnh tiện ích
    [Tags]    page_builder    tien_ich     tien_ich_04       hotel    dev    staging    live
    Đi đến page builder
    Click menu Tiện ích
    Kiểm tra pattern Tiện ích đang tắt thì click togger để bật pattern Tiện ích
    Thay đổi tên tiện ích      1
    Thay ảnh tiện ích          1
    Chọn và sử dụng ảnh unsplash 1 trong kho ảnh mẫu
    Lấy link hình ảnh group service trong page builder        1
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    Kiểm tra hiển thị tên tiện ích mới         ${ten_tien_ich}
    Kiểm tra link hình ảnh tiện ích vừa thay đổi trong page builder giống với link ảnh trên website     1     ${link}
    [Teardown]    close all browsers

Thêm tiện ích và xóa tiện ích
    [Tags]    page_builder    tien_ich     tien_ich_05       hotel    dev    staging    live
    Đi đến page builder
    Click menu Tiện ích
    Kiểm tra pattern Tiện ích đang tắt thì click togger để bật pattern Tiện ích
    Thêm tiện ích
    Xóa tiện ích     ${i}
    [Teardown]    close all browsers

Chỉnh sửa tiêu đề, mô tả pattern Tiện ích
    [Tags]    page_builder    tien_ich    tien_ich_06        hotel    dev    staging    live
    Đi đến page builder
    Click menu Tiện ích
    Kiểm tra pattern Tiện ích đang tắt thì click togger để bật pattern Tiện ích
    Sửa tiêu đề pattern Tiện ích
    Sửa mô tả pattern Tiện ích
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    Kiểm tra hiển thị tiêu đề mới sau khi sửa nội dung tiêu đề Tiện ích             ${tieu_de}
    Kiểm tra hiển thị mô tả mới sau khi sửa nội dung mô tả Tiện ích                 ${mo_ta}
    [Teardown]    close all browsers

*** Keywords ***
Kiểm tra hiển thị tên tiện ích mới
    [Arguments]    ${ten_tien_ich}
    wait until page finish loading
    page should contain element    //*[text()="${ten_tien_ich}"]

Kiểm tra link hình ảnh tiện ích vừa thay đổi trong page builder giống với link ảnh trên website
    [Arguments]     ${stt_tien_ich}    ${link}
    wait until page finish loading
    ${url}     Get CSS Property Value       //div[contains(@id,"section_groupservice")]//div[@class="swiper-wrapper"]/div[${stt_tien_ich}]/div       background
    should contain    ${url}    ${link}

Kiểm tra hiển thị tiêu đề mới sau khi sửa nội dung tiêu đề Tiện ích
    [Arguments]    ${tieu_de}
    wait until page finish loading
    scroll element into view    //div[contains(@id,'section_groupservice')]//*[text()='${tieu_de}']

Kiểm tra hiển thị mô tả mới sau khi sửa nội dung mô tả Tiện ích
    [Arguments]    ${mo_ta}
    wait until page finish loading
    scroll element into view    //div[contains(@id,'section_groupservice')]//*[text()='${mo_ta}']

Kiểm tra không có pattern Tiện ích hiển thị trên website
    wait until page finish loading
    page should not contain element    ${pattern_tien_ich_tren_website}

Kiểm tra có pattern Tiện ích hiển thị trên website
    wait until page finish loading
    page should contain element    ${pattern_tien_ich_tren_website}

Kiểm tra website hiển thị Tiện ích có bố cục tròn
    wait until page finish loading
    page should contain element    ${pattern_tien_ich_bo_cuc_tron_tren_website}

Kiểm tra website hiển thị Tiện ích có bố cục bầu dục
    wait until page finish loading
    page should contain element    ${pattern_tien_ich_bo_cuc_bau_duc_tren_website}

Kiểm tra website hiển thị Tiện ích có bố cục chữ nhật
    wait until page finish loading
    page should contain element    ${pattern_tien_ich_bo_cuc_chu_nhat_tren_website}

Kiểm tra hiển thị màu nền mới trên website
    [Arguments]    ${mau_nen_trong_pb}
    ${background_tien_ich_theme}     Get CSS Property Value       ${background_tien_ich_tren_website}       background-color
    should be equal    ${background_tien_ich_theme}    ${mau_nen_trong_pb}