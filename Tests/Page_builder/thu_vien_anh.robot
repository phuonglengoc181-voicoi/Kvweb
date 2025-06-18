*** Settings ***
Resource           ../../Web/Page_builder/page_builder.robot
Resource           ../../Web/Page_builder/thu_vien_anh.robot
Suite Setup        run keyword    Get BearerToken as suite variable    admin
*** Variables ***
${pattern_thu_vien_anh_tren_website}               //div[contains(@id,"section_imagegallery")]
${thu_vien_anh_bo_cuc_gach}                        //*[@id="section_imagegallery1"]
${thu_vien_anh_bo_cuc_luoi}                        //*[@id="section_imagegallery2"]
${thu_vien_anh_bo_cuc_truot}                       //*[@id="section_imagegallery3"]
${thu_vien_anh_bo_cuc_kieu_4}                      //*[@id="section_imagegallery4"]
${background_thu_vien_anh}                         //p[text()='THƯ VIỆN ẢNH']/parent::div/following-sibling::div
${tieu_de_thu_vien_anh_theme}                      //div[contains(@id,'section_imagegallery')]//p[contains(@texttype,'text28')]
${mo_ta_thu_vien_anh_theme}                        //div[contains(@id,'section_imagegallery')]//p[contains(@texttype,'text16')]
${anh_1_thu_vien_anh_theme}                        //*[@alt="image_gallery 1"]
*** Test Cases ***
Bật/Tắt Thư viện ảnh
#    [Tags]    page_builder    thu_vien_anh     thu_vien_anh_01    retail     salon     hotel    dev    staging    live
    [Documentation]    chờ FE bỏ element hiển thị khi off pattern
    Đi đến page builder
    Click menu thư viện ảnh
    Kiểm tra pattern thư viện ảnh đang bật thì click togger để tắt pattern thư viện ảnh
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    Kiểm tra không có pattern thư viện ảnh hiển thị trên website
    @{windows}                          get window handles
    switch window                       ${windows}[0]
    Tắt popup áp dụng thành công
    Click menu thư viện ảnh
    Kiểm tra pattern thư viện ảnh đang tắt thì click togger để bật pattern thư viện ảnh
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[2]
    Kiểm tra có pattern thư viện ảnh hiển thị trên website
    [Teardown]    close all browsers

Thay đổi bố cục thư viện ảnh
    [Tags]    page_builder    thu_vien_anh     thu_vien_anh_02    retail     salon     hotel    dev    staging    live
    Đi đến page builder
    Click menu thư viện ảnh
    Kiểm tra pattern thư viện ảnh đang tắt thì click togger để bật pattern thư viện ảnh
    Chọn bố cục hiển thị là bố cục gạch
    Click button back trong phần chọn bố cục
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    Kiểm tra website hiển thị thư viện ảnh có bố cục gạch
    switch window                       ${windows}[0]
    Tắt popup áp dụng thành công

    Click menu thư viện ảnh
    Chọn bố cục hiển thị là bố cục lưới
    Click button back trong phần chọn bố cục
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[2]
    Kiểm tra website hiển thị thư viện ảnh có bố cục lưới
    switch window                       ${windows}[0]
    Tắt popup áp dụng thành công

    Click menu thư viện ảnh
    Chọn bố cục hiển thị là bố cục trượt
    Click button back trong phần chọn bố cục
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[3]
    Kiểm tra website hiển thị thư viện ảnh có bố cục trượt
    switch window                       ${windows}[0]
    Tắt popup áp dụng thành công

    Click menu thư viện ảnh
    Chọn bố cục hiển thị là bố cục thư viện ảnh kiểu 4
    Click button back trong phần chọn bố cục
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[4]
    Kiểm tra website hiển thị thư viện ảnh có bố cục kiểu 4
    [Teardown]    close all browsers

