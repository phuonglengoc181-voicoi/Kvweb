*** Settings ***
Resource    ../../../Api/api_landing_page.robot
Resource    ../../../Api/import_api.robot
Suite Setup        run keyword    Get BearerToken as suite variable    admin
*** Test Cases ***
Get danh sách theme
    [Tags]      api_landing_page_01      api_landing_page    api    retail    dev    staging    live
    API get danh sách theme

Get thông tin chi tiết theme
    [Tags]      api_landing_page_02      api_landing_page    api    retail    dev    staging    live
    API get thông tin chi tiết theme        Mỹ phẩm chính hãng Saki