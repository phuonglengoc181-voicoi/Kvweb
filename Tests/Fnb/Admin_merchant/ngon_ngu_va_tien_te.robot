*** Settings ***
Resource    ../../../Common/Lib/import.robot
Resource    ../../../Api/import_api.robot
Resource    ../../../Api/Fnb/api_access_fnb.robot
Resource    ../../../Web/Fnb/Admin_merchant/admin_merchant_fnb.robot
Resource    ../../../Web/Fnb/Admin_merchant/fnb_ngon_ngu_va_tien_te.robot
Resource    ../../../Web/Fnb/Web_order/web_order.robot
Resource    ../../../Web/Page_builder/page_builder.robot
Resource    ../../../Web/Page_builder/dau_trang.robot
Suite Setup        run keyword    Get accessToken login by FnB as suite variable    admin

*** Variables ***
${USD_first}                (//*[contains(text(),'$')])[1]
*** Test Cases ***
Ngôn ngữ và tiền tệ - check thay đổi và kiểm tra theme hiển thị ngôn ngữ + tiền tệ
    [Tags]    admin_fnb_v2     AD_FNB_03    FnB    dev    staging    live
    Chọn ngôn ngữ và tiền tệ
    Mở web-order    ${website}    ${browser}
    Kiểm tra website chỉ hiển thị 1 ngôn ngữ
    Chọn ngôn ngữ và tiền tệ    en
    reload page
    Kiểm tra website hiển thị button chọn ngôn ngữ trên header
    Chọn ngôn ngữ và tiền tệ    tien_te=USD
    reload page
    Click button thực đơn
    Kiểm tra website hiển thị tiền usd
    [Teardown]      run keywords    close all browsers    AND    Chọn ngôn ngữ và tiền tệ

*** Keywords ***
Kiểm tra website hiển thị tiền usd
    wait until page contains element    ${USD_first}    30s

Đổi bố cục đầu trang sang Đầu trang kiểu 1
    Đi đến page builder
    Click menu đầu trang
    Click button thay đổi bố cục hiển thị
    Chọn bố cục hiển thị là đầu trang kiểu 1
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công

Kiểm tra website hiển thị button chọn ngôn ngữ trên header
    ${check}    run keyword and return status    Kiểm tra website hiển thị button chọn ngôn ngữ
    run keyword if    '${check}'=='False'       run keywords     Đổi bố cục đầu trang sang Đầu trang kiểu 1    AND    Kiểm tra website hiển thị button chọn ngôn ngữ