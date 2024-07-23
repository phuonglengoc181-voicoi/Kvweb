*** Settings ***
Resource           ../../Web/Page_builder/page_builder.robot
Resource           ../../Web/Page_builder/cai_dat_chung.robot
Resource           ../../Web/Page_builder/gioi_thieu.robot
Suite Setup        run keywords    Get BearerToken as suite variable    admin
...                AND    Áp dụng giao diện Tạp hóa MINIMARK
*** Variables ***

*** Test Cases ***
Bật/Tắt nhóm hàng hóa
    [Tags]    page_builder    pb_gioi_thieu    gioi_thieu_01    retail    dev    staging    live
    Đi đến page builder


*** Keywords ***
