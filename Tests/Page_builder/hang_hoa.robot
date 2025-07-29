*** Settings ***
Resource           ../../Web/Page_builder/page_builder.robot
Resource           ../../Web/Page_builder/cai_dat_chung.robot
Resource           ../../Web/Page_builder/hang_hoa.robot
Suite Setup        run keyword    Get BearerToken as suite variable    admin


*** Test Cases ***
Thay đổi hàng hóa kiểu 1
    [Tags]    page_builder    pb_hang_hoa    hang_hoa_01    retail    dev    staging    live
    Đi đến page builder
    Click menu hàng hóa
    Kiểm tra pattern hàng hóa đang tắt thì click togger để bật pattern hàng hóa
    Click button thay đổi bố cục hiển thị
    Chọn bố cục hiển thị là nhóm hàng hóa 1
    Kiểm tra màn preview hiển thị bố cục hàng hóa kiểu 1
    Chọn bố cục hiển thị là nhóm hàng hóa 2
    Kiểm tra màn preview hiển thị bố cục hàng hóa kiểu 2
    Chọn bố cục hiển thị là nhóm hàng hóa 3
    Kiểm tra màn preview hiển thị bố cục hàng hóa kiểu 3
    Chọn bố cục hiển thị là nhóm hàng hóa 4
    Kiểm tra màn preview hiển thị bố cục hàng hóa kiểu 4
    Chọn bố cục hiển thị là nhóm hàng hóa 5
    Kiểm tra màn preview hiển thị bố cục hàng hóa kiểu 5
    Chọn bố cục hiển thị là nhóm hàng hóa 6
    Kiểm tra màn preview hiển thị bố cục hàng hóa kiểu 6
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

Kiểm tra màn xem nhóm hàng đã chọn, cột "SL hàng hóa" phải được hiển thị
    [Tags]    page_builder    pb_hang_hoa    hang_hoa_04    retail    dev    staging    live
    [Documentation]    M2-19064
    Đi đến page builder
    Click menu hàng hóa
    Click button thêm nhóm hàng
    Click vào phần nhóm hàng đã chọn trong popup Chọn nhóm hàng
    Kiểm tra cột SL hàng hóa hiển thị số lượng mỗi nhóm hàng
    [Teardown]    close all browsers

*** Keywords ***
Kiểm tra cột SL hàng hóa hiển thị số lượng mỗi nhóm hàng
    ${value}    get text    ${value_sl_hh_dau_tien}
    should not be empty    ${value}    "Giá trị số lượng hiển thị bị rỗng!"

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

Kiểm tra màn preview hiển thị bố cục hàng hóa kiểu 1
    select frame    ${iframe_pb_preview}
    wait until element is visible         ${section_hh_kieu_1}
    unselect frame

Kiểm tra màn preview hiển thị bố cục hàng hóa kiểu 2
    select frame    ${iframe_pb_preview}
    wait until element is visible         ${section_hh_kieu_2}
    unselect frame

Kiểm tra màn preview hiển thị bố cục hàng hóa kiểu 3
    select frame    ${iframe_pb_preview}
    wait until element is visible         ${section_hh_kieu_3}
    unselect frame

Kiểm tra màn preview hiển thị bố cục hàng hóa kiểu 4
    select frame    ${iframe_pb_preview}
    wait until element is visible         ${section_hh_kieu_4}
    unselect frame

Kiểm tra màn preview hiển thị bố cục hàng hóa kiểu 5
    select frame    ${iframe_pb_preview}
    wait until element is visible         ${section_hh_kieu_5}
    unselect frame

Kiểm tra màn preview hiển thị bố cục hàng hóa kiểu 6
    select frame    ${iframe_pb_preview}
    wait until element is visible         ${section_hh_kieu_6}
    unselect frame

*** Variables ***
${section_hh_kieu_1}            //div[@data-section-name="ProductList1"]
${section_hh_kieu_2}            //div[@data-section-name="ProductList2"]
${section_hh_kieu_3}            //div[@data-section-name="ProductList3"]
${section_hh_kieu_4}            //div[@data-section-name="ProductList4"]
${section_hh_kieu_5}            //div[@data-section-name="ProductList5"]
${section_hh_kieu_6}            //div[@data-section-name="ProductList6"]
${nhom_hh_so_5}                 //div[@id='productList-4']
${nhom_hh_so_6}                 //div[@id='productList-5']
${nhom_hh_so_11}                //div[@id='productList-10']
${text_gioi_thieu_danh_sach_nhom_hang}      //p[text()='Tùy chỉnh hiển thị nhóm hàng lên website theo nhu cầu của bạn']
${value_sl_hh_dau_tien}         ((//div[@role="dialog"])[last()]//tr/td[2])[1]