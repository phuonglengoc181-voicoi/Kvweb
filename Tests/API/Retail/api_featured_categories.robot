*** Settings ***
Resource    ../../../Api/api_featured_categories.robot
Resource    ../../../Api/import_api.robot
Suite Setup        run keyword    Get BearerToken as suite variable    admin

*** Variables ***
${ten_hh_kv}        Coca chai 500ml
${ten_hh_them}      sp mô tả
*** Test Cases ***
Get danh sách tất cả các danh mục nổi bật
    [Tags]      api_featured_categories_01      api_featured_categories    api    retail    dev    staging    live
    API get danh sách tất cả các danh mục nổi bật

Tạo mới một danh mục nổi bật
    [Tags]    api_featured_categories_02    api_featured_categories_05      api_featured_categories    api    retail    dev    staging    live
    API tạo mới một danh mục nổi bật              ${ten_hh_kv}
    API xóa danh mục nổi bật                      ${ten_danh_muc}

Get chi tiết danh mục nổi bật
    [Tags]    api_featured_categories_03      api_featured_categories    api    retail    dev    staging    live
    API tạo mới một danh mục nổi bật              ${ten_hh_kv}
    API get chi tiết danh mục nổi bật             ${ten_danh_muc}
    [Teardown]    API xóa danh mục nổi bật        ${ten_danh_muc}

Cập nhật danh mục nổi bật bằng cách thêm sản phẩm vào danh mục nổi bật
    [Tags]    api_featured_categories_04      api_featured_categories    api    retail    dev    staging    live
    API tạo mới một danh mục nổi bật                       ${ten_hh_kv}
    API cập nhật thêm sản phẩm vào danh mục nổi bật        ${ten_danh_muc}    ${ten_hh_them}
    [Teardown]    API xóa danh mục nổi bật                 ${ten_danh_muc}

Bật tắt danh mục nổi bật
    [Tags]    api_featured_categories_06      api_featured_categories    api    retail    dev    staging    live
    API tạo mới một danh mục nổi bật            ${ten_hh_kv}
    API bật tắt danh mục nổi bật                ${ten_danh_muc}
    [Teardown]    API xóa danh mục nổi bật      ${ten_danh_muc}

Thay đổi thứ tự hiển thị của các danh mục nổi bật
    [Tags]    api_featured_categories_07      api_featured_categories    api    retail    dev    staging    live
    API thay đổi thứ tự hiển thị của các danh mục nổi bật    ten_danh_muc_noi_bat
