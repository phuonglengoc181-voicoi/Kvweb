*** Settings ***
Resource    ../../../Common/Lib/import.robot
Resource    ../../../Api/import_api.robot
Resource    ../../../Web/Retail/kvpos.robot
Resource    ../../../Web/Retail/theme.robot
Resource    ../../../Web/Kiot_viet/thiet_lap_website.robot
Resource    ../../../Web/Retail/gio_hang.robot
Resource    ../../../Web/Google_Analytics/realtime_report.robot
Resource    ../../../Web/Google_Analytics/dang_nhap_GA.robot
#Suite Setup        run keywords    Get BearerToken as suite variable    admin
#...                AND    Áp dụng giao diện Tạp hóa MINIMARK

*** Variables ***
${FnB_production}           Fnb [Production]
${Retail_production}        Retail [Production]

*** Test Cases ***
kv_mk_setting_public
    [Tags]    GA    live     kvpos_thiet_lap    kv_mk_setting_public
#    Đi đến iframe 'Thiết lập website'    ${RETAILER_NAME}     ${retailer_id}     ${bearertoken}
#    Ngừng xuất bản website
#    Xuất bản website
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${Retail_production}
    Vào menu Realtime
    Get event count by event name       page_view