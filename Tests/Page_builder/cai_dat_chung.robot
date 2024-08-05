*** Settings ***
Resource           ../../Web/Page_builder/page_builder.robot
Resource           ../../Web/Page_builder/cai_dat_chung.robot
Resource           ../../Web/Page_builder/gioi_thieu.robot
Suite Setup        run keyword    Get BearerToken as suite variable    admin
*** Variables ***
${mau_sac_chu_de_da_cam}        //div[@style="background-color: rgb(241, 91, 57);"]
${mau_da_cam}                   rgb(241, 91, 57)
*** Test Cases ***
Kiểm tra theme thay đổi màu sắc theo màu sắc chủ đề
#    [Tags]    page_builder     cai_dat_chung     page_builder_01    retail     salon     hotel    dev    staging    live
    Đi đến page builder
    Chọn màu sắc chủ đề trong page builder và kiểm tra theme thay đổi theo màu sắc vừa chọn    ${mau_sac_chu_de_da_cam}    ${mau_da_cam}
    [Teardown]    close all browsers

Kiểm tra tính năng xem trước trong Page Builder
    [Tags]    page_builder      cai_dat_chung     page_builder_02    retail     salon     hotel    dev    staging    live
    Đi đến page builder
    Kiểm tra đang ở giao diện Page Builder
    Click button xem trước
    Kiểm tra tính năng xem trước có hoạt động
    [Teardown]    close all browsers

Kiểm tra tính năng áp dụng trong Page Builder
    [Tags]    page_builder      cai_dat_chung     page_builder_03    retail     salon     hotel     dev    staging    live
    Đi đến page builder
    Kiểm tra đang ở giao diện Page Builder
    Click button áp dụng trong page builder
    [Teardown]    close all browsers

Kiểm tra tính năng lưu nháp trong Page Builder
    [Tags]    page_builder      cai_dat_chung     page_builder_04    retail     salon     hotel     dev    staging    live
    Đi đến page builder
    Kiểm tra đang ở giao diện Page Builder
    Click menu giới thiệu
    Click toggle bật tắt pattern giới thiệu
    Click button lưu
    [Teardown]    close all browsers

Kiểm tra tính năng chuyển giao diện PC/mobile trong Page Builder
    [Tags]    page_builder      cai_dat_chung     page_builder_05    retail     salon     hotel     dev    staging    live
    Đi đến page builder
    Kiểm tra đang ở giao diện Page Builder
    Kiểm tra tính năng button preview page builder giao diện PC
    Kiểm tra tính năng button preview page builder giao diện Mobile
    [Teardown]    close all browsers
