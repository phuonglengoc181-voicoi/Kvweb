*** Settings ***
Resource    ../../Common/Lib/import.robot
*** Keywords ***
Mở website
    [Arguments]    ${url}    ${browser}
    Open browser url       ${url}    ${browser}
    wait until page finish loading

Kiểm tra giao diện hiển thị đúng UI
    Kiểm tra banner top hiển thị đúng UI
    Kiểm tra header hiển thị đúng UI
    Kiểm tra banner main hiển thị đúng UI
    Kiểm tra pattern service hiển thị đúng UI
    Kiểm tra pattern list brand hiển thị đúng UI
    Kiểm tra pattern product list hiển thị đúng UI
    Kiểm tra banner sub hiển thị đúng UI
    Kiểm tra footer hiển thị đúng UI

Kiểm tra banner top hiển thị đúng UI
    element should be visible     ${muibox_root_banner_top}
    ${width}	${height}    Get Element Size        ${muibox_root_banner_top}
    should be equal as strings    ${width}    333
    should be equal as strings    ${height}    36

Kiểm tra header hiển thị đúng UI
    element should be visible     ${muibox_root_header}
    ${width}	${height}    Get Element Size        ${muibox_root_header}
    should be equal as strings    ${width}    1903
    should be equal as strings    ${height}    104

Kiểm tra banner main hiển thị đúng UI
    element should be visible     ${muibox_root_banner_main}
    ${width}	${height}    Get Element Size        ${muibox_root_banner_main}
    should be equal as strings    ${width}    1903
    should be equal as strings    ${height}    640

Kiểm tra pattern service hiển thị đúng UI
    element should be visible     ${muibox_root_service}
    ${width}	${height}    Get Element Size        ${muibox_root_service}
    should be equal as strings    ${width}    1903
    should be equal as strings    ${height}    166

Kiểm tra pattern list brand hiển thị đúng UI
    element should be visible     ${muibox_root_list_brand}
    ${width}	${height}    Get Element Size        ${muibox_root_list_brand}
    should be equal as strings    ${width}    1120
    should be equal as strings    ${height}    110

Kiểm tra pattern product list hiển thị đúng UI
    element should be visible     ${muibox_root_product_list}
    ${width}	${height}    Get Element Size        ${muibox_root_product_list}
    should be equal as strings    ${width}    1903
    should be equal as strings    ${height}    986

Kiểm tra banner sub hiển thị đúng UI
    element should be visible     ${muibox_root_banner_sub}
    ${width}	${height}    Get Element Size        ${muibox_root_banner_sub}
    should be equal as strings    ${width}    1903
    should be equal as strings    ${height}    164

Kiểm tra footer hiển thị đúng UI
    element should be visible     ${muibox_root_footer}
    ${width}	${height}    Get Element Size        ${muibox_root_footer}
    should be equal as strings    ${width}    1903
    should be equal as strings    ${height}    190

*** Variables ***
${textbox_tim_kiem_san_pham}        //input[@placeholder="Tìm kiếm sản phẩm"]
${button_tim_kiem}                  //button[text()="Tìm kiếm"]
${button_danh_muc_san_pham}         //button[text()="Danh mục sản phẩm"]
${logo}                             ///div[contains(@class,"MuiBox-root")]/img[contains(@style,"box-sizing: border-box")]
${banner_main}                      //div[@class="swiper-slide swiper-slide-active"]
${muibox_root_banner_top}           //input[@placeholder="Tìm kiếm sản phẩm"]/ancestor::div[contains(@class,"MuiBox-root")][last()]/preceding-sibling::div
${muibox_root_header}               //input[@placeholder="Tìm kiếm sản phẩm"]/ancestor::div[contains(@class,"MuiBox-root")][last()]
${muibox_root_banner_main}          //div[@class="swiper-slide swiper-slide-active"]/ancestor::div[contains(@class,"MuiBox-root")][last()]
${muibox_root_service}              //input[@placeholder="Tìm kiếm sản phẩm"]/ancestor::div[contains(@class,"MuiBox-root")][last()]/following-sibling::div[2]
${muibox_root_list_brand}           //input[@placeholder="Tìm kiếm sản phẩm"]/ancestor::div[contains(@class,"MuiBox-root")][last()]/following-sibling::div[3]
${muibox_root_product_list}         //input[@placeholder="Tìm kiếm sản phẩm"]/ancestor::div[contains(@class,"MuiBox-root")][last()]/following-sibling::div[4]
${muibox_root_banner_sub}           //input[@placeholder="Tìm kiếm sản phẩm"]/ancestor::div[contains(@class,"MuiBox-root")][last()]/following-sibling::div[5]
${muibox_root_footer}               //input[@placeholder="Tìm kiếm sản phẩm"]/ancestor::div[contains(@class,"MuiBox-root")][last()]/following-sibling::div[6]

