*** Settings ***
Resource           ../../Web/Page_builder/page_builder.robot
Resource           ../../Web/Page_builder/video.robot
Suite Setup        run keyword    Get BearerToken as suite variable    admin
*** Variables ***
${pattern_video_tren_website}                                //div[contains(@data-section-name,"Video") and @data-section-active="true"]
${img_video_tren_website}                                    //div[contains(@id,"section_video")]//img[@style]
*** Test Cases ***
Bật/Tắt pattern Video
    [Tags]    page_builder    video     video_01     retail    hotel    salon    dev    staging    live
    Đi đến page builder
    Click menu Video
    Kiểm tra pattern Video đang bật thì click togger để tắt pattern Video
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    Kiểm tra không có pattern Video hiển thị trên website
    @{windows}                          get window handles
    switch window                       ${windows}[0]
    Tắt popup áp dụng thành công
    Click menu Video
    Kiểm tra pattern Video đang tắt thì click togger để bật pattern Video
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[2]
    Kiểm tra có pattern Video hiển thị trên website
    [Teardown]    close all browsers

Kiểm tra chọn bố cục toàn màn hình
    [Tags]    page_builder    video     video_02     retail    hotel    salon    dev    staging    live
    Đi đến page builder
    Click menu Video
    Kiểm tra pattern Video đang tắt thì click togger để bật pattern Video
    Kiểm tra đã tích chọn bố cục toàn màn hình
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    Kiểm tra website hiển thị Video có bố cục toàn màn hình
    switch window                       ${windows}[0]
    Tắt popup áp dụng thành công
    Click menu Video
    Kiểm tra pattern Video đang tắt thì click togger để bật pattern Video
    Kiểm tra không tích chọn bố cục toàn màn hình
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[2]
    Kiểm tra website hiển thị Video không có bố cục toàn màn hình
    [Teardown]    close all browsers

Thay đổi màu nền Video
    [Tags]    page_builder    video     video_03     retail    hotel    salon    dev    staging    live
    Đi đến page builder
    Click menu Video
    Kiểm tra pattern Video đang tắt thì click togger để bật pattern Video
    Đổi màu nền
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    Kiểm tra hiển thị màu nền mới trên website      ${background_color_pb}
    [Teardown]    close all browsers

Chỉnh sửa tiêu đề, mô tả và thay ảnh đại diện pattern Video
    [Tags]    page_builder    video    video_04     retail    hotel    salon    dev    staging    live
    Đi đến page builder
    Click menu Video
    Kiểm tra pattern Video đang tắt thì click togger để bật pattern Video
    Sửa tiêu đề pattern Video
    Sửa mô tả pattern Video
    Thay ảnh đại diện Video
    Chọn và sử dụng ảnh unsplash 1 trong kho ảnh mẫu
    Lấy link hình ảnh đại diện video trong page builder
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    Kiểm tra hiển thị tiêu đề mới sau khi sửa nội dung tiêu đề Video             ${tieu_de}
    Kiểm tra hiển thị mô tả mới sau khi sửa nội dung mô tả Video                 ${mo_ta}
    Kiểm tra link hình ảnh đại diện vừa thay đổi trong page builder giống với link ảnh đại diện của video trên website    ${link}
    [Teardown]    close all browsers

Thay link video
    [Tags]    page_builder    video    video_05     retail    hotel    salon    dev    staging    live
    Đi đến page builder
    Click menu Video
    Kiểm tra pattern Video đang tắt thì click togger để bật pattern Video
    Thay link video
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    Kiểm tra link video trên website giống với link video vừa thay trong page builder   ${link}
    [Teardown]    close all browsers
*** Keywords ***
Kiểm tra hiển thị tên Video mới
    [Arguments]    ${ten_video}
    wait until page finish loading
    page should contain element    //p[text()="${ten_video}"]

Kiểm tra link hình ảnh đại diện vừa thay đổi trong page builder giống với link ảnh đại diện của video trên website
    [Arguments]     ${link}
    wait until page finish loading
    ${url}     get element attribute       ${img_video_tren_website}       src
    should be equal    ${url}    ${link}

Kiểm tra link video trên website giống với link video vừa thay trong page builder
    [Arguments]    ${link}
    wait until page finish loading
    ${link}    remove string    ${link}    https://youtu.be/
    page should contain element    //iframe[contains(@src,'${link}')]

Kiểm tra hiển thị tiêu đề mới sau khi sửa nội dung tiêu đề Video
    [Arguments]    ${tieu_de}
    wait until page finish loading
    scroll element into view    //div[contains(@id,'section_video')]//p[text()='${tieu_de}']

Kiểm tra hiển thị mô tả mới sau khi sửa nội dung mô tả Video
    [Arguments]    ${mo_ta}
    wait until page finish loading
    scroll element into view    //div[contains(@id,'section_video')]//p[text()='${mo_ta}']

Kiểm tra không có pattern Video hiển thị trên website
    wait until page finish loading
    page should not contain element    ${pattern_video_tren_website}

Kiểm tra có pattern Video hiển thị trên website
    wait until page finish loading
    page should contain element    ${pattern_video_tren_website}

Kiểm tra website hiển thị Video có bố cục toàn màn hình
    wait until page finish loading
    ${value}     Get CSS Property Value       ${img_video_tren_website}       border-radius
    should be equal    ${value}    0px

Kiểm tra website hiển thị Video không có bố cục toàn màn hình
    wait until page finish loading
    ${value}     Get CSS Property Value       ${img_video_tren_website}       border-radius
    should be equal    ${value}    8px

Kiểm tra hiển thị màu nền mới trên website
    [Arguments]    ${mau_nen_trong_pb}
    ${background_video_theme}     Get CSS Property Value       ${pattern_video_tren_website}       background-color
    should be equal    ${background_video_theme}    ${mau_nen_trong_pb}