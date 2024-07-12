*** Settings ***
Resource           ../../Web/Page_builder/page_builder.robot
Resource           ../../Web/Page_builder/cai_dat_chung.robot
Resource           ../../Web/Page_builder/dau_trang.robot
Suite Setup        run keywords    Get BearerToken as suite variable    admin
...                AND    Áp dụng giao diện Tạp hóa MINIMARK
*** Variables ***

*** Test Cases ***
Thay đổi bố cục đầu trang kiểu 1
    [Tags]    page_builder     dau_trang_01    retail    dev    staging    live
    Đi đến page builder
    Click menu đầu trang


*** Keywords ***


