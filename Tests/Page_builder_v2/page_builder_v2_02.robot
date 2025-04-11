*** Settings ***
Resource           ../../Web/Page_builder/page_builder.robot
Resource           ../../Web/Page_builder_v2/cai_dat_chung.robot
Resource           ../../Web/Page_builder_v2/cai_dat_trang.robot
Resource           ../../Web/Page_builder_v2/quan_ly_trang.robot
Suite Setup        run keyword    Get BearerToken as suite variable    admin
*** Variables ***

*** Test Cases ***
Kiểm tra Thêm trang mới trong Quản lý trang
    [Tags]    page_builder_v2     page_builder_v2_04    retail    fnb    salon    hotel    dev    staging    live
    Đi đến page builder