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
    page should contain element     ${muibox_root_banner_top}
    ${width}	${height}    Get Element Size        ${muibox_root_banner_top}
    should be equal as strings    ${width}    333
    should be equal as strings    ${height}    36

Kiểm tra header hiển thị đúng UI
    page should contain element     ${muibox_root_header}
    ${width}	${height}    Get Element Size        ${muibox_root_header}
    should be equal as strings    ${width}    1903
    should be equal as strings    ${height}    104

Kiểm tra banner main hiển thị đúng UI
    page should contain element     ${muibox_root_banner_main}
    ${width}	${height}    Get Element Size        ${muibox_root_banner_main}
    should be equal as strings    ${width}    1903

Kiểm tra pattern service hiển thị đúng UI
    page should contain element     ${muibox_root_service}
    ${width}	${height}    Get Element Size        ${muibox_root_service}
    should be equal as strings    ${width}    1903

Kiểm tra pattern list brand hiển thị đúng UI
    page should contain element     ${muibox_root_list_brand}
    ${width}	${height}    Get Element Size        ${muibox_root_list_brand}
    should be equal as strings    ${height}    110

Kiểm tra pattern product list hiển thị đúng UI
    page should contain element     ${muibox_root_product_list}
    ${width}	${height}    Get Element Size        ${muibox_root_product_list}
    should be equal as strings    ${width}    1903

Kiểm tra banner sub hiển thị đúng UI
    page should contain element     ${muibox_root_banner_sub}
    ${width}	${height}    Get Element Size        ${muibox_root_banner_sub}
    should be equal as strings    ${width}    1903

Kiểm tra footer hiển thị đúng UI
    page should contain element     ${muibox_root_footer}
    ${width}	${height}    Get Element Size        ${muibox_root_footer}
    should be equal as strings    ${width}    1903
    should be equal as strings    ${height}    190

Click xem tất cả trong danh mục sản phẩm "nước ngọt"
    mouse over                      ${button_danh_muc_san_pham}
    mouse over                      ${danh_muc_sp_nuoc_ngot}
    wait element and click          ${button_xem_tat_ca_nuoc_ngot}
    Wait for element to appear on page     ${category_trang_chu_nuoc_ngot}

Nhập tìm kiếm hàng hóa và kiểm tra hiển thị đúng kết quả
    [Arguments]    ${ten_sp}
    wait element and input text             ${textbox_tim_kiem_san_pham}     ${ten_sp}
    wait element and click                  ${button_tim_kiem}
    wait until page finish loading
    page should contain element             //p[text()="Kết quả tìm kiếm"]
    page should contain element             //p[text()="${ten_sp}"]/ancestor::div[contains(@class,"MuiGrid-root MuiGrid-item")]//button[text()="Chọn mua"]

Click sản phẩm tìm kiếm và kiểm tra hiển thị màn detail của sản phẩm
    [Arguments]    ${ten_sp}
    wait element and click                  //p[text()="${ten_sp}"]/preceding-sibling::div
    Wait for element to appear on page      //p[text()="${ten_sp}"]/ancestor::li/preceding-sibling::li//p[text()="Trang chủ"]
    Wait for element to appear on page      //p[text()="${ten_sp}"]/parent::div/following-sibling::div//button[text()="Thêm giỏ hàng"]

Chọn mua sản phẩm tìm kiếm và kiểm tra sản phẩm đã được thêm vào giỏ hàng
    [Arguments]    ${ten_sp}
    Nhập tìm kiếm hàng hóa và kiểm tra hiển thị đúng kết quả        ${ten_sp}
    wait element and click    //p[text()="${ten_sp}"]/ancestor::div[contains(@class,"MuiGrid-root MuiGrid-item")]//button[text()="Chọn mua"]
    Wait for element to appear on page      ${toast_sp_duoc_them_vao_gio_hang}
    wait element and click    ${menu_gio_hang}
    Wait for element to appear on page      //p[text()="${ten_sp}"]

Tìm kiếm gần đây và kiểm tra hiển thị đúng kết quả
    [Documentation]    truyền vào text đã tìm kiếm trước đó
    [Arguments]     ${text_tim_kiem_gan_day}
    go to   ${website}
    wait until page finish loading
    wait element and click              ${textbox_tim_kiem_san_pham}
    page should contain element         ${title_tim_kiem_gan_day}
    page should contain element         //p[text()="Tìm kiếm gần đây"]/parent::div/following-sibling::div//p[text()="${text_tim_kiem_gan_day}"]

