*** Settings ***
Resource           ../../Web/Page_builder/page_builder.robot
Resource           ../../Web/Page_builder/hang_phong_va_phong.robot
Suite Setup        run keyword    Get BearerToken as suite variable    admin
*** Variables ***
${pattern_hang_phong_va_phong_tren_website}                 //div[contains(@data-section-name,"OutstandingService") and @data-section-active="true"]
${pattern_hang_phong_va_phong_bo_cuc_gach}                  //*[@data-section-name="OutstandingService1" and @data-section-active="true"]
${pattern_hang_phong_va_phong_bo_cuc_kem_anh}               //*[@data-section-name="OutstandingService2" and @data-section-active="true"]
${pattern_hang_phong_va_phong_bo_cuc_truot}                 //*[@data-section-name="OutstandingService3" and @data-section-active="true"]
${pattern_hang_phong_va_phong_bo_cuc_zigzag}                //*[@data-section-name="OutstandingService4" and @data-section-active="true"]
${background_hang_phong_va_phong_tren_website}              (//div[contains(@id,"section_outstandingservice")]/div)[last()]
${poster_theme}                                             (//div[contains(@id,"section_outstandingservice")]//div[contains(@class,'MuiGrid-container')]/div/div)[1]/div

*** Test Cases ***
Bật/Tắt pattern Hạng phòng và phòng
    [Tags]    page_builder    hang_phong_va_phong     hang_phong_va_phong_01         hotel    dev    staging    live
    Đi đến page builder
    Click menu Hạng phòng và phòng
    Kiểm tra pattern Hạng phòng và phòng đang bật thì click togger để tắt pattern Hạng phòng và phòng
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    Kiểm tra không có pattern Hạng phòng và phòng hiển thị trên website
    @{windows}                          get window handles
    switch window                       ${windows}[0]
    Tắt popup áp dụng thành công
    Click menu Hạng phòng và phòng
    Kiểm tra pattern Hạng phòng và phòng đang tắt thì click togger để bật pattern Hạng phòng và phòng
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[2]
    Kiểm tra có pattern Hạng phòng và phòng hiển thị trên website
    [Teardown]    close all browsers

Thay đổi bố cục Hạng phòng và phòng
    [Tags]    page_builder    hang_phong_va_phong     hang_phong_va_phong_02         hotel    dev    staging    live
    Đi đến page builder
    Click menu Hạng phòng và phòng
    Kiểm tra pattern Hạng phòng và phòng đang tắt thì click togger để bật pattern Hạng phòng và phòng
    Chọn bố cục hiển thị là bố cục gạch
    Click button back trong phần chọn bố cục
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    Kiểm tra website hiển thị Hạng phòng và phòng có bố cục gạch
    switch window                       ${windows}[0]
    Tắt popup áp dụng thành công

    Click menu Hạng phòng và phòng
    Chọn bố cục hiển thị là bố cục kèm ảnh
    Click button back trong phần chọn bố cục
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[2]
    Kiểm tra website hiển thị Hạng phòng và phòng có bố cục kèm ảnh
    switch window                       ${windows}[0]
    Tắt popup áp dụng thành công

    Click menu Hạng phòng và phòng
    Chọn bố cục hiển thị là bố cục trượt
    Click button back trong phần chọn bố cục
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[3]
    Kiểm tra website hiển thị Hạng phòng và phòng có bố cục trượt
    switch window                       ${windows}[0]
    Tắt popup áp dụng thành công

    Click menu Hạng phòng và phòng
    Chọn bố cục hiển thị là bố cục zigzag
    Click button back trong phần chọn bố cục
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[4]
    Kiểm tra website hiển thị Hạng phòng và phòng có bố cục zigzag
    [Teardown]    close all browsers

Thay đổi màu nền Hạng phòng và phòng
    [Tags]    page_builder    hang_phong_va_phong     hang_phong_va_phong_03       hotel    dev    staging    live
    Đi đến page builder
    Click menu Hạng phòng và phòng
    Kiểm tra pattern Hạng phòng và phòng đang tắt thì click togger để bật pattern Hạng phòng và phòng
    Đổi màu nền
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    Kiểm tra hiển thị màu nền mới trên website      ${background_color_pb}
    [Teardown]    close all browsers

Thay tên, ảnh và giá phòng
    [Tags]    page_builder    hang_phong_va_phong     hang_phong_va_phong_04       hotel    dev    staging    live
    Đi đến page builder
    Click menu Hạng phòng và phòng
    Kiểm tra pattern Hạng phòng và phòng đang tắt thì click togger để bật pattern Hạng phòng và phòng
    Thay đổi tên phòng      1
    Thay đổi giá phòng      1
    Thay ảnh phòng          1
    Chọn và sử dụng ảnh unsplash 1 trong kho ảnh mẫu
    Lấy link hình ảnh Outstanding service trong page builder        1
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    Kiểm tra hiển thị tên phòng mới         ${ten_phong}
    Kiểm tra hiển thị giá phòng mới         ${gia_phong}
    Kiểm tra link hình ảnh phòng vừa thay đổi trong page builder giống với link ảnh trên website     ${link}
    [Teardown]    close all browsers

Thêm phòng và xóa phòng
    [Tags]    page_builder    hang_phong_va_phong     hang_phong_va_phong_05       hotel    dev    staging    live
    Đi đến page builder
    Click menu Hạng phòng và phòng
    Kiểm tra pattern Hạng phòng và phòng đang tắt thì click togger để bật pattern Hạng phòng và phòng
    Click button dropdown ẩn Phòng 1
    Thêm phòng
    Xóa phòng     ${i}
    [Teardown]    close all browsers

Chỉnh sửa tiêu đề, mô tả pattern Hạng phòng và phòng
    [Tags]    page_builder    hang_phong_va_phong    hang_phong_va_phong_06        hotel    dev    staging    live
    Đi đến page builder
    Click menu Hạng phòng và phòng
    Kiểm tra pattern Hạng phòng và phòng đang tắt thì click togger để bật pattern Hạng phòng và phòng
    Click button dropdown ẩn Phòng 1
    Sửa tiêu đề pattern Hạng phòng và phòng
    Sửa mô tả pattern Hạng phòng và phòng
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    Kiểm tra hiển thị tiêu đề mới sau khi sửa nội dung tiêu đề Hạng phòng và phòng             ${tieu_de}
    Kiểm tra hiển thị mô tả mới sau khi sửa nội dung mô tả Hạng phòng và phòng                 ${mo_ta}
    [Teardown]    close all browsers

Thay ảnh nổi bật của bố cục kèm ảnh pattern Hạng phòng và phòng
    [Tags]    page_builder    hang_phong_va_phong    hang_phong_va_phong_07        hotel    dev    staging    live
    Đi đến page builder
    Click menu Hạng phòng và phòng
    Kiểm tra pattern Hạng phòng và phòng đang tắt thì click togger để bật pattern Hạng phòng và phòng
    Chọn bố cục hiển thị là bố cục kèm ảnh
    Click button back trong phần chọn bố cục
    Click button dropdown ẩn Phòng 1
    Thay ảnh nổi bật của bố cục kèm ảnh pattern Hạng phòng và phòng
    Chọn và sử dụng ảnh unsplash 1 trong kho ảnh mẫu
    Lấy link hình ảnh Outstanding service poster trong page builder
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    Kiểm tra link hình ảnh nổi bật trong Hạng phòng và phòng trên website giống với link ảnh trong page builder    ${link}
    [Teardown]    close all browsers

*** Keywords ***
Kiểm tra link hình ảnh nổi bật trong Hạng phòng và phòng trên website giống với link ảnh trong page builder
    [Arguments]    ${link}
    wait until page finish loading
    ${url}     Get CSS Property Value       ${poster_theme}       background-image
    should contain    ${url}    ${link}

Kiểm tra hiển thị tên phòng mới
    [Arguments]    ${ten_phong}
    wait until page finish loading
    page should contain element    //p[text()="${ten_phong}"]

Kiểm tra hiển thị giá phòng mới
    [Arguments]    ${gia_phong}
    wait until page finish loading
    page should contain element    //p[text()="${gia_phong}"]

Kiểm tra link hình ảnh phòng vừa thay đổi trong page builder giống với link ảnh trên website
    [Arguments]    ${link}
    wait until page finish loading
    page should contain element    //img[@src="${link}"]

Kiểm tra hiển thị tiêu đề mới sau khi sửa nội dung tiêu đề Hạng phòng và phòng
    [Arguments]    ${tieu_de}
    wait until page finish loading
    scroll element into view    //div[contains(@id,'section_outstandingservice')]//p[text()='${tieu_de}']

Kiểm tra hiển thị mô tả mới sau khi sửa nội dung mô tả Hạng phòng và phòng
    [Arguments]    ${mo_ta}
    wait until page finish loading
    scroll element into view    //div[contains(@id,'section_outstandingservice')]//p[text()='${mo_ta}']

Kiểm tra không có pattern Hạng phòng và phòng hiển thị trên website
    wait until page finish loading
    page should not contain element    ${pattern_hang_phong_va_phong_tren_website}

Kiểm tra có pattern Hạng phòng và phòng hiển thị trên website
    wait until page finish loading
    page should contain element    ${pattern_hang_phong_va_phong_tren_website}

Kiểm tra website hiển thị Hạng phòng và phòng có bố cục gạch
    wait until page finish loading
    page should contain element    ${pattern_hang_phong_va_phong_bo_cuc_gach}

Kiểm tra website hiển thị Hạng phòng và phòng có bố cục kèm ảnh
    wait until page finish loading
    page should contain element    ${pattern_hang_phong_va_phong_bo_cuc_kem_anh}

Kiểm tra website hiển thị Hạng phòng và phòng có bố cục trượt
    wait until page finish loading
    page should contain element    ${pattern_hang_phong_va_phong_bo_cuc_truot}

Kiểm tra website hiển thị Hạng phòng và phòng có bố cục zigzag
    wait until page finish loading
    page should contain element    ${pattern_hang_phong_va_phong_bo_cuc_zigzag}

Kiểm tra hiển thị màu nền mới trên website
    [Arguments]    ${mau_nen_trong_pb}
    ${background_hang_phong_va_phong_theme}     Get CSS Property Value       ${background_hang_phong_va_phong_tren_website}       background-color
    should be equal    ${background_hang_phong_va_phong_theme}    ${mau_nen_trong_pb}