*** Settings ***
Resource           ../../Web/Page_builder/page_builder.robot
Resource           ../../Web/Page_builder/cai_dat_chung.robot
Resource           ../../Web/Page_builder/hang_hoa.robot
Suite Setup        run keyword    Get BearerToken as suite variable    admin


*** Test Cases ***
Thay đổi hàng hóa kiểu 1
    [Documentation]    chờ FE update id theo section trên theme
#    [Tags]    page_builder    pb_hang_hoa    hang_hoa_01    retail    dev    staging    live
    Đi đến page builder
    Click menu hàng hóa
    Chọn bố cục hiển thị là nhóm hàng hóa 1
    Click button back trong phần chọn bố cục
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    Kiểm tra website hiển thị bố cục hàng hóa kiểu 1
    switch window                       ${windows}[0]
    Tắt popup áp dụng thành công

    Click menu hàng hóa
    Chọn bố cục hiển thị là nhóm hàng hóa 2
    Click button back trong phần chọn bố cục
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[2]
    Kiểm tra website hiển thị bố cục hàng hóa kiểu 2
    switch window                       ${windows}[0]
    Tắt popup áp dụng thành công

    Click menu hàng hóa
    Chọn bố cục hiển thị là nhóm hàng hóa 3
    Click button back trong phần chọn bố cục
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[3]
    Kiểm tra website hiển thị bố cục hàng hóa kiểu 3
    switch window                       ${windows}[0]
    Tắt popup áp dụng thành công

    Click menu hàng hóa
    Chọn bố cục hiển thị là nhóm hàng hóa 4
    Click button back trong phần chọn bố cục
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[4]
    Kiểm tra website hiển thị bố cục hàng hóa kiểu 4
    switch window                       ${windows}[0]
    Tắt popup áp dụng thành công

    Click menu hàng hóa
    Chọn bố cục hiển thị là nhóm hàng hóa 5
    Click button back trong phần chọn bố cục
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[5]
    Kiểm tra website hiển thị bố cục hàng hóa kiểu 5
    switch window                       ${windows}[0]
    Tắt popup áp dụng thành công

    Click menu hàng hóa
    Chọn bố cục hiển thị là nhóm hàng hóa 6
    Click button back trong phần chọn bố cục
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[6]
    Kiểm tra website hiển thị bố cục hàng hóa kiểu 6
    switch window                       ${windows}[0]
    Tắt popup áp dụng thành công

    Click menu hàng hóa
    Chọn bố cục hiển thị là nhóm hàng hóa 7
    Click button back trong phần chọn bố cục
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[7]
    Kiểm tra website hiển thị bố cục hàng hóa kiểu 7
    switch window                       ${windows}[0]
    Tắt popup áp dụng thành công

    Click menu hàng hóa
    Chọn bố cục hiển thị là nhóm hàng hóa 8
    Click button back trong phần chọn bố cục
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[8]
    Kiểm tra website hiển thị bố cục hàng hóa kiểu 8
    [Teardown]    close all browsers

Chỉnh sửa số lượng nhóm hàng hiển thị
#    [Tags]    page_builder    pb_hang_hoa    hang_hoa_02    retail    dev    staging    live
    [Documentation]    testcase này cần sửa lại do đã thay đổi nghiệp vụ
    Đi đến page builder
    Click menu hàng hóa
    Chọn số lượng nhóm hàng hóa hiển thị
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    Kiểm tra website hiển thị đúng số lượng nhóm hàng hóa       ${so_luong}
    [Teardown]    close all browsers

kiểm tra button thiết lập nhóm hàng hóa
#    [Tags]    page_builder    pb_hang_hoa    hang_hoa_03    retail    dev    staging    live
    [Documentation]    testcase này cần sửa lại do đã thay đổi nghiệp vụ
    Đi đến page builder
    Click menu hàng hóa
    Click button thiết lập nhóm hàng hóa
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    Kiểm tra khi click button thiết lập nhóm hàng hóa sẽ mở thêm tab Danh sách nhóm hàng
    [Teardown]    close all browsers

*** Keywords ***
Kiểm tra khi click button thiết lập nhóm hàng hóa sẽ mở thêm tab Danh sách nhóm hàng
    page should contain element         ${text_gioi_thieu_danh_sach_nhom_hang}

Kiểm tra website hiển thị đúng số lượng nhóm hàng hóa
    [Arguments]    ${so_luong}
    run keyword if    '${so_luong}'=='5'    page should contain element    ${nhom_hh_so_5}
    ...    ELSE IF    '${so_luong}'=='10'     page should contain element    ${nhom_hh_so_6}
    ...    ELSE     page should contain element    ${nhom_hh_so_11}
    run keyword if    '${so_luong}'=='5'    page should not contain element       ${nhom_hh_so_6}
    ...    ELSE IF    '${so_luong}'=='10'     page should not contain element       ${nhom_hh_so_11}
    ...    ELSE     page should contain element    ${nhom_hh_so_11}

Kiểm tra website hiển thị bố cục hàng hóa kiểu 1
    wait until page finish loading
    page should contain element         ${section_hh_kieu_1}

Kiểm tra website hiển thị bố cục hàng hóa kiểu 2
    wait until page finish loading
    page should contain element         ${section_hh_kieu_2}

Kiểm tra website hiển thị bố cục hàng hóa kiểu 3
    wait until page finish loading
    page should contain element         ${section_hh_kieu_3}

Kiểm tra website hiển thị bố cục hàng hóa kiểu 4
    wait until page finish loading
    page should contain element         ${section_hh_kieu_4}

Kiểm tra website hiển thị bố cục hàng hóa kiểu 5
    wait until page finish loading
    page should contain element         ${section_hh_kieu_5}

Kiểm tra website hiển thị bố cục hàng hóa kiểu 6
    wait until page finish loading
    page should contain element         ${section_hh_kieu_6}

Kiểm tra website hiển thị bố cục hàng hóa kiểu 7
    wait until page finish loading
    page should contain element         ${section_hh_kieu_7}

Kiểm tra website hiển thị bố cục hàng hóa kiểu 8
    wait until page finish loading
    page should contain element         ${section_hh_kieu_8}

*** Variables ***
${ten_nhom_hh}                  Bàn Phím Laptop
${section_hh_kieu_1}            //div[@id='section-product-list-1']
${section_hh_kieu_2}            //div[@id='section-product-list-2']
${section_hh_kieu_3}            //div[@id='section-product-list-3']
${section_hh_kieu_4}            //div[@id='section-product-list-4']
${section_hh_kieu_5}            //div[@id='section-product-list-5']
${section_hh_kieu_6}            //div[@id='section-product-list-6']
${section_hh_kieu_7}            //div[@id='section-product-list-7']
${section_hh_kieu_8}            //div[@id='section-product-list-8']
${nhom_hh_so_5}                 //div[@id='productList-4']
${nhom_hh_so_6}                 //div[@id='productList-5']
${nhom_hh_so_11}                //div[@id='productList-10']
${text_gioi_thieu_danh_sach_nhom_hang}      //p[text()='Tùy chỉnh hiển thị nhóm hàng lên website theo nhu cầu của bạn']