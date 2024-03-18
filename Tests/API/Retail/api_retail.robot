*** Settings ***
Resource    ../../../Api/api_retail.robot
Resource    ../../../Api/import_api.robot
Suite Setup        run keyword    Get BearerToken as suite variable    admin
*** Test Cases ***
Get danh sách features của merchant
    [Tags]      api_retail_01      api_retail    api    retail    dev    staging    live
    API get danh sách theme retail

Get list features của merchant
    [Tags]      api_retail_02      api_retail    api    retail    dev    staging    live
    API get list theme retail

Get thông tin merchant và branch
    [Tags]      api_retail_03      api_retail    api    retail    dev    staging    live
    API get thông tin merchant và branch

Truyền thông tin merchant và branch
    [Tags]      api_retail_04      api_retail    api    retail    dev    staging    live
    API post thông tin merchant và branch

#Cập nhật trường current_step_onboarding
#    [Documentation]    chạy từ đầu lúc onboarding
#    [Tags]      api_retail_05      api_retail    api    retail    dev    staging    live
#    API cập nhật trường current_step_onboarding

#Cập nhật thông tin branch
#    [Documentation]    chạy từ đầu lúc onboarding
#    [Tags]      api_retail_06      api_retail    api    retail    dev    staging    live
#    API cập nhật thông tin branch

Lấy trạng thái đồng bộ
    [Tags]      api_retail_07      api_retail    api    retail    dev    staging    live
    API get trạng thái đồng bộ

Get danh sách popup
    [Tags]      api_retail_08      api_retail    api    retail    dev    staging    live
    API get danh sách popup

Kiểm tra trùng tên popup
    [Tags]      api_retail_09      api_retail    api    retail    dev    staging    live
    API kiểm tra trùng tên popup

Tạo mới popup
    [Tags]      api_retail_10      api_retail    api    retail    dev    staging    live
    API tạo mới popup
    API xóa popup       ${ten_popup}

Get chi tiết popup
    [Tags]      api_retail_11       api_retail_12      api_retail    api    retail    dev    staging    live
    API tạo mới popup
    API get chi tiết popup    ${ten_popup}
    API get chi tiết popup đang hoạt động dành cho theme
    [Teardown]    API xóa popup       ${ten_popup}

Cập nhật tên popup
    [Tags]      api_retail_13      api_retail    api    retail    dev    staging    live
    API tạo mới popup
    API cập nhật tên popup      ${ten_popup}
    [Teardown]    API xóa popup       ${ten_popup_moi}