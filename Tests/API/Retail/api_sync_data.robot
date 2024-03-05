*** Settings ***
Resource    ../../../Api/api_sync_data.robot
Resource    ../../../Api/import_api.robot
Suite Setup        run keyword    Get BearerToken as suite variable    admin
*** Test Cases ***
Get trạng thái đồng bộ
    [Tags]      api_sync_data_01      api_sync_data   api    retail    dev    staging    live
    API get trạng thái đồng bộ

Đồng bộ data mới từ retail
    [Tags]      api_sync_data_02      api_sync_data   api    retail    dev    staging    live
    API đồng bộ data mới từ retail


