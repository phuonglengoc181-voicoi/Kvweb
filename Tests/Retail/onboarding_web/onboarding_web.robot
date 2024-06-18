*** Settings ***
Resource    ../../../Common/Lib/import.robot
Resource    ../../../Api/import_api.robot
Resource    ../../../Web/Retail/kvpos.robot
Resource    ../../../Web/Retail/theme.robot
Resource    ../../../Web/Retail/onboarding_web.robot
Suite Setup        run keyword    Get BearerToken as suite variable    admin

*** Variables ***

*** Test Cases ***
Kiểm tra luồng Onboard Website
    [Tags]     Onboarding    Onboarding_01    retail    dev    staging    live
    Reset merchant về trạng thái chưa onboard      ${RETAILER_NAME}       retail
    Đi đến màn hình admin merchant      ${bearertoken}
    Click button tạo website
    Click button tiếp theo ở màn hình nhập tên cửa hàng
    Chọn 1 theme bất kỳ làm giao diện website
