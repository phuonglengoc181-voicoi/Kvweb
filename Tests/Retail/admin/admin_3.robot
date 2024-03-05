*** Settings ***
Resource    ../../../Common/Lib/import.robot
Resource    ../../../Api/import_api.robot
Resource    ../../../Web/Retail/admin.robot
Resource    ../../../Web/Kiot_viet/dang_nhap.robot
Resource    ../../../Web/Kiot_viet/thiet_lap_website.robot
Resource    ../../../Web/Retail/gio_hang.robot
Suite Setup        run keywords    Get BearerToken as suite variable    admin
...                AND    Áp dụng giao diện Tạp hóa MINIMARK
...                AND    Kiểm tra hàng hóa KV đã được tạo     ${ma_hh_het_hang}     ${ten_hh_het_hang}     Nước ngọt    7000    1000    0
*** Variables ***
${ten_hh_dich_vu}       Coca dịch vụ
${ten_hh_het_hang}      Pepsi chai 390ml
${ma_hh_het_hang}       pepsi390
${ten_hh_km_web}        Chai nước km web
${ma_hh_km_web}         chaikmweb
*** Test Cases ***
Check gian hàng đã xuất bản - On/off btn còn hàng trong kho
    [Tags]    admin     AD_26    retail    dev    staging    live
    Đi đến iframe 'Thiết lập website'    ${RETAILER_NAME}     ${retailer_id}     ${bearertoken}
    Mở Thiết lập hàng hóa hiển thị lên website
    Tắt thiết lập cho phép khách đặt mua khi hết hàng
    Bật thiết lập Ẩn hàng hóa đã hết lên website
    Mở website                                                                          ${website}    ${browser}
    Nhập tìm kiếm hàng hóa và kiểm tra không có sản phẩm muốn tìm kiếm được hiển thị    ${ten_hh_het_hang}
    [Teardown]    close all browsers

Check gian hàng đã xuất bản - On/off btn Cho phép đặt hàng khi hết tồn
    [Tags]    admin     AD_27    retail    dev    staging    live
    Thiết lập hiển thị hàng hóa và đặt hàng
    Mở website      ${website}    ${browser}
    Chọn mua sản phẩm tìm kiếm và kiểm tra sản phẩm đã được thêm vào giỏ hàng             ${ten_hh_het_hang}
    Tích chọn hàng hóa mua trong giỏ hàng theo tên sản phẩm                               ${ten_hh_het_hang}
    Click mua hàng và kiểm tra hiển thị màn hình xác nhận đơn hàng
    Đi đến trang chủ
    Chọn mua sản phẩm tìm kiếm và kiểm tra sản phẩm đã được thêm vào giỏ hàng             ${ten_hh_het_hang}
    Thiết lập hiển thị hàng hóa và đặt hàng    true    false
    Đi đến trang chủ
    Nhập tìm kiếm hàng hóa và kiểm tra không có sản phẩm muốn tìm kiếm được hiển thị      ${ten_hh_het_hang}
    Click vào menu giỏ hàng
    Kiểm tra hiển thị sản phẩm không có sẵn trong giỏ hàng                                ${ten_hh_het_hang}
    [Teardown]    close all browsers

Check gian hàng đã xuất bản - Đồng bộ thủ công
    [Tags]    admin     AD_28    retail    dev    staging    live
    Đi đến iframe 'Thiết lập website'    ${RETAILER_NAME}     ${retailer_id}     ${bearertoken}
    Click đồng bộ và kiểm tra đồng bộ đang xử lý
    [Teardown]    close all browsers

Check gian hàng đã xuất bản - Chọn bảng giá
    [Tags]    admin     AD_29    retail    dev    staging    live
    Tạo bảng giá mới áp dụng toàn bộ hệ thống
    Get id hàng hóa theo mã hàng hóa                    ${ma_hh_km_web}
    Thêm mới hàng hóa vào bảng giá qua API              ${ten_bang_gia}      ${ma_hh_km_web}
    Đi đến iframe 'Thiết lập website'                   ${RETAILER_NAME}     ${retailer_id}     ${bearertoken}
    Chọn bảng giá khuyến mại trong iframe               ${ten_bang_gia}
    Mở website                                          ${website}    ${browser}
    Nhập tìm kiếm hàng hóa và kiểm tra hiển thị đúng kết quả                ${ten_hh_km_web}
    Click sản phẩm tìm kiếm và kiểm tra hiển thị màn detail của sản phẩm    ${ten_hh_km_web}
    Kiểm tra hiển thị giá khuyến mại, gạch giá bán      ${ten_hh_km_web}     ${%_khuyen_mai}
    [Teardown]    run keywords    close all browsers
    ...    AND    Xóa bảng giá qua API                  ${ten_bang_gia}

*** Keywords ***
Chọn bảng giá khuyến mại trong iframe
    [Arguments]    ${ten_bang_gia}
    click element                       ${dropdown_list_chon_bang_gia_km}
    scroll element into view            //li[text()="${ten_bang_gia}"]
    wait element and click              //li[text()="${ten_bang_gia}"]
    Maximize Browser Window
    wait element and click              ${button_luu_thay_doi}
    Capture Page Screenshot
