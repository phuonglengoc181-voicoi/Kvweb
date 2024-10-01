*** Settings ***
Resource    ../../../Web/Retail/kvpos.robot
Resource    ../../../Web/Retail/admin_merchant_kho_giao_dien.robot
Suite Setup        run keyword    Get BearerToken as suite variable    admin
*** Variables ***

*** Test Cases ***
Trang trí cửa hàng - Kho giao diện - Theme đã áp dụng - Đúng ui, đúng luồng Xem thử từ theme detail
    [Tags]    kvpos     Pos_24    retail    dev    staging    live
    Đi đến màn hình admin merchant
    Click menu kho giao diện
    Kiểm tra đúng luồng theme đã áp dụng
    [Teardown]    close all browsers

Trang trí cửa hàng - Kho giao diện - Kiểm tra hiển thị đủ theme và đúng ngành hàng trên kho giao diện
    [Tags]    kvpos     Pos_24.1    retail    dev    staging    live
    Đi đến màn hình admin merchant
    Click menu kho giao diện
    Kiểm tra hiển thị đủ theme trên kho giao diện
    Kiểm tra các theme trên kho giao diện hiển thị ở đúng ngành hàng
    [Teardown]    close all browsers

Trang trí cửa hàng - Kho giao diện - Theme chưa áp dụng
    [Tags]    kvpos     Pos_25    Pos_26    retail    dev    staging    live
    Đi đến màn hình admin merchant
    Click menu kho giao diện
    Kiểm tra đúng luồng theme chưa áp dụng
    Kiểm tra đúng luồng áp dụng giao diện
    [Teardown]      run keywords    close all browsers
    ...    AND      Áp dụng giao diện Tạp hóa MINIMARK

Trang trí cửa hàng - Kho giao diện - Kiểm tra UI màn detail
    [Tags]    kvpos     Pos_25.1    retail    dev    staging    live
    Đi đến màn hình admin merchant
    Click menu kho giao diện
    Kiểm tra hiển thị đúng thông tin quảng cáo theme ở màn chi tiết theme trong chợ giao diện
    [Teardown]    close all browsers

Giao diện cửa hàng - Giao diện của tôi - Đúng ui, click Khám phá ngay về chợ giao diện
    [Tags]    kvpos     Pos_27    retail    dev    staging    live
    Đi đến màn hình admin merchant
    Click menu chỉnh sửa giao diện
    Kiểm tra hiển thị và click btn khám phá thêm về kho giao diện
    [Teardown]    close all browsers