*** Settings ***
Resource    ../../../Api/api_seo.robot
Resource    ../../../Api/import_api.robot
Suite Setup        run keyword    Get BearerToken as suite variable    admin
*** Test Cases ***
Lấy thông tin seo theo page
    [Tags]      api_seo_01      api_seo   api    retail    dev    staging    live
    API lấy thông tin seo theo page

Cập nhật thông tin seo theo page
    [Tags]      api_seo_02      api_seo   api    retail    dev    staging    live
    API cập nhật thông tin seo theo page     mo_ta=đây là mô tả seo