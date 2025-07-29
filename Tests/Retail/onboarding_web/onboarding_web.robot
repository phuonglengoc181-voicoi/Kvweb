*** Settings ***
Resource    ../../../Common/Lib/import.robot
Resource    ../../../Api/import_api.robot
Resource    ../../../Web/Retail/kvpos.robot
Resource    ../../../Web/Retail/admin_merchant_danh_sach_san_pham.robot
Resource    ../../../Web/Retail/theme.robot
Resource    ../../../Web/Retail/onboarding_web.robot
Suite Setup        run keyword    Get BearerToken as suite variable    admin

*** Variables ***
${ten_theme_onboarding}             null
${ten_hh_combo}                     combo test onboarding
${ma_hh_combo}                      combotestonboarding
${ten_hh_dich_vu}                   hh dịch vụ onboarding
${ma_hh_dich_vu}                    hhdichvuonboarding
*** Test Cases ***
Kiểm tra luồng Onboard Website và Kiểm tra truy cập website thành công
    [Tags]     Onboarding    Onboarding_01    retail    salon   hotel    dev    staging    live
    Reset merchant về trạng thái chưa onboard      ${merchant_name}       ${platform}
    Đi đến màn hình admin merchant
    Click button khởi tạo ngay
    Click button tiếp tục ở màn hình Bạn kinh doanh mặt hàng gì?
    Click button tùy chỉnh từ mẫu có sẵn
    Click button tiếp theo ở màn hình nhập tên cửa hàng
    Chọn 1 theme bất kỳ làm giao diện website và click button hoàn thành
    Chờ load xong màn đồng bộ dữ liệu
    Kiểm tra bắn ra newtab hiển thị toast website của bạn đã sẵn sàng
    Xuất bản website
    @{windows}                          get window handles
    switch window                       ${windows}[0]
    Kiểm tra hiển thị và tắt popup nâng cấp website với 200 mẫu giao diện mới
    Kiểm tra hiển thị và tắt popup 94% shop có lượt truy cập cao
    Click button xem website và kiểm tra kích hoạt website thành công
    [Teardown]    close all browsers

Kiểm tra đồng bộ tất cả sản phẩm sau khi Onboard Website
    [Tags]     Onboarding     Onboarding_sync_branch    retail    dev    staging    live
    ${dict_product_retail}    Tạo Dics thông tin tên hàng hóa + giá bán trong phần danh mục hàng hóa Retail
    Reset merchant về trạng thái chưa onboard      ${merchant_name}       ${platform}
    Đi đến màn hình admin merchant
    Click button khởi tạo ngay
    Click button tiếp tục ở màn hình Bạn kinh doanh mặt hàng gì?
    Click button tùy chỉnh từ mẫu có sẵn
    Click button tiếp theo ở màn hình nhập tên cửa hàng
    Chọn 1 theme bất kỳ làm giao diện website và click button hoàn thành
    Chờ load xong màn đồng bộ dữ liệu
    Kiểm tra bắn ra newtab hiển thị toast website của bạn đã sẵn sàng
    Xuất bản website
    @{windows}                          get window handles
    switch window                       ${windows}[0]
    Kiểm tra hiển thị và tắt popup nâng cấp website với 200 mẫu giao diện mới
    Kiểm tra hiển thị và tắt popup 94% shop có lượt truy cập cao
    Click button xem website và kiểm tra kích hoạt website thành công
    ${dict_product_kvw}    Tạo Dics thông tin tên hàng hóa + giá bán trong phần danh sách hàng hóa Admin Merchant
    Kiểm tra đã đồng bộ hết tất cả sản phẩm ngay sau khi Onboard Website    ${dict_product_retail}    ${dict_product_kvw}
    [Teardown]    close all browsers

Kiểm tra ẩn hàng combo và dịch vụ sau khi Onboard Website
    [Documentation]    case này cancel https://citigo.atlassian.net/browse/M2-19097
#    [Tags]     Onboarding     Onboarding_02    retail    dev    staging    live
    Reset merchant về trạng thái chưa onboard      ${merchant_name}       ${platform}
    Đi đến màn hình admin merchant
    Click button khởi tạo ngay
    Click button tiếp tục ở màn hình Bạn kinh doanh mặt hàng gì?
    Click button tùy chỉnh từ mẫu có sẵn
    Click button tiếp theo ở màn hình nhập tên cửa hàng
    Chọn 1 theme bất kỳ làm giao diện website và click button hoàn thành
    Chờ load xong màn đồng bộ dữ liệu
    Kiểm tra bắn ra newtab hiển thị toast website của bạn đã sẵn sàng
    Xuất bản website
    @{windows}                          get window handles
    switch window                       ${windows}[0]
    Kiểm tra hiển thị và tắt popup nâng cấp website với 200 mẫu giao diện mới
    Kiểm tra hiển thị và tắt popup 94% shop có lượt truy cập cao
    Click menu danh sách hàng hóa
    Tìm kiếm sản phẩm trong màn hình danh sách sản phẩm     ${ma_hh_combo}            ${ten_hh_combo}
    Kiểm tra hàng hóa đang ẩn trong bảng danh sách hàng hóa    ${ten_hh_combo}
    Tìm kiếm sản phẩm trong màn hình danh sách sản phẩm     ${ma_hh_dich_vu}            ${ten_hh_dich_vu}
    Kiểm tra hàng hóa đang ẩn trong bảng danh sách hàng hóa    ${ten_hh_dich_vu}
    [Teardown]    close all browsers

*** Keywords ***
Tạo Dics thông tin tên hàng hóa + giá bán trong phần danh mục hàng hóa Retail
    ${response}     Lấy tất cả thông tin sản phẩm trong phần danh mục hàng hóa Retail
    ${list_product_name_retail}      get value from json    ${response.json()}     $.Data..FullName
    log    ${list_product_name_retail}
    ${list_product_price_retail}      get value from json    ${response.json()}     $.Data..BasePrice
    log    ${list_product_price_retail}
    ${length}       get length    ${list_product_name_retail}
    ${dict_product_retail}    Create Dictionary
    FOR    ${i}    IN RANGE    ${length}
        Set To Dictionary    ${dict_product_retail}    ${list_product_name_retail}[${i}]    ${list_product_price_retail}[${i}]
    END
    log    ${dict_product_retail}
    [Return]    ${dict_product_retail}

Tạo Dics thông tin tên hàng hóa + giá bán trong phần danh sách hàng hóa Admin Merchant
    ${response}    API get products list
    ${list_product_name_kvw}      get value from json    ${response.json()}    $.data.products..listProductSKU..long_name
    log    ${list_product_name_kvw}
    ${list_product_price_kvw}      get value from json    ${response.json()}    $.data.products..listProductSKU..price
    log    ${list_product_price_kvw}
    ${length}       get length    ${list_product_name_kvw}
    ${dict_product_kvw}    Create Dictionary
    FOR    ${i}    IN RANGE    ${length}
        Set To Dictionary    ${dict_product_kvw}    ${list_product_name_kvw}[${i}]    ${list_product_price_kvw}[${i}]
    END
    log    ${dict_product_kvw}
    [Return]    ${dict_product_kvw}

Kiểm tra đã đồng bộ hết tất cả sản phẩm ngay sau khi Onboard Website
    [Arguments]    ${dict_product_retail}       ${dict_product_kvw}
    Should Be Equal     ${dict_product_retail}    ${dict_product_kvw}




