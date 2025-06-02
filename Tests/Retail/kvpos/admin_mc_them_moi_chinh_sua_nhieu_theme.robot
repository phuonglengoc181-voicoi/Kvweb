*** Settings ***
Resource    ../../../Web/Retail/kvpos.robot
Resource    ../../../Web/Retail/them_moi_chinh_sua_nhieu_theme.robot
Suite Setup        run keyword    Get BearerToken as suite variable    admin
*** Variables ***
${theme_name_dien_may_dunk}             Điện máy Dunk
${theme_add_lan_2}                      BioPharma
${theme_young_club}                     Young-Club
${theme_tap_hoa_hoa_mai}                Tạp hóa Hoa Mai
${title_kho_luu_tru_giao_dien}          //p[text()='Kho lưu trữ giao diện']
${theme_tap_hoa_mini}                   Tạp hóa MINIMARK
${theme_test}                           Nước hoa perfomy
*** Test Cases ***
Kho lưu trữ giao diện - Chưa có GD nào được add vào - Kiểm tra đúng theme được add - Thứ tự sắp xếp các giao diện
    [Tags]     test_theme_new     test_theme_new_01    retail    dev    staging    live
    Đi đến màn hình admin merchant
    Click menu chỉnh sửa giao diện
    Xóa tất cả theme đang có trong kho lưu trữ giao diện
    Kiểm tra danh sách trống hiển thị đúng text note như design
    Đặt theme làm giao diện chính theo tên theme    ${theme_tap_hoa_mini}
    reload page
    Kiểm tra giao diện đang sử dụng theo tên giao diện    ${theme_tap_hoa_mini}
    Xóa tất cả theme đang có trong kho lưu trữ giao diện
    Add theme vào kho lưu trữ giao diện và kiểm tra điều hướng sang block Kho lưu trữ giao diện            ${theme_name_dien_may_dunk}
    Kiểm tra đúng theme được add vào kho lưu trữ giao diện      ${theme_name_dien_may_dunk}
    Add theme vào kho lưu trữ giao diện và kiểm tra điều hướng sang block Kho lưu trữ giao diện            ${theme_add_lan_2}
    Kiểm tra theme được add mới nhất lên trên                   ${theme_add_lan_2}
    Kiểm tra sau khi add theme thì btn Thêm chuyển thành Đã thêm và disable btn (màn Kho giao diện)    ${theme_name_dien_may_dunk}
    [Teardown]    close all browsers

Kho lưu trữ giao diện - Có giao diện dc thêm vào
    [Tags]     test_theme_new     test_theme_new_02    retail    dev    staging    live
    Đi đến màn hình admin merchant
    Add tối đa 3 theme vào kho lưu trữ giao diện
    Kiểm tra không add được nhiều hơn 3 themes vào kho lưu trữ giao diện
    Đóng popup cảnh báo chỉ có thể thêm tối đa 3 giao diện
    Click menu chỉnh sửa giao diện
    Click button xóa giao diện đầu tiên trong kho lưu trữ giao diện để hiển thị popup xóa (kiểm tra Click Xóa - Click Hủy - Click X)
    Xóa tất cả theme đang có trong kho lưu trữ giao diện
    [Teardown]    close all browsers

Màn chỉnh sửa giao diện: Block “Giao diện mới nhất” - Thêm giao diện vào Kho lưu trữ giao diện - Xóa GD phụ
    [Tags]     test_theme_new     test_theme_new_03    retail    dev    staging    live
    Đi đến màn hình admin merchant
    Click menu chỉnh sửa giao diện
    Xóa tất cả theme đang có trong kho lưu trữ giao diện
    scroll down on page
    Click button thêm theo tên theme trong block Giao diện mới nhất và scroll tự động lên block “Kho lưu trữ giao diện”    ${title_kho_luu_tru_giao_dien}
    Get tên theme vừa add vào kho lưu trữ giao diện
    Kiểm tra sau khi add theme thì btn Thêm chuyển thành Đã thêm và disable btn (block giao diện mới nhất)    ${theme_name}
    [Teardown]    close all browsers

Màn chi tiết giao diện - Thêm giao diện vào Kho lưu trữ giao diện
    [Tags]     test_theme_new     test_theme_new_04    retail    dev    staging    live
    Đi đến màn hình admin merchant
    Click menu chỉnh sửa giao diện
    Xóa tất cả theme đang có trong kho lưu trữ giao diện
    Click menu kho giao diện
    Click vào xem chi tiết theme đầu tiên có btn Thêm enable
    Click button thêm giao diện trong màn chi tiết giao diện và kiểm tra điều hướng sang block Kho lưu trữ giao diện
    Get tên theme vừa add vào kho lưu trữ giao diện
    Click menu kho giao diện
    Click xem chi tiết theme trong kho giao diện    ${theme_name}
    Kiểm tra sau khi add theme thì btn Thêm chuyển thành Đã thêm giao diện và disable btn (màn Chi tiết giao diện)    ${theme_name}
    [Teardown]    close all browsers

