*** Settings ***
Resource           ../../Web/Page_builder/page_builder.robot
Resource           ../../Web/Page_builder/cai_dat_chung.robot
Resource           ../../Web/Page_builder/gioi_thieu.robot
Suite Setup        run keyword    Get BearerToken as suite variable    admin
*** Variables ***
${pattern_gioi_thieu_tren_website}                              //div[contains(@id,'section_introduction')]
${pattern_gioi_thieu_loai_1}                                    //div[@id='section_introduction1']
${pattern_gioi_thieu_loai_2}                                    //div[@id='section_introduction2']
${pattern_gioi_thieu_loai_3}                                    //div[@id='section_introduction3']
${pattern_gioi_thieu_loai_4}                                    //div[@id='section_introduction4']
${pattern_gioi_thieu_loai_5}                                    //div[@id='section_introduction5']
${tieu_de_gioi_thieu_theme}                                     //div[contains(@id,'section_introduction')]//p[contains(@texttype,'text28')]
${tieu_de_mo_ta_theme}                                          //div[contains(@id,'section_introduction')]//p[contains(@texttype,'text14')]
${anh_gioi_thieu_tren_website}                                  //img[@alt='Introduction']
${background_anh_gioi_thieu}                                    (//div[contains(@id,'section_introduction')]/div/div/div/div)[last()]/div/div[2]
*** Test Cases ***
Bật/Tắt pattern giới thiệu
    [Tags]    page_builder    pb_gioi_thieu    gioi_thieu_01    retail     salon     hotel    dev    staging    live
    Đi đến page builder
    Click menu giới thiệu
    Kiểm tra pattern giới thiệu đang bật thì click togger để tắt pattern giới thiệu
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    Kiểm tra không có pattern giới thiệu hiển thị trên website
    @{windows}                          get window handles
    switch window                       ${windows}[0]
    Tắt popup áp dụng thành công
    Click menu giới thiệu
    Kiểm tra pattern giới thiệu đang tắt thì click togger để bật pattern giới thiệu
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[2]
    Kiểm tra có pattern giới thiệu hiển thị trên website
    [Teardown]    close all browsers

Thay đổi bố cục pattern giới thiệu
    [Tags]    page_builder    pb_gioi_thieu    gioi_thieu_02    retail     salon     hotel    dev    staging    live
    Đi đến page builder
    Click menu giới thiệu
    Kiểm tra pattern giới thiệu đang tắt thì click togger để bật pattern giới thiệu
    Chọn bố cục là pattern giới thiệu 1
    Click button back trong phần chọn bố cục
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    Kiểm tra website hiển thị pattern giới thiệu loại 1
    switch window                       ${windows}[0]
    Tắt popup áp dụng thành công
    Click menu giới thiệu
    Chọn bố cục là pattern giới thiệu 2
    Click button back trong phần chọn bố cục
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[2]
    Kiểm tra website hiển thị pattern giới thiệu loại 2
    switch window                       ${windows}[0]
    Tắt popup áp dụng thành công
    Click menu giới thiệu
    Chọn bố cục là pattern giới thiệu 3
    Click button back trong phần chọn bố cục
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[3]
    Kiểm tra website hiển thị pattern giới thiệu loại 3
    switch window                       ${windows}[0]
    Tắt popup áp dụng thành công
    Click menu giới thiệu
    Chọn bố cục là pattern giới thiệu 4
    Click button back trong phần chọn bố cục
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[4]
    Kiểm tra website hiển thị pattern giới thiệu loại 4
    switch window                       ${windows}[0]
    Tắt popup áp dụng thành công
    Click menu giới thiệu
    Chọn bố cục là pattern giới thiệu 5
    Click button back trong phần chọn bố cục
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[5]
    Kiểm tra website hiển thị pattern giới thiệu loại 5
    [Teardown]    close all browsers

Thay đổi màu nền giới thiệu
    [Tags]    page_builder    pb_gioi_thieu    gioi_thieu_03    retail     salon     hotel    dev    staging    live
    Đi đến page builder
    Click menu giới thiệu
    Kiểm tra pattern giới thiệu đang tắt thì click togger để bật pattern giới thiệu
    Đổi màu nền
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    Kiểm tra pattern giới thiệu hiển thị màu nền mới trên website    ${background_color_pb}
    [Teardown]    close all browsers

Chỉnh sửa tiêu đề,mô tả và thay ảnh pattern giới thiệu
    [Tags]    page_builder    pb_gioi_thieu    gioi_thieu_04    retail     salon     hotel    dev    staging    live
    Đi đến page builder
    Click menu giới thiệu
    Kiểm tra pattern giới thiệu đang tắt thì click togger để bật pattern giới thiệu
    Chọn bố cục là pattern giới thiệu 1
    Click button lưu nháp
    Click button áp dụng trong page builder
    Tắt popup áp dụng thành công
    Click menu giới thiệu
    Sửa tiêu đề pattern giới thiệu
    Sửa mô tả pattern giới thiệu
    Thay ảnh giới thiệu
    Chọn và sử dụng ảnh unsplash 1 trong kho ảnh mẫu
    Lấy link hình ảnh introduction 1 trong page builder
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    Kiểm tra hiển thị tiêu đề mới sau khi sửa nội dung tiêu đề giới thiệu                   ${tieu_de}
    Kiểm tra hiển thị mô tả mới sau khi sửa nội dung mô tả giới thiệu                       ${mo_ta}
    Kiểm tra link hình ảnh giới thiệu trên website giống với link ảnh trong page builder    ${link}
    [Teardown]    close all browsers

*** Keywords ***
Kiểm tra không có pattern giới thiệu hiển thị trên website
    wait until page finish loading
    ${value}    Get CSS Property Value    ${pattern_gioi_thieu_tren_website}    display
    should be equal    ${value}    none

Kiểm tra có pattern giới thiệu hiển thị trên website
    wait until page finish loading
    ${value}    Get CSS Property Value    ${pattern_gioi_thieu_tren_website}    display
    should not be equal    ${value}    none

Kiểm tra website hiển thị pattern giới thiệu loại 1
    FOR    ${i}    IN RANGE    ${retry}
        wait until page finish loading
        ${check}    run keyword and return status    page should contain element           ${pattern_gioi_thieu_loai_1}
        exit for loop if    ${check}
        run keyword if     '${i}'=='4'    fail      Không update đúng loại bố cục pattern giới thiệu
        reload page
    END

Kiểm tra website hiển thị pattern giới thiệu loại 2
    FOR    ${i}    IN RANGE    ${retry}
        wait until page finish loading
        ${check}    run keyword and return status    page should contain element           ${pattern_gioi_thieu_loai_2}
        exit for loop if    ${check}
        run keyword if     '${i}'=='4'    fail      Không update đúng loại bố cục pattern giới thiệu
        reload page
    END

Kiểm tra website hiển thị pattern giới thiệu loại 3
    FOR    ${i}    IN RANGE    ${retry}
        wait until page finish loading
        ${check}    run keyword and return status    page should contain element           ${pattern_gioi_thieu_loai_3}
        exit for loop if    ${check}
        run keyword if     '${i}'=='4'    fail      Không update đúng loại bố cục pattern giới thiệu
        reload page
    END

Kiểm tra website hiển thị pattern giới thiệu loại 4
    FOR    ${i}    IN RANGE    ${retry}
        wait until page finish loading
        ${check}    run keyword and return status    page should contain element           ${pattern_gioi_thieu_loai_4}
        exit for loop if    ${check}
        run keyword if     '${i}'=='4'    fail      Không update đúng loại bố cục pattern giới thiệu
        reload page
    END

Kiểm tra website hiển thị pattern giới thiệu loại 5
    FOR    ${i}    IN RANGE    ${retry}
        wait until page finish loading
        ${check}    run keyword and return status    page should contain element           ${pattern_gioi_thieu_loai_5}
        exit for loop if    ${check}
        run keyword if     '${i}'=='4'    fail      Không update đúng loại bố cục pattern giới thiệu
        reload page
    END

Kiểm tra pattern giới thiệu hiển thị màu nền mới trên website
    [Arguments]    ${mau_nen_trong_pb}
    ${background_pattern_introduction_theme}     Get CSS Property Value       ${pattern_gioi_thieu_tren_website}       background
    ${mau_nen_trong_pb}    remove string    ${mau_nen_trong_pb}    rgba  rgb    (    )
    ${background_pattern_introduction_theme}      remove string    ${background_pattern_introduction_theme}     rgba    rgb    (    ) none repeat scroll 0% 0% / auto padding-box border-box
    should contain      ${mau_nen_trong_pb}     ${background_pattern_introduction_theme}

Kiểm tra hiển thị tiêu đề mới sau khi sửa nội dung tiêu đề giới thiệu
    [Arguments]    ${tieu_de}
    scroll element into view    ${tieu_de_gioi_thieu_theme}
    ${value}    wait element and get text    ${tieu_de_gioi_thieu_theme}
    should be equal    ${value}    ${tieu_de}

Kiểm tra hiển thị mô tả mới sau khi sửa nội dung mô tả giới thiệu
    [Arguments]    ${mo_ta}
    scroll element into view    //div[contains(@id,'section_introduction')]//p[text()='${mo_ta}']

Kiểm tra link hình ảnh giới thiệu trên website giống với link ảnh trong page builder
    [Arguments]    ${link}
    ${check}    run keyword and return status    page should contain element    ${anh_gioi_thieu_tren_website}
    ${link_anh}    run keyword if    ${check}    get element attribute          ${anh_gioi_thieu_tren_website}     src
    ...    ELSE    Get CSS Property Value    ${background_anh_gioi_thieu}     background-image
    should contain    ${link_anh}     ${link}