Thay đổi màu nền thư viện ảnh
    [Tags]    page_builder    thu_vien_anh     thu_vien_anh_03    retail     salon     hotel    dev    staging    live    hex    fnb
    Đi đến page builder
    Click menu thư viện ảnh
    Kiểm tra pattern thư viện ảnh đang tắt thì click togger để bật pattern thư viện ảnh
    Chọn bố cục hiển thị là bố cục lưới
    Click button back trong phần chọn bố cục
    Click button Màu
    Đổi màu nền
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    Kiểm tra hiển thị màu nền mới trên website      ${background_color_pb}
    [Teardown]    close all browsers

Chỉnh sửa tiêu đề, mô tả và thay ảnh pattern thư viện ảnh
    [Tags]    page_builder    thu_vien_anh    thu_vien_anh_04    retail     salon     hotel    dev    staging    live
    Đi đến page builder
    Click menu thư viện ảnh
    Kiểm tra pattern thư viện ảnh đang tắt thì click togger để bật pattern thư viện ảnh
    Sửa tiêu đề pattern thư viện ảnh
    Sửa mô tả pattern thư viện ảnh
    Thay ảnh 1 pattern thư viện ảnh
    Chọn và sử dụng ảnh unsplash 1 trong kho ảnh mẫu
    Lấy link hình ảnh introduction 1 trong page builder
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    Kiểm tra hiển thị tiêu đề mới sau khi sửa nội dung tiêu đề thư viện ảnh             ${tieu_de}
    Kiểm tra hiển thị mô tả mới sau khi sửa nội dung mô tả thư viện ảnh                 ${mo_ta}
    Kiểm tra link hình ảnh 1 trong thư viện ảnh trên website giống với link ảnh trong page builder    ${link}
    [Teardown]    close all browsers

*** Keywords ***
Kiểm tra link hình ảnh 1 trong thư viện ảnh trên website giống với link ảnh trong page builder
    [Arguments]    ${link}
    ${link_anh}    get element attribute          ${anh_1_thu_vien_anh_theme}     src
    should contain    ${link_anh}     ${link}

Kiểm tra hiển thị tiêu đề mới sau khi sửa nội dung tiêu đề thư viện ảnh
    [Arguments]    ${tieu_de}
    scroll element into view    //div[contains(@id,'section_imagegallery')]//p[text()='${tieu_de}']

Kiểm tra hiển thị mô tả mới sau khi sửa nội dung mô tả thư viện ảnh
    [Arguments]    ${mo_ta}
    scroll element into view    //div[contains(@id,'section_imagegallery')]//p[text()='${mo_ta}']

Kiểm tra không có pattern thư viện ảnh hiển thị trên website
    wait until page finish loading
    page should not contain element    ${pattern_thu_vien_anh_tren_website}

Kiểm tra có pattern thư viện ảnh hiển thị trên website
    wait until page finish loading
    page should contain element    ${pattern_thu_vien_anh_tren_website}

Kiểm tra website hiển thị thư viện ảnh có bố cục gạch
    wait until page finish loading
    page should contain element    ${thu_vien_anh_bo_cuc_gach}

Kiểm tra website hiển thị thư viện ảnh có bố cục lưới
    wait until page finish loading
    page should contain element    ${thu_vien_anh_bo_cuc_luoi}

Kiểm tra website hiển thị thư viện ảnh có bố cục trượt
    wait until page finish loading
    page should contain element    ${thu_vien_anh_bo_cuc_truot}

Kiểm tra website hiển thị thư viện ảnh có bố cục kiểu 4
    wait until page finish loading
    page should contain element    ${thu_vien_anh_bo_cuc_kieu_4}

Kiểm tra hiển thị màu nền mới trên website
    [Arguments]    ${mau_nen_trong_pb}
    ${background_thu_vien_anh_theme}     Get CSS Property Value       ${background_thu_vien_anh}       background-color
    should be equal    ${background_thu_vien_anh_theme}    ${mau_nen_trong_pb}