Màn chi tiết giao diện - Thêm giao diện vào Kho lưu trữ giao diện
    [Tags]     test_theme_new     test_theme_new_05    retail    dev    staging    live
    Đi đến màn hình admin merchant
    Click menu chỉnh sửa giao diện
    Xóa tất cả theme đang có trong kho lưu trữ giao diện
    Click menu kho giao diện
    Click vào xem chi tiết theme đầu tiên có btn Thêm enable
    Click button xem thử
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    Click button thêm giao diện trong màn xem thử giao diện và kiểm tra xuất hiện popup Thêm giao diện mới thành công
    Click button chỉnh sửa ngay trên popup "Thêm giao diện mới thành công"
    @{windows}                          get window handles
    switch window                       ${windows}[2]
    Kiểm tra mở newtab sang Page Builder
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    Click button Đóng để close popup "Thêm giao diện mới thành công"
    switch window                       ${windows}[0]
    Click menu chỉnh sửa giao diện
    Get tên theme vừa add vào kho lưu trữ giao diện
    Click menu kho giao diện
    Click xem chi tiết theme trong kho giao diện    ${theme_name}
    Kiểm tra sau khi add theme thì btn Thêm chuyển thành Đã thêm giao diện và disable btn (màn Chi tiết giao diện)    ${theme_name}
    [Teardown]    close all browsers

Đặt làm GD chính
    [Documentation]    testcase này để test apply theme mới
    [Tags]     test_theme_new     test_theme_new_06    retail    dev    staging    live
    Đi đến màn hình admin merchant
    Click menu chỉnh sửa giao diện
    Xóa tất cả theme đang có trong kho lưu trữ giao diện
    Đặt theme làm giao diện chính theo tên theme    ${theme_tap_hoa_mini}
    reload page
    Kiểm tra giao diện đang sử dụng theo tên giao diện    ${theme_tap_hoa_mini}
    Xóa tất cả theme đang có trong kho lưu trữ giao diện
    Add theme vào kho lưu trữ giao diện và kiểm tra điều hướng sang block Kho lưu trữ giao diện     ${theme_test}
    Click button đặt làm giao diện chính
    Kiểm tra button Hủy trên popup đặt làm GD chính, Hủy thành công thao tác đặt làm GD chính và GD phụ ko trở thành GD chính
    Đặt làm giao diện chính
    Kiểm tra Với block “kho lưu trữ giao diện”: Hoán đổi vị trí của theme phụ & theme chính. (Đầu danh sách)    ${theme_test}    ${theme_tap_hoa_mini}

    Xóa tất cả theme đang có trong kho lưu trữ giao diện
    Add theme vào kho lưu trữ giao diện và kiểm tra điều hướng sang block Kho lưu trữ giao diện     ${theme_young_club}
    Click button chỉnh sửa theo tên giao diện       ${theme_young_club}
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    Đặt làm giao diện chính
    Kiểm tra Với màn Page Builder | Chỉnh sửa giao diện: Button CTA đổi thành “Áp dụng”
    switch window                       ${windows}[0]
    reload page
    wait until page finish loading
    Kiểm tra Với block “kho lưu trữ giao diện”: Hoán đổi vị trí của theme phụ & theme chính. (Đầu danh sách)    ${theme_young_club}    ${theme_test}

    Xóa tất cả theme đang có trong kho lưu trữ giao diện
    Add theme vào kho lưu trữ giao diện và kiểm tra điều hướng sang block Kho lưu trữ giao diện     ${theme_test}
    Click button chỉnh sửa theo tên giao diện       ${theme_test}
    @{windows}                          get window handles
    switch window                       ${windows}[2]
    Click button xem trước
    Đặt làm giao diện chính
    Kiểm tra Với màn “Xem trước”: Button CTA đổi thành “Đang là giao diện chính” & disable
    switch window                       ${windows}[0]
    reload page
    wait until page finish loading
    Kiểm tra Với block “kho lưu trữ giao diện”: Hoán đổi vị trí của theme phụ & theme chính. (Đầu danh sách)     ${theme_test}    ${theme_young_club}
    [Teardown]    close all browsers

Xem trước giao diện
    [Tags]     test_theme_new     test_theme_new_07    retail    dev    staging    live
    Đi đến màn hình admin merchant
    Click menu kho giao diện
    Tìm theo tên và click xem thử giao diện trong menu Kho giao diện    ${theme_name_dien_may_dunk}
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    Kiểm tra đang ở màn xem thử theme
    [Teardown]    close all browsers

*** Keywords ***
Đặt theme làm giao diện chính theo tên theme
    [Arguments]    ${theme_name}
    ${check}    run keyword and return status    Kiểm tra giao diện đang sử dụng theo tên giao diện    ${theme_name}
    run keyword if    ${check}    return from keyword
    run keyword and ignore error    Tìm theo tên và thêm giao diện trong kho giao diện và kho lưu trữ    ${theme_name}
    run keyword and ignore error    Đặt làm giao diện chính










