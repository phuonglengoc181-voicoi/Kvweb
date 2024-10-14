*** Settings ***
Resource    ../../../Common/Lib/import.robot
Resource    ../../../Api/import_api.robot
Resource    ../../../Web/Retail/kvpos.robot
Resource    ../../../Web/Retail/danh_muc_bai_viet.robot
Suite Setup        run keywords    Get BearerToken as suite variable    admin
...                AND    Áp dụng giao diện Tạp hóa MINIMARK
*** Variables ***
${ten_nhom_hang_thuoc_la}                   Thuốc lá
${ten_nhom_hang_nuoc_ngot}                  Nước ngọt
${ma_hh_kv}                                 coca390
${ten_hh_kv}                                Coca chai 390ml
${ma_hh_het_hang}                           pepsi390
${ten_hh_het_hang}                          Pepsi chai 390ml
*** Test Cases ***
Tạo danh mục bài viết
    [Tags]    kvpos     Pos_36      retail    dev    staging    live
    Đi đến màn hình admin merchant
    Click menu danh mục bài viết
    Tạo danh mục bài viết
    Kiểm tra hiển thị tên danh mục trong danh mục bài viết  ${ten_danh_muc}
    Sửa danh mục bài viết theo tên danh mục                 ${ten_danh_muc}
    Kiểm tra hiển thị tên danh mục trong danh mục bài viết  ${ten_danh_muc_moi}
    Xóa danh mục bài viết theo tên danh mục                 ${ten_danh_muc_moi}
    Kiểm tra không có tên danh mục trong danh mục bài viết  ${ten_danh_muc_moi}
    [Teardown]    close all browsers

*** Keywords ***
Kiểm tra hiển thị tên danh mục trong danh mục bài viết
    [Arguments]    ${ten_danh_muc}
    wait until page contains element    //p[text()='${ten_danh_muc}']

Kiểm tra không có tên danh mục trong danh mục bài viết
    [Arguments]    ${ten_danh_muc}
    wait until page does not contain element       //p[text()='${ten_danh_muc}']