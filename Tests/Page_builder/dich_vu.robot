*** Settings ***
Resource           ../../Web/Page_builder/page_builder.robot
Resource           ../../Web/Page_builder/cai_dat_chung.robot
Resource           ../../Web/Page_builder/dich_vu.robot
Suite Setup        run keyword    Get BearerToken as suite variable    admin
*** Variables ***
${pattern_dich_vu_tren_website}                     //div[contains(@id,'section-service')]/div/div/div
#${dich_vu_icon_1}                                   (//div[contains(@id,'section-service')]/div//div[@style])[1]/*
${dich_vu_icon_1}                                   //div[contains(@id,'section-service')]//*[@alt="Ảnh service 1"]
${pattern_dich_vu_kieu_1}                           //div[@id='section-service-1']
${pattern_dich_vu_kieu_2}                           //div[@id='section-service-2']

*** Test Cases ***
Bật/Tắt pattern dịch vụ
#    [Tags]    page_builder    pb_dich_vu    dich_vu_01    retail     salon      dev    staging    live
    [Documentation]    chờ fe update ẩn hiện id pattern service
    Đi đến page builder
    Click menu dịch vụ
    Kiểm tra pattern dịch vụ đang bật thì click togger để tắt pattern dịch vụ
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    Kiểm tra không có pattern dịch vụ hiển thị trên website
    switch window                       ${windows}[0]
    Tắt popup áp dụng thành công
    Click menu dịch vụ
    Kiểm tra pattern dịch vụ đang tắt thì click togger để bật pattern dịch vụ
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[2]
    Kiểm tra có pattern dịch vụ hiển thị trên website
    [Teardown]    close all browsers

Thay đổi bố cục kiểu dịch vụ
    [Tags]    page_builder    pb_dich_vu    dich_vu_02    retail     salon     hotel    dev    staging    live
    Đi đến page builder
    Click menu dịch vụ
    Kiểm tra pattern dịch vụ đang tắt thì click togger để bật pattern dịch vụ
    Chọn bố cục là pattern dịch vụ 1
    Click button back trong phần chọn bố cục
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    Kiểm tra website hiển thị pattern dịch vụ kiểu 1
    switch window                       ${windows}[0]
    Tắt popup áp dụng thành công
    Click menu dịch vụ
    Chọn bố cục là pattern dịch vụ 2
    Click button back trong phần chọn bố cục
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    Kiểm tra website hiển thị pattern dịch vụ kiểu 2
    [Teardown]    close all browsers

Kiểm tra bật tắt hiển thị mô tả dịch vụ
    [Tags]    page_builder    pb_dich_vu    dich_vu_03    retail     salon     hotel    dev    staging    live
    Đi đến page builder
    Click menu dịch vụ
    Kiểm tra pattern dịch vụ đang tắt thì click togger để bật pattern dịch vụ
    Bỏ tích chọn checkbox hiển thị mô tả dịch vụ
    Sửa mô tả đầu tiên trong pattern dịch vụ
    Sửa tiêu đề đầu tiên trong pattern dịch vụ
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    Kiểm tra website không hiển thị mô tả ở pattern dịch vụ                 ${mo_ta}
    switch window                       ${windows}[0]
    Tắt popup áp dụng thành công
    Click menu dịch vụ
    Tích chọn bật checkbox hiển thị mô tả dịch vụ
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[2]
    Kiểm tra website hiển thị mô tả ở pattern dịch vụ                       ${mo_ta}
    Kiểm tra hiển thị mô tả mới sau khi sửa nội dung mô tả dịch vụ          ${mo_ta}
    Kiểm tra hiển thị tiêu đề mới sau khi sửa nội dung tiêu đề              ${tieu_de}
    [Teardown]    close all browsers

Thay đổi màu nền pattern dịch vụ
    [Tags]    page_builder    pb_dich_vu    dich_vu_04    retail     salon     hotel    dev    staging    live
    Đi đến page builder
    Click menu dịch vụ
    Kiểm tra pattern dịch vụ đang tắt thì click togger để bật pattern dịch vụ
    Đổi màu nền
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    Kiểm tra pattern dịch vụ hiển thị màu nền mới trên website      ${background_color_pb}
    [Teardown]    close all browsers

*** Keywords ***
Kiểm tra pattern dịch vụ hiển thị màu nền mới trên website
    [Arguments]    ${mau_nen_trong_pb}
    ${background_pattern_service_theme}     Get CSS Property Value       ${pattern_dich_vu_tren_website}       background
    ${mau_nen_trong_pb}    remove string    ${mau_nen_trong_pb}    rgba  rgb    (    )
    ${background_pattern_service_theme}      remove string    ${background_pattern_service_theme}     rgba    rgb    (    ) none repeat scroll 0% 0% / auto padding-box border-box
    should contain      ${mau_nen_trong_pb}     ${background_pattern_service_theme}

Kiểm tra website không hiển thị mô tả ở pattern dịch vụ
    [Arguments]    ${noi_dung_mo_ta}
    FOR    ${i}    IN RANGE    ${retry}
        wait until page finish loading
        ${check}    run keyword and return status    page should not contain element    //p[text()='${noi_dung_mo_ta}']
        exit for loop if    ${check}
        run keyword if     '${i}'=='4'    fail      website vẫn đang hiển thị phần mô tả dịch vụ
        reload page
    END

Kiểm tra website hiển thị mô tả ở pattern dịch vụ
    [Arguments]    ${noi_dung_mo_ta}
    FOR    ${i}    IN RANGE    ${retry}
        wait until page finish loading
        ${check}    run keyword and return status    page should contain element    //p[text()='${noi_dung_mo_ta}']
        exit for loop if    ${check}
        run keyword if     '${i}'=='4'    fail      website vẫn đang hiển thị phần mô tả dịch vụ
        reload page
    END

Kiểm tra hiển thị mô tả mới sau khi sửa nội dung mô tả dịch vụ
    [Arguments]    ${noi_dung_mo_ta}
    page should contain element    //p[text()='${noi_dung_mo_ta}']

Kiểm tra hiển thị tiêu đề mới sau khi sửa nội dung tiêu đề
    [Arguments]    ${noi_dung_tieu_de}
    ${noi_dung_tieu_de}    convert to upper case    ${noi_dung_tieu_de}
    page should contain element    //p[text()='${noi_dung_tieu_de}']

Kiểm tra website hiển thị pattern dịch vụ kiểu 1
    FOR    ${i}    IN RANGE    ${retry}
        wait until page finish loading
        ${check}    run keyword and return status    page should contain element    ${pattern_dich_vu_kieu_1}
        exit for loop if    ${check}
        run keyword if     '${i}'=='4'    fail      Không update đúng pattern dịch vụ kiểu 1
        reload page
    END

Kiểm tra website hiển thị pattern dịch vụ kiểu 2
    FOR    ${i}    IN RANGE    ${retry}
        wait until page finish loading
        ${check}    run keyword and return status    page should contain element           ${pattern_dich_vu_kieu_2}
        exit for loop if    ${check}
        run keyword if     '${i}'=='4'    fail      Không update đúng pattern dịch vụ kiểu 2
        reload page
    END

Kiểm tra không có pattern dịch vụ hiển thị trên website
    wait until page finish loading
    page should not contain element    ${dich_vu_icon_1}

Kiểm tra có pattern dịch vụ hiển thị trên website
    wait until page finish loading
    page should contain element    ${dich_vu_icon_1}
