*** Settings ***
Resource           ../../Web/Page_builder/page_builder.robot
Resource           ../../Web/Page_builder_v2/cai_dat_chung.robot
Resource           ../../Web/Page_builder_v2/cai_dat_trang.robot
Resource           ../../Web/Page_builder_v2/quan_ly_trang.robot
Resource           ../../Web/Page_builder/banner_top.robot
Suite Setup        run keyword    Get BearerToken as suite variable    admin
*** Variables ***
${background_banner_top_hinh_anh}                     //div[@id='section-banner-top']/div[2]
${background_banner_top_van_ban}                      //div[@id='section-banner-top']/div[2]/div
${text_color_banner_top_van_ban}                      //div[@id='section-banner-top']/div[2]/div//p
*** Test Cases ***
Kiểm tra Lefmenu
    [Tags]    page_builder    page_builder_v2     page_builder_v2_05    retail    dev    staging    live
    Đi đến page builder
    Tắt toggle On/off Banner top, kiểm tra màn preview không hiển thị pattern
    Click button xem trước
    select frame    ${iframe_pb_preview}
    Kiểm tra Màn Xem trước không hiển thị Banner top
    unselect frame
    Click button tiếp tục chỉnh sửa
    Bật toggle On/off Banner top, kiểm tra màn preview hiển thị pattern
    Hover vào banner top hiển thị toggle On/off
    Kiểm tra màn preview hiển thị khung chứa section    BANNER TOP
    [Teardown]    close all browsers

Kiểm tra Thiết lập Ban đầu + Bố cục Hình ảnh + Bố cục Văn bản Banner top
    [Tags]    page_builder    page_builder_v2     page_builder_v2_06    retail     dev    staging    live
    Đi đến page builder
    Click menu banner top
    Kiểm tra hiển thị toggle On/Off và Button Thay đổi
    Kiểm tra banner top đang bật thì click togger để tắt banner top
    Kiểm tra Màn Xem trước không hiển thị Banner top
    Kiểm tra xuất hiện button Bật nội dung và Button Lưu Nháp, toggle Off bị disable
    Click button bật nội dung
    Kiểm tra không có button Bật nội dung
    Kiểm tra Màn Xem trước hiển thị Banner top
    Click button thay đổi bố cục hiển thị
    Kiểm tra hiển thị Bố cục Văn bản và Bố cục Hình ảnh
    Click button back trong phần chọn bố cục
    Chọn bố cục hiển thị là banner hình ảnh
    Click button back trong phần chọn bố cục
    Kiểm tra Hiển thị mặc định các nội dung thiết lập banner hình ảnh
    Đổi màu nền
    Kiểm tra ở màn preview màu sắc thay đổi theo màu đã chọn    ${background_banner_top_hinh_anh}   background-color   ${background_color_pb}
    Click button chọn ảnh banner top
    Kiểm tra hiển thị popup Chọn hình ảnh có đủ các tab và button Tải ảnh
    Tắt popup Chọn hình ảnh
    Nhập link đường dẫn không hợp lệ và kiểm tra hệ thống báo lỗi: "Đường dẫn không đúng định dạng"
    Nhập link đường dẫn trong banner top
    Kiểm tra click vào banner top trong màn preview sẽ mở đường dẫn trong tab mới    ${link}
    Click button lưu

    Chọn bố cục hiển thị là banner văn bản
    Click button back trong phần chọn bố cục
    Kiểm tra Hiển thị mặc định các nội dung thiết lập banner văn bản
    Đổi màu nền
    Kiểm tra ở màn preview màu sắc thay đổi theo màu đã chọn    ${background_banner_top_van_ban}   background-color   ${background_color_pb}

    Click button đổi màu văn bản
    Đổi màu nền
    Kiểm tra ở màn preview màu sắc thay đổi theo màu đã chọn    ${text_color_banner_top_van_ban}   color   ${background_color_pb}

Thêm tất cả các pattern còn thiếu vào trang chủ page-builder
    [Documentation]    testcase này để test tất cả các pattern ngoài các pattern mặc định của theme mới
    [Tags]    them_noi_dung    trang_chu_pb    retail     hotel     salon     dev    staging    live
    Đi đến page builder
    Kiểm tra đang ở trang chủ trong phần cài đặt trang
    Thêm tất cả pattern vào page builder bằng cách thêm nội dung
    [Teardown]    close all browsers

Thêm tất cả các pattern còn thiếu vào trang con liền bên dưới trang chủ page-builder
    [Documentation]    testcase này để test tất cả các pattern ngoài các pattern mặc định của theme mới
    [Tags]    them_noi_dung    trang_con_pb    retail     hotel     salon     dev    staging    live
    Đi đến page builder
    Chọn trang con liền bên dưới trang chủ trong phần cài đặt trang
    Thêm tất cả pattern vào page builder bằng cách thêm nội dung
    [Teardown]    close all browsers

*** Keywords ***
Kiểm tra click vào banner top trong màn preview sẽ mở đường dẫn trong tab mới
    [Arguments]    ${link}
    select frame    ${iframe_pb_preview}
    wait element and click    ${banner_top_image_preview}
    unselect frame
    @{windows}          get window handles
    switch window       ${windows}[1]
    ${url}    Get current URL
    should be equal    ${link}   ${url}
    switch window       ${windows}[0]