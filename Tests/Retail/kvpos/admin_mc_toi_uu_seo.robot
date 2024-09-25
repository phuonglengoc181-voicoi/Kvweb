*** Settings ***
Resource    ../../../Web/Retail/kvpos.robot
Resource    ../../../Web/Retail/theme.robot
Resource    ../../../Web/Retail/seo.robot
Suite Setup        run keyword    Get BearerToken as suite variable    admin
*** Variables ***

*** Test Cases ***
Tối ưu SEO - Check hiển thị - Đúng UI
    [Tags]    kvpos     Pos_32    retail    dev    staging    live
    Đi đến màn hình admin merchant
    Click menu tối ưu seo
    Check hiển thị đúng UI màn tối ưu SEO
    Click button trang chủ thiết lập SEO
    Check hiển thị đúng UI màn thiết lập SEO
    [Teardown]    close all browsers

Tối ưu SEO - Thiết lập SEO - Chỉnh sửa tiêu đề
    [Tags]    kvpos     Pos_33    retail    dev    staging    live
    Đi đến màn hình admin merchant
    Click menu tối ưu seo
    Click button trang chủ thiết lập SEO
    Sửa tiêu đề liên kết seo
    Kiểm tra tiêu đề liên kết seo thay đổi theo ở 3 vị trí demo trong phần thiết lập seo    ${text_tieu_de_lien_ket}
    Sửa mô tả liên kết seo
    Kiểm tra mô tả liên kết seo thay đổi theo ở 2 vị trí demo trong phần thiết lập seo      ${text_mo_ta_lien_ket}
    Click button lưu thay đổi seo
    Mở website      ${website}    ${browser}
    Kiểm tra tiêu đề liên kết hiển thị trên title tab trình duyệt web khi mở website        ${text_tieu_de_lien_ket}
    [Teardown]    close all browsers

*** Keywords ***
Kiểm tra tiêu đề liên kết hiển thị trên title tab trình duyệt web khi mở website
    [Arguments]    ${text_tieu_de_lien_ket}
    @{window_titles}      get window titles
    should be equal    ${window_titles}[0]      ${text_tieu_de_lien_ket}