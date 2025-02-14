*** Settings ***
Resource           ../../Web/Page_builder/page_builder.robot
Resource           ../../Web/Page_builder/cai_dat_chung.robot
Resource           ../../Web/Page_builder/gioi_thieu.robot
Suite Setup        run keyword    Get BearerToken as suite variable    admin
*** Variables ***
${mau_sac_chu_de_da_cam}        //div[@style="background-color: rgb(241, 91, 57);"]
${mau_da_cam}                   rgb(241, 91, 57)
${button_tao_bai_viet}                              //button[text()='Tạo bài viết']
${title_hinh_anh_dai_dien_bai_viet}                 //p[text()='Hình ảnh đại diện bài viết']
${noti}                                             //div[@class="tox-notifications-container"]
*** Test Cases ***
Check truy cập vào Page Build khi ngừng xuất bản website
    [Tags]    page_builder      cai_dat_chung     page_builder_01    retail     salon     hotel    dev    staging    live       system    smoke
    Đi đến màn hình admin merchant
    Kiểm tra website đang active và ấn ngừng xuất bản website
    Đi đến page builder
    Kiểm tra Page Builder hiển thị thông tin như bình thường để chỉnh sửa sau khi ngừng xuất bản website
    [Teardown]      run keywords    Đi đến màn hình admin merchant
...    AND    Xuất bản website
...    AND    close all browsers

Kiểm tra theme thay đổi màu sắc theo màu sắc chủ đề
#    [Tags]    page_builder     cai_dat_chung     page_builder_02.1    retail     salon     hotel    dev    staging    live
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
    Click button lưu nháp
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

Testcase f5 trang danh sách bài viết xử lý việc edit Blog bị hết hạn 1000 lần liên quan đến Tiny (admin merchant)
    [Tags]    f5        Tiny
    Đi đến màn hình admin merchant
    Click menu danh sách bài viết
    wait element and click          ${button_tao_bai_viet}
    wait until element is visible    ${title_hinh_anh_dai_dien_bai_viet}
    FOR    ${i}    IN RANGE    1500
        reload page
        sleep    3s
        ${check}    run keyword and return status    page should contain element    ${noti}
        run keyword if    ${check}    capture page screenshot
        exit for loop if    ${check}
    END
    capture page screenshot
    [Teardown]    close all browsers

*** Keywords ***
Kiểm tra Page Builder hiển thị thông tin như bình thường để chỉnh sửa sau khi ngừng xuất bản website
    Kiểm tra đang ở giao diện Page Builder
    wait until page contains element    ${iframe_pb_preview}    30s