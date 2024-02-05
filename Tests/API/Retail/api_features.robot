*** Settings ***
Resource    ../../../Api/api_features.robot
Resource    ../../../Api/import_api.robot
Suite Setup        run keyword    Get BearerToken as suite variable    admin

*** Variables ***
${ten_hh_kv}        Coca chai 500ml
${ten_hh_them}      sp mô tả

#social chat
*** Test Cases ***
Get danh sách features của merchant
    [Tags]      api_features_01      api_featured    api    retail    dev    staging    live
    API get danh sách features của merchant

Get chi tiết thông tin về feature
    [Tags]      api_features_02      api_featured    api    retail    dev    staging    live
    API get chi tiết thông tin về feature

Get chi tiết thông tin về feature
    [Tags]      api_features_03      api_featured    api    retail    staging    live
    API update thông tin của feature cửa hàng kvweb

Lấy thông tin chi tiết feature của merchant cho theme retail
    [Tags]      api_features_04      api_featured    api    retail    staging    live
    API lấy thông tin chi tiết feature của merchant cho Theme Retail
