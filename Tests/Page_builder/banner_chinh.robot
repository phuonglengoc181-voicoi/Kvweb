*** Settings ***
Resource           ../../Web/Page_builder/page_builder.robot
Resource           ../../Web/Page_builder/cai_dat_chung.robot
Resource           ../../Web/Page_builder/banner_chinh.robot

Suite Setup        run keywords    Get BearerToken as suite variable    admin
...                AND    Áp dụng giao diện Tạp hóa MINIMARK
*** Variables ***
${anh_1}                            //img[@alt="ảnh 1"]
${anh_small_1}                      //img[@alt="ảnh small 1"]
${anh_small_2}                      //img[@alt="ảnh small 2"]

*** Test Cases ***
Thay đổi bố cục banner tổng hợp 1
    [Tags]    page_builder    pb_banner_chinh    banner_chinh_01    retail    dev    staging    live
    Đi đến page builder
    Click menu banner chính
    Chọn bố cục hiển thị là banner tổng hợp 1
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[1]

*** Keywords ***
Kiểm tra website hiển thị banner chính là banner tổng hợp 1
    ${property_value}    Get CSS Property Value    ${anh_1}    height
    should contain    ${property_value}    372

