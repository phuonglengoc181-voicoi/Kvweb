*** Settings ***
Resource           ../../Web/Page_builder/page_builder.robot
Resource           ../../Web/Page_builder/cai_dat_chung.robot
Resource           ../../Web/Page_builder/nhom_hang_hoa.robot
Resource           ../../Web/Retail/admin_merchant_danh_sach_nhom_hang.robot
Suite Setup        run keyword    Get BearerToken as suite variable    admin
*** Variables ***
${parttern_nhom_hang_hoa_theme}             //p[text()='Nhóm hàng hoá']
${background_color_nhom_hang_hoa_theme}     (//div[@id="section_catalog1"]/div)[last()]
${text_gioi_thieu_danh_sach_nhom_hang}      //p[text()='Tùy chỉnh hiển thị nhóm hàng lên website theo nhu cầu của bạn']
${anh_avar_nhom_hang_1_tren_website}        //div[contains(@class,'catalog-desktop')]/div/div[1]//img
${nhom_hh_loai_1_preview}                       //*[@data-section-name="Catalog1"]
${nhom_hh_loai_2_preview}                       //*[@data-section-name="Catalog2"]
*** Test Cases ***
Bật/Tắt nhóm hàng hóa
#    [Tags]    page_builder    pb_nhom_hang_hoa    nhom_hang_hoa_01    retail    dev    staging    live
    [Documentation]    chờ fe ẩn element khi tắt pattern
    Đi đến page builder
    Bật nhóm hàng hóa tại màn hình cài đặt nội dung page builder
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    Kiểm tra có parttern nhóm hàng hóa trên website
    switch window                       ${windows}[0]
    Tắt popup áp dụng thành công
    Tắt nhóm hàng hóa tại màn hình cài đặt nội dung page builder
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[2]
    Kiểm tra không có nhóm hàng hóa trên website
    switch window                       ${windows}[0]
    Tắt popup áp dụng thành công
    Click menu nhóm hàng hóa
    Bật nhóm hàng hóa trong màn hình menu nhóm hàng hóa
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[3]
    Kiểm tra có parttern nhóm hàng hóa trên website
    switch window                       ${windows}[0]
    Tắt popup áp dụng thành công
    Click menu nhóm hàng hóa
    Tắt nhóm hàng hóa trong màn hình menu nhóm hàng hóa
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[4]
    Kiểm tra không có nhóm hàng hóa trên website
    [Teardown]    close all browsers

Thay đổi màu nền nhóm hàng hóa
    [Tags]    page_builder    pb_nhom_hang_hoa    nhom_hang_hoa_02    retail    dev    staging    live
    Đi đến page builder
    Click menu nhóm hàng hóa
    Bật nhóm hàng hóa trong màn hình menu nhóm hàng hóa
    Đổi màu nền banner chính
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    Kiểm tra nhóm hàng hóa hiển thị màu nền mới trên website        ${background_color_nhom_hang_hoa_pb}
    [Teardown]    close all browsers

kiểm tra button thiết lập nhóm hàng hóa và điều chỉnh thứ tự nhóm hàng hóa
    [Tags]    page_builder    pb_nhom_hang_hoa    nhom_hang_hoa_03    retail    dev    staging    live
    Đi đến page builder
    Click menu nhóm hàng hóa
    Bật nhóm hàng hóa trong màn hình menu nhóm hàng hóa
    Click button thiết lập nhóm hàng hóa
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    Kiểm tra khi click button thiết lập nhóm hàng hóa sẽ mở thêm tab Danh sách nhóm hàng
    Lấy tên nhóm hàng của hàng đầu tiên trong popup điều chỉnh thứ tự
    Click button điều chỉnh thứ tự
    Click button di chuyển xuống theo số thứ tự của hàng trong bảng điều chỉnh thứ tự    1
    Click button lưu thay đổi
    Kiểm tra tên nhóm hàng ở đúng thứ tự hàng trong bảng danh sách nhóm hàng    2    ${ten_nhom_hang_row_1}
    Go to                               ${website}
    Kiểm tra nhóm hàng hiển thị đúng thứ tự trên website        2       ${ten_nhom_hang_row_1}
    [Teardown]    close all browsers

Thay ảnh nhóm hàng hóa
    [Tags]    page_builder    pb_nhom_hang_hoa    nhom_hang_hoa_04    retail    dev    staging    live
    Đi đến page builder
    Click menu nhóm hàng hóa
    Bật nhóm hàng hóa trong màn hình menu nhóm hàng hóa
    Thay ảnh nhóm hàng hóa đầu tiên bằng ảnh trong kho ảnh mẫu
    Chọn và sử dụng ảnh unsplash 1 trong kho ảnh mẫu
    Lấy link hình ảnh nhóm hàng hóa đầu tiên trong page builder
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    Kiểm tra link hình ảnh nhóm hàng hóa đầu tiên trên website giống với link ảnh trong page builder    ${link}
    [Teardown]    close all browsers

Testcase nhóm hàng hóa
    [Tags]    page_builder    pb_nhom_hang_hoa    nhom_hang_hoa_05    retail    dev    staging    live
    Đi đến page builder
    Click menu nhóm hàng hóa
    Click button thay đổi bố cục
    Kiểm tra hiển thị danh sách 2 kiểu bố cục
    Click chọn bố cục nhóm hàng hóa loại 1
    select frame    ${iframe_pb_preview}
    Kiểm tra hiển thị đúng bố cục ở màn preview khi chọn bố cục    ${nhom_hh_loai_1_preview}
    unselect frame
    Click chọn bố cục nhóm hàng hóa loại 2
    select frame    ${iframe_pb_preview}
    Kiểm tra hiển thị đúng bố cục ở màn preview khi chọn bố cục    ${nhom_hh_loai_2_preview}
    unselect frame
    Click button back trong phần chọn bố cục
    Click vào danh mục nhóm hàng hóa bất kỳ hiển thị ra button Chọn ảnh
    Click button chọn ảnh vừa hiển thị
    Kiểm tra hiển thị popup Chọn hình ảnh có đủ các tab và button Tải ảnh
    Tắt popup Chọn hình ảnh
    Click button thiết lập nhóm hàng hóa
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    Kiểm tra khi click button thiết lập nhóm hàng hóa sẽ mở thêm tab Danh sách nhóm hàng
    switch window                       ${windows}[0]
    Click button back nhóm hàng hóa
    Kiểm tra hiển thị popup "Thay đổi của bạn chưa được lưu" khi click button back
    Ấn button X đóng popup và kiểm tra Popup sẽ đóng lại, các thiết lập được giữ nguyên
    Click button back nhóm hàng hóa
    Ấn button Thoát mà không lưu và kiểm tra các thiết lập được hủy bỏ

    Click menu nhóm hàng hóa
    Click button xem trước
    Kiểm tra màn hình preview hiển thị fullwidth
    Click button tiếp tục chỉnh sửa
    Kiểm tra màn hình quay về màn thiết lập ban đầu khi click button tiếp tục chỉnh sửa

    Click button áp dụng trong page builder
    Kiểm tra hiển thị poppup Áp dụng thành công kèm button Xem website
    Kiểm tra hiển thị link website trong popup
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[0]
    Click button sao chép
    Switch Window    NEW
    Kiểm tra link trên popup áp dụng thành công đã được sao chép
    [Teardown]    close all browsers
*** Keywords ***
Kiểm tra hiển thị đúng bố cục ở màn preview khi chọn bố cục
    [Arguments]    ${bo_cuc}
    page should contain element    ${bo_cuc}

Kiểm tra link hình ảnh nhóm hàng hóa đầu tiên trên website giống với link ảnh trong page builder
    [Arguments]    ${link}
    ${link_anh}     get element attribute    ${anh_avar_nhom_hang_1_tren_website}     src
    should be equal    ${link_anh}     ${link}

Kiểm tra tên nhóm hàng ở đúng thứ tự hàng trong bảng danh sách nhóm hàng
    [Arguments]    ${so_thu_tu_row}     ${ten_nhom_hang_row}
    wait until element is not visible    ${toast_luu_thay_doi_thanh_cong}
    ${product_name_row}     wait element and get text    (//tbody/tr[${so_thu_tu_row}]//div[@aria-label])[1]/p
    should be equal    ${product_name_row}    ${ten_nhom_hang_row}

Kiểm tra nhóm hàng hiển thị đúng thứ tự trên website
    [Arguments]    ${so_thu_tu}     ${ten_nhom_hang}
    ${ten_nhom_hang_tren_web}       wait element and get text    (//div[@id="section-product-list"]//*[@texttype="text20S"])[${so_thu_tu}]
    should be equal     ${ten_nhom_hang_tren_web}    ${ten_nhom_hang}

Kiểm tra khi click button thiết lập nhóm hàng hóa sẽ mở thêm tab Danh sách nhóm hàng
    page should contain element         ${text_gioi_thieu_danh_sach_nhom_hang}

Kiểm tra có parttern nhóm hàng hóa trên website
    page should contain element         ${parttern_nhom_hang_hoa_theme}

Kiểm tra không có nhóm hàng hóa trên website
    page should not contain element     ${parttern_nhom_hang_hoa_theme}

Kiểm tra nhóm hàng hóa hiển thị màu nền mới trên website
    [Arguments]    ${mau_nen_trong_pb}
    ${value}     Get CSS Property Value     ${background_color_nhom_hang_hoa_theme}              background-color
    should be equal    ${value}    ${mau_nen_trong_pb}