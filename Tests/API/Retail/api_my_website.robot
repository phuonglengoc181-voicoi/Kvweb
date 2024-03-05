*** Settings ***
Resource    ../../../Api/api_my_website.robot
Resource    ../../../Api/import_api.robot
Suite Setup        run keyword    Get BearerToken as suite variable    admin
*** Test Cases ***
Lấy thông tin seo theo page
    [Tags]      api_my_website_01      api_my_website   api    retail    dev    staging    live
    API lấy Infomation of my website