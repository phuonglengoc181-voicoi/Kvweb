*** Settings ***
Resource           ../../../Web/Retail/kvpos.robot
Suite Setup        run keyword    Get BearerToken as suite variable    admin


*** Variables ***
${text_thong_bao_dang_dong_bo}             //*[text()='Quá trình đồng bộ đang được xử lý. Vui lòng kiểm tra lại sau']
*** Test Cases ***
Check iframe trên MHQL
    [Tags]    admin_hotel     admin_salon    admin_booking_01    hotel    salon    dev    staging    live    smoke
    Đi đến màn hình admin merchant
    Kiểm tra vào được iframe thành công
    [Teardown]    close all browsers
