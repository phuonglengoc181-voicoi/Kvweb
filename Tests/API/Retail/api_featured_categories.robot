*** Settings ***
Resource    ../../../Api/api_featured_categories.robot
Resource    ../../../Api/import_api.robot
Suite Setup        run keyword    Get BearerToken as suite variable    admin

*** Variables ***
${ten_hh_kv}        Coca chai 500ml
*** Test Cases ***
Get danh sách tất cả các danh mục nổi bật
    [Tags]      featured_categories_01      featured_categories    api    retail    dev    staging    live
    API get danh sách tất cả các danh mục nổi bật

Tạo mới một danh mục nổi bật
    [Tags]    featured_categories_02      featured_categories    api    retail    dev    staging    live
    API tạo mới một danh mục nổi bật        ${ten_hh_kv}

Get chi tiết danh mục nổi bật
    [Tags]    featured_categories_03      featured_categories    api    retail    dev    staging    live
    API tạo mới một danh mục nổi bật        ${ten_hh_kv}
    API get chi tiết danh mục nổi bật       ${ten_danh_muc}