*** Settings ***
Resource    ../../../Common/Lib/import.robot
Resource    ../../../Api/import_api.robot
Resource    ../../../Web/Retail/kvpos.robot
Resource    ../../../Web/Retail/danh_sach_bai_viet.robot
Suite Setup        run keywords    Get BearerToken as suite variable    admin
...                AND    Áp dụng giao diện Tạp hóa MINIMARK
*** Variables ***
*** Test Cases ***
Tạo - sửa - xóa danh sách bài viết
    [Tags]    kvpos     Pos_37      retail    dev    staging    live
    Đi đến màn hình admin merchant
    Click menu danh sách bài viết
    Tạo bài viết mới
    Kiểm tra hiển thị tên bài viết trong danh sách bài viết    ${ten_bai_viet}
    Sửa tên bài viết                                           ${ten_bai_viet}
    Kiểm tra hiển thị tên bài viết trong danh sách bài viết    ${ten_bai_viet_moi}
    Xóa bài viết theo tên bài viết                             ${ten_bai_viet_moi}
    Kiểm tra không có tên bài viết trong danh sách bài viết    ${ten_bai_viet_moi}
    [Teardown]    close all browsers

*** Keywords ***
Kiểm tra hiển thị tên bài viết trong danh sách bài viết
    [Arguments]    ${ten_bai_viet}
    wait until page finish loading
    wait until page contains element    //p[text()='${ten_bai_viet}']

Kiểm tra không có tên bài viết trong danh sách bài viết
    [Arguments]    ${ten_bai_viet}
    wait until page finish loading
    wait until page does not contain element       //p[text()='${ten_bai_viet}']