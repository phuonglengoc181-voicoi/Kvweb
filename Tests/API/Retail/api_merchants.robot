*** Settings ***
Resource    ../../../Api/api_merchants.robot
Resource    ../../../Api/import_api.robot
Suite Setup        run keyword    Get BearerToken as suite variable    admin
*** Test Cases ***
Get thông tin gói của merchant
    [Tags]      api_merchant_01    api      api_merchant    retail    dev    staging    live
    API get thông tin gói của merchant

Get thông tin gói của merchant (Theme)
    [Tags]      api_merchant_02    api      api_merchant    retail    dev    staging    live
    API get thông tin gói của merchant (Theme)

Get thông tin gói của merchant (Admin)
    [Tags]      api_merchant_03    api      api_merchant    retail    dev    staging    live
    API get thông tin gói của merchant (Admin)