CLick Tìm kiếm phổ biến và kiểm tra hiển thị danh sách hàng hóa thuộc danh mục đã chọn
    wait element and click              ${textbox_tim_kiem_san_pham}
    wait element and click              ${tim_kiem_pho_bien_nuoc_ngot}
    wait until page finish loading
    page should contain element             //p[text()="Kết quả tìm kiếm"]
    page should contain element             //p[text()="Coca chai 390ml"]/ancestor::div[contains(@class,"MuiGrid-root MuiGrid-item")]//button[text()="Chọn mua"]

Kiểm tra hiển thị đúng thông tin gian hàng được đồng bộ qua giống với thông tin ở admin merchant
    [Arguments]    ${address}       ${phone}
    scroll element into view    ${muibox_root_footer}
    page should contain element    //p[text()="${address}"]
    ${sdt}    wait element and get text      //p[text()="1A yet kieu, Phường Cửa Đông, Hà Nội - Quận Hoàn Kiếm"]/parent::div/following-sibling::div/p

*** Variables ***
${menu_gio_hang}                        //span/following-sibling::p[text()="Giỏ hàng"]
${toast_sp_duoc_them_vao_gio_hang}      //p[text()="Sản phẩm được thêm vào giỏ hàng"]
${title_tim_kiem_gan_day}               //p[text()="Tìm kiếm gần đây"]
${textbox_tim_kiem_san_pham}            //input[@placeholder="Tìm kiếm sản phẩm"]
${button_tim_kiem}                      //button[text()="Tìm kiếm"]
${button_danh_muc_san_pham}             //button[text()="Danh mục sản phẩm"]
${logo}                                 ///div[contains(@class,"MuiBox-root")]/img[contains(@style,"box-sizing: border-box")]
${banner_main}                          //div[@class="swiper-slide swiper-slide-active"]
${muibox_root_banner_top}               //input[@placeholder="Tìm kiếm sản phẩm"]/ancestor::div[contains(@class,"MuiBox-root")][last()]/preceding-sibling::div
${muibox_root_header}                   //input[@placeholder="Tìm kiếm sản phẩm"]/ancestor::div[contains(@class,"MuiBox-root")][last()]
${muibox_root_banner_main}              //div[@class="swiper-slide swiper-slide-active"]/ancestor::div[contains(@class,"MuiBox-root")][last()]
${muibox_root_service}                  //input[@placeholder="Tìm kiếm sản phẩm"]/ancestor::div[contains(@class,"MuiBox-root")][last()]/following-sibling::div[2]
${muibox_root_list_brand}               //input[@placeholder="Tìm kiếm sản phẩm"]/ancestor::div[contains(@class,"MuiBox-root")][last()]/following-sibling::div[3]
${muibox_root_product_list}             //input[@placeholder="Tìm kiếm sản phẩm"]/ancestor::div[contains(@class,"MuiBox-root")][last()]/following-sibling::div[4]
${muibox_root_banner_sub}               //input[@placeholder="Tìm kiếm sản phẩm"]/ancestor::div[contains(@class,"MuiBox-root")][last()]/following-sibling::div[5]
${muibox_root_footer}                   //input[@placeholder="Tìm kiếm sản phẩm"]/ancestor::div[contains(@class,"MuiBox-root")][last()]/following-sibling::div[6]
${title_nuoc_ngot}                      //p[text()="Nước ngọt"]
${danh_muc_sp_nuoc_ngot}                //button[text()="Danh mục sản phẩm"]/following-sibling::div//p[text()="Nước ngọt" and @texttype="text16R"]
${button_xem_them_sp_dien_cong_nghiep}      //div[@aria-label="Điện công nghiệp"]/parent::div/parent::div/following-sibling::div/button[text()="Xem thêm "]
${button_danh_muc_san_pham}             //button[text()="Danh mục sản phẩm"]
${button_xem_tat_ca_nuoc_ngot}          //p[text()="Nước ngọt"]/following-sibling::button[text()="Xem tất cả"]
${category_trang_chu_nuoc_ngot}         //p[text()="Trang chủ"]/ancestor::li/following-sibling::li/a/p[text()="Nước ngọt"]
${tim_kiem_pho_bien_nuoc_ngot}          //p[text()="Tìm kiếm phổ biến"]/following-sibling::div/p[text()="Nước ngọt"]

