*** Settings ***
Resource    ../../Common/Lib/import.robot
Resource    ../../Api/import_api.robot

*** Variables ***
${variables_width}            1889
*** Keywords ***
Mở website
    [Arguments]    ${url}    ${browser}
    Open browser url       ${url}    ${browser}
    wait until page finish loading

Đi đến trang chủ
    go to   ${website}
    wait until page finish loading

Kiểm tra website load giao diện thành công
    @{windows}                      get window handles
    ${lengt}  get length     ${windows}
    ${i}    evaluate   ${lengt}-1
    switch window                       ${windows}[${i}]
    FOR    ${i}    IN RANGE    ${retry}
        wait until page finish loading
        ${check}    run keyword and return status    wait until element is visible    ${section_header_tren_theme}    5s
        exit for loop if    ${check}
        reload page
    END

kiểm tra sự tồn tại của các thẻ og để hiển thị nội dung khi chia sẽ trên các mạng xã hội
    wait until page contains element            ${xpath_meta_property_title}
    wait until page contains element            ${xpath_meta_property_og:image}
    wait until page contains element            ${xpath_meta_property_og:description}

Kiểm tra giao diện hiển thị đúng UI
#    Kiểm tra banner top hiển thị đúng UI
    wait until page finish loading
    Kiểm tra UI header
    Kiểm tra UI banner main
    Kiểm tra UI pattern service
    Kiểm tra UI pattern list brand
    Kiểm tra UI pattern product list
    Kiểm tra UI banner sub
    Kiểm tra UI footer

Kiểm tra banner top hiển thị đúng UI
    page should contain element     ${muibox_root_banner_top}
    ${width}	${height}    Get Element Size        ${muibox_root_banner_top}
    should be equal as strings    ${width}    1120
    should be equal as strings    ${height}    40

Kiểm tra UI banner top
    FOR    ${i}    IN RANGE    ${retry}
        ${check}    run keyword and return status    Kiểm tra banner top hiển thị đúng UI
        exit for loop if    ${check}
        run keyword if     '${i}'=='2'    fail
        reload page
        wait until page finish loading
    END

Kiểm tra header hiển thị đúng UI
    page should contain element     ${muibox_root_header}
    ${width}	${height}    Get Element Size        ${muibox_root_header}
    should be equal as strings    ${width}    ${variables_width}

Kiểm tra UI header
    FOR    ${i}    IN RANGE    ${retry}
        ${check}    run keyword and return status    Kiểm tra header hiển thị đúng UI
        exit for loop if    ${check}
        run keyword if     '${i}'=='2'    fail
        reload page
        wait until page finish loading
    END

Kiểm tra banner main hiển thị đúng UI
    page should contain element     ${muibox_root_banner_main}
    ${width}	${height}    Get Element Size        ${muibox_root_banner_main}
    should be equal as strings    ${width}    ${variables_width}

Kiểm tra UI banner main
    FOR    ${i}    IN RANGE    ${retry}
        ${check}    run keyword and return status    Kiểm tra banner main hiển thị đúng UI
        exit for loop if    ${check}
        run keyword if     '${i}'=='2'    fail
        reload page
        wait until page finish loading
    END

Kiểm tra pattern service hiển thị đúng UI
    page should contain element     ${muibox_root_service}
    ${width}	${height}    Get Element Size        ${muibox_root_service}
    should be equal as strings    ${width}    ${variables_width}

Kiểm tra UI pattern service
    FOR    ${i}    IN RANGE    ${retry}
        ${check}    run keyword and return status    Kiểm tra pattern service hiển thị đúng UI
        exit for loop if    ${check}
        run keyword if     '${i}'=='2'    fail
        reload page
        wait until page finish loading
    END

Kiểm tra pattern list brand hiển thị đúng UI
    page should contain element     ${muibox_root_list_brand}
    ${width}	${height}    Get Element Size        ${muibox_root_list_brand}
    should be equal as strings    ${width}    ${variables_width}

Kiểm tra UI pattern list brand
    FOR    ${i}    IN RANGE    ${retry}
        ${check}    run keyword and return status    Kiểm tra pattern list brand hiển thị đúng UI
        exit for loop if    ${check}
        run keyword if     '${i}'=='2'    fail
        reload page
        wait until page finish loading
    END

Kiểm tra pattern product list hiển thị đúng UI
    page should contain element     ${muibox_root_product_list}
    ${width}	${height}    Get Element Size        ${muibox_root_product_list}
    should be equal as strings    ${width}    ${variables_width}

Kiểm tra UI pattern product list
    FOR    ${i}    IN RANGE    ${retry}
        ${check}    run keyword and return status    Kiểm tra pattern product list hiển thị đúng UI
        exit for loop if    ${check}
        run keyword if     '${i}'=='2'    fail
        reload page
        wait until page finish loading
    END

Kiểm tra banner sub hiển thị đúng UI
    page should contain element     ${muibox_root_banner_sub}
    ${width}	${height}    Get Element Size        ${muibox_root_banner_sub}
    should be equal as strings    ${width}    ${variables_width}

Kiểm tra UI banner sub
    FOR    ${i}    IN RANGE    ${retry}
        ${check}    run keyword and return status    Kiểm tra banner sub hiển thị đúng UI
        exit for loop if    ${check}
        run keyword if     '${i}'=='2'    fail
        reload page
        wait until page finish loading
    END

Kiểm tra footer hiển thị đúng UI
    page should contain element     ${muibox_root_footer}
    ${width}	${height}    Get Element Size        ${muibox_root_footer}
    should be equal as strings    ${width}    ${variables_width}
#    should be equal as strings    ${height}    190

Kiểm tra UI footer
    FOR    ${i}    IN RANGE    ${retry}
        ${check}    run keyword and return status    Kiểm tra footer hiển thị đúng UI
        exit for loop if    ${check}
        run keyword if     '${i}'=='2'    fail
        reload page
        wait until page finish loading
    END

Hover button danh mục sản phẩm
    mouse over                      ${button_danh_muc_san_pham}

Đi đến trang danh mục sản phẩm bằng việc click vào tên danh mục trong danh mục sản phẩm
    [Arguments]    ${ten_danh_muc}
    FOR    ${i}    IN RANGE    ${retry}
        wait element and click          ${button_danh_muc_san_pham}
        mouse over                      ${button_danh_muc_san_pham}
        wait until element is visible   //a[text()='Tất cả sản phẩm']/ancestor::div/following-sibling::div//p[text()='${ten_danh_muc}']
        mouse over                      //a[text()='Tất cả sản phẩm']/ancestor::div/following-sibling::div//p[text()='${ten_danh_muc}']
        click element using js          //a[text()='Tất cả sản phẩm']/ancestor::div/following-sibling::div//p[text()='${ten_danh_muc}']
        ${check}    run keyword and return status    wait until element is visible        //*[text()="Trang chủ"]/ancestor::li/following-sibling::li/a/p[text()="${ten_danh_muc}"]
        exit for loop if    ${check}
        reload page
    END

Nhập tìm kiếm hàng hóa và kiểm tra hiển thị đúng kết quả
    [Arguments]    ${ten_sp}
    Press Keys      ${textbox_tim_kiem_san_pham}      CTRL+a
    sleep    0.5s
    press keys    None    BACKSPACE
    wait element and input text             ${textbox_tim_kiem_san_pham}     ${ten_sp}
    press keys                              ${textbox_tim_kiem_san_pham}     ENTER
    wait until page finish loading
    page should contain element             ${title_ket_qua_tim_kiem}
    FOR    ${i}    IN RANGE    ${retry}
        ${check}    run keyword and return status     scroll element into view     //*[text()="${ten_sp}"]/ancestor::div[contains(@class,"MuiGrid-root MuiGrid-item")]//button[text()="Chọn mua"]
        ${check_lien_he}    run keyword and return status     scroll element into view     //*[text()="${ten_sp}"]/ancestor::div[contains(@class,"MuiGrid-root MuiGrid-item")]//button[text()="Liên hệ"]
        exit for loop if    ${check}
        exit for loop if    ${check_lien_he}
        run keyword if    '${check}'=='False'    scroll element into view  ${button_xem_them}
        run keyword if    '${check}'=='False'    wait element and click    ${button_xem_them}
        wait until page finish loading
    END

Click textbox tìm kiếm sản phẩm
    wait element and click    ${textbox_tim_kiem_san_pham}

Nhập tìm kiếm hàng hóa và kiểm tra không có sản phẩm muốn tìm kiếm được hiển thị
    [Arguments]    ${ten_sp}
    wait element and input text             ${textbox_tim_kiem_san_pham}     ${ten_sp}
    press keys                              ${textbox_tim_kiem_san_pham}     ENTER
    wait until page finish loading
    page should contain element             ${title_ket_qua_tim_kiem}
    page should not contain element         //*[text()="${ten_sp}"]/ancestor::div[contains(@class,"MuiGrid-root MuiGrid-item")]//button[text()="Chọn mua"]

Kiểm tra hệ thống đồng bộ và không có sản phẩm muốn tìm kiếm được hiển thị
    [Arguments]    ${ten_hh_kv}
    FOR    ${i}    IN RANGE    ${retry}
        ${check}    run keyword and return status    Nhập tìm kiếm hàng hóa và kiểm tra không có sản phẩm muốn tìm kiếm được hiển thị     ${ten_hh_kv}
        exit for loop if    ${check}
        sleep    ${retry_interval}
    END

Click sản phẩm tìm kiếm và kiểm tra hiển thị màn detail của sản phẩm
    [Arguments]    ${ten_sp}
    wait element and click                  //a[text()="${ten_sp}"]
    Wait for element to appear on page      //*[text()="${ten_sp}"]/ancestor::li/preceding-sibling::li//*[text()="Trang chủ"]
    Wait for element to appear on page      //*[text()="${ten_sp}"]/parent::div/following-sibling::div//button[text()="Thêm giỏ hàng"]

Chọn mua sản phẩm tìm kiếm và kiểm tra sản phẩm đã được thêm vào giỏ hàng
    [Arguments]    ${ten_sp}
    Nhập tìm kiếm hàng hóa và kiểm tra hiển thị đúng kết quả        ${ten_sp}
    FOR    ${i}    IN RANGE    ${retry}
        wait element and click    //*[text()="${ten_sp}"]/ancestor::div[contains(@class,"MuiGrid-root MuiGrid-item")]//button[text()="Chọn mua"]
        ${check}    run keyword and return status    Wait for element to appear on page      ${toast_sp_duoc_them_vao_gio_hang}
        exit for loop if    ${check}
        reload page
    END
    wait element and click    ${menu_gio_hang}
    Wait for element to appear on page      //*[text()="${ten_sp}"]
    wait until page finish loading

Tìm kiếm gần đây và kiểm tra hiển thị đúng kết quả
    [Documentation]    truyền vào text đã tìm kiếm trước đó
    [Arguments]     ${text_tim_kiem_gan_day}
    go to   ${website}
    wait until page finish loading
    wait element and click              ${textbox_tim_kiem_san_pham}
    page should contain element         ${title_tim_kiem_gan_day}
    page should contain element         //*[text()="Tìm kiếm gần đây"]/parent::div/following-sibling::div//*[text()="${text_tim_kiem_gan_day}"]

CLick Tìm kiếm phổ biến và kiểm tra hiển thị danh sách hàng hóa thuộc danh mục đã chọn
    wait element and click              ${textbox_tim_kiem_san_pham}
    wait element and click              ${tim_kiem_pho_bien_dau_tien}
    wait until page finish loading
    page should contain element             ${title_ket_qua_tim_kiem}

Click xem chi tiết hệ thống cửa hàng
    scroll element into view    ${button_he_thong_cua_hang}
    wait element and click      ${button_he_thong_cua_hang}
    wait until page finish loading

Kiểm tra hiển thị đúng thông tin gian hàng được đồng bộ qua giống với thông tin ở admin merchant
    [Arguments]    ${address}       ${phone}
    page should contain element    //*[text()="${address}"]
    ${sdt}    wait element and get text      //*[text()="${address}"]/parent::div/following-sibling::div/p/p
    should be equal as numbers    ${sdt}    ${phone}

Kiểm tra hiển thị đúng UI hàng hóa còn hàng trên màn home
    [Arguments]    ${ten_sp}
    ${info}    Lấy thông tin hàng hóa KV    ${ten_sp}
    ${gia_sp}    get value from json        ${info}    $..BasePrice
    ${gia_sp}    set variable    ${gia_sp}[0]
    page should contain element    //*[text()="${ten_sp}"]/ancestor::div[contains(@class,"MuiGrid-root MuiGrid-item")]//button[text()="Chọn mua"]
    ${text_gia_sp}    wait element and get text    //*[text()="${ten_sp}"]/ancestor::div[contains(@class,"MuiGrid-root MuiGrid-item")]//p/span
    ${text_gia_sp}    remove string    ${text_gia_sp}    .    đ
    should be equal as numbers    ${gia_sp}    ${text_gia_sp}

Kiểm tra đúng luồng chọn mua khi click chọn mua hàng hóa còn hàng ở màn home
    [Arguments]    ${ten_sp}
    scroll element into view    //*[text()="${ten_sp}"]/ancestor::div[contains(@class,"MuiGrid-root MuiGrid-item")]//button[text()="Chọn mua"]
    wait element and click    //*[text()="${ten_sp}"]/ancestor::div[contains(@class,"MuiGrid-root MuiGrid-item")]//button[text()="Chọn mua"]
    ${check}    run keyword and return status    page should contain element      ${toast_sp_duoc_them_vao_gio_hang}
    run keyword if      '${check}'=='False'      wait element and click    //*[text()="${ten_sp}"]/ancestor::div[contains(@class,"MuiGrid-root MuiGrid-item")]//button[text()="Chọn mua"]
    wait element and click    ${menu_gio_hang}
    wait until page finish loading
    wait until page contains element    //*[text()="${ten_sp}"]

Click chọn mua sản phẩm ngoài trang chủ
    [Arguments]    ${ten_sp}
    scroll element into view    //*[text()="${ten_sp}"]/ancestor::div[contains(@class,"MuiGrid-root MuiGrid-item")]//button[text()="Chọn mua"]
    wait element and click    //*[text()="${ten_sp}"]/ancestor::div[contains(@class,"MuiGrid-root MuiGrid-item")]//button[text()="Chọn mua"]

Kiểm tra hiển thị màn detail khi click card sản phẩm còn hàng ở màn home
    [Arguments]    ${ten_sp}
#    ${title_retailer_name}    Convert To Title Case    ${RETAILER_NAME}
#    Wait Element And Click    //img[@alt="${title_retailer_name}"]
    Đi đến trang chủ
    scroll element into view                //h3[text()="${ten_sp}"]/preceding-sibling::div
    wait element and click                  //h3[text()="${ten_sp}"]/preceding-sibling::div
    Wait for element to appear on page      //*[text()="${ten_sp}"]/ancestor::li/preceding-sibling::li//*[text()="Trang chủ"]
    Wait for element to appear on page      //*[text()="${ten_sp}"]/parent::div/following-sibling::div//button[text()="Thêm giỏ hàng"]

Lấy số lượng của sản phẩm trong giỏ hàng theo tên sản phẩm
    [Arguments]    ${ten_sp}
    ${so_luong}    Get value    //*[text()="${ten_sp}"]/ancestor::div[contains(@class,"cart-item")]/div[4]//input
    [Return]    ${so_luong}

Lấy số thành tiền của sản phẩm trong giỏ hàng theo tên sản phẩm
    [Arguments]    ${ten_sp}
    ${thanh_tien}    Get text    //*[text()="${ten_sp}"]/ancestor::div[contains(@class,"cart-item")]/div[5]//span
    [Return]    ${thanh_tien}

Kiểm tra hiển thị màn giỏ hàng đúng số lượng, thông tin sản phẩm đã được thêm vào
    [Arguments]    ${ten_sp}    ${sl_sp_trong_gio_hang}
    scroll element into view                //h3[text()="${ten_sp}"]/preceding-sibling::div
    wait element and click                  //h3[text()="${ten_sp}"]/preceding-sibling::div
    wait until page finish loading
    wait element and click    ${button_+}
    wait element and click    ${button_them_gio_hang}
    Wait for element to appear on page      ${toast_sp_duoc_them_vao_gio_hang}
    wait element and click    ${menu_gio_hang}
    wait until element is visible       //*[text()='Giỏ hàng']/parent::div/following-sibling::div//*[text()='${ten_sp}']    30s
    ${so_luong}     Lấy số lượng của sản phẩm trong giỏ hàng theo tên sản phẩm     ${ten_sp}
    should be equal as numbers    ${so_luong}    ${sl_sp_trong_gio_hang}
    ${thanh_tien}    Lấy số thành tiền của sản phẩm trong giỏ hàng theo tên sản phẩm    ${ten_sp}
    ${thanh_tien}    remove string    ${thanh_tien}    .    đ
    ${info}    Lấy thông tin hàng hóa KV    ${ten_sp}
    ${gia_sp}    get value from json        ${info}    $..BasePrice
    ${gia_sp}    set variable    ${gia_sp}[0]
    ${tong_tien}    evaluate    ${gia_sp}*${so_luong}
    should be equal as numbers    ${thanh_tien}    ${tong_tien}

#Đi đến màn category theo tên danh mục
#    [Arguments]    ${ten_danh_muc}
#    wait element and click          ${button_danh_muc_san_pham}
#    ${check}    run keyword and return status   page should contain element    ${button_xem_tat_ca_danh_muc}
#    run keyword if    ${check}                  wait element and click         ${button_xem_tat_ca_danh_muc}
#    run keyword if    ${check}                  wait until page finish loading
#    run keyword if    ${check}                  wait element and click          (//*[text()="Tất cả nhóm hàng"]/following-sibling::div/div)[2]//*[text()="${ten_danh_muc}"]
#    run keyword if    '${check}'=='False'       Đi đến màn category khi không có button xem tất cả danh mục    ${ten_danh_muc}

Đi đến màn category khi không có button xem tất cả danh mục
    [Arguments]    ${ten_danh_muc}
    mouse over    (//button[text()="Danh mục sản phẩm"]/following-sibling::div//*[text()="${ten_danh_muc}"])[1]
    wait element and click     ${button_xem_tat_ca}
    wait until page finish loading

Check hiển thị đúng UI trong màn category detail
    [Arguments]    ${ten_danh_muc_sp}
    Wait for element to appear on page     ${category_trang_chu_nuoc_ngot}
    page should contain element    ${muibox_root_header}
    page should contain element    //*[text()="Trang chủ"]/ancestor::li/following-sibling::li/a/p[text()="${ten_danh_muc_sp}"]
    page should contain element    ${muibox_root_footer}

Check đúng luồng chọn mua sản phẩm
    [Arguments]    ${ten_sp}
    wait element and click     //a[text()='${ten_sp}']/parent::*/parent::div/following-sibling::div//button
    Wait for element to appear on page      ${toast_sp_duoc_them_vao_gio_hang}

Click sản phẩm theo tên sản phẩm
    [Arguments]    ${ten_sp}
    ${check}    run keyword and return status    scroll element into view    //h3[text()="${ten_sp}"]
    run keyword if    ${check}    wait element and click    //h3[text()="${ten_sp}"]
    run keyword if    '${check}'=='False'    wait element and click    //*[text()="${ten_sp}"]
    wait until page finish loading

Check hiển thị màn detail sản phẩm được chọn
    [Arguments]    ${ten_sp}
    page should contain element      //div[@aria-label="${ten_sp}"]
    page should contain element      //*[text()="${ten_sp}"]/ancestor::li/preceding-sibling::li//*[text()="Trang chủ"]
    page should contain element      ${button_+}
    page should contain element      ${button_them_gio_hang}

Kiểm tra tăng giảm hoặc nhập số lượng sản phẩm trong màn detail
    ${so_luong_ban_dau}    Get value        ${input_sl_man_hinh_detail}
    wait element and click          ${button_+}
    ${so_luong_luc_sau}    Get value        ${input_sl_man_hinh_detail}
    ${check}    evaluate    ${so_luong_ban_dau}+1
    should be equal as numbers    ${so_luong_luc_sau}    ${check}
    wait element and click          ${button_-}
    ${so_luong_luc_sau}    Get value        ${input_sl_man_hinh_detail}
    should be equal as numbers    ${so_luong_luc_sau}    ${so_luong_ban_dau}

Nhập số lượng mua và thêm vào giỏ hàng trong màn detail sản phẩm
    [Arguments]    ${so_luong}
    wait element and input text    ${input_sl_man_hinh_detail}      ${so_luong}
    wait element and click         ${button_them_gio_hang}
    Wait for element to appear on page      ${toast_sp_duoc_them_vao_gio_hang}

Click "Mua ngay" trong màn detail và kiểm tra hiển thị màn xác nhận đơn hàng
    wait element and click         ${button_mua_ngay}
    wait until page finish loading
    page should contain element     ${title_xac_nhan_don_hang}

Tìm kiếm sản phẩm theo tên sản phẩm
    [Arguments]    ${ten_sp}
    wait element and input text             ${textbox_tim_kiem_san_pham}     ${ten_sp}
    press keys                              ${textbox_tim_kiem_san_pham}     ENTER
    wait until page finish loading

Kiểm tra màn hình tìm kiếm đúng UI khi không có kết quả tìm kiếm phù hợp
    page should contain element    ${title_ket_qua_tim_kiem}
    ${text}    get text           ${title_ket_qua_tim_kiem}
    should be equal as strings    ${text}    Tìm kiếm: 0 kết quả phù hợp với từ khóa
    page should contain element    ${button_ve_trang_chu}

Kiểm tra hiển thị đúng luồng chọn mua khi click chọn mua ở màn hình tìm kiếm
    [Arguments]    ${ten_sp}
    wait element and click    //*[text()="${ten_sp}"]/ancestor::div[contains(@class,"MuiGrid-root MuiGrid-item")]//button[text()="Chọn mua"]
    Wait for element to appear on page      ${toast_sp_duoc_them_vao_gio_hang}
    wait element and click    ${menu_gio_hang}
    Wait for element to appear on page      //*[text()="${ten_sp}"]

Kiểm tra giá hàng hóa đã update
    [Arguments]    ${ten_sp}        ${gia_sp}
    FOR    ${i}    IN RANGE    ${retry}
        reload page
        ${get_price}    wait element and get text    (//*[text()="${ten_sp}"]/ancestor::div)[last()]/following-sibling::div/p/span
        ${get_price}    remove string    ${get_price}    .    đ
        ${check}    run keyword and return status    should be equal as numbers    ${get_price}    ${gia_sp}
        exit for loop if    ${check}
    END

Xem tất cả danh mục sản phẩm và kiểm tra danh mục sản phẩm hiển thị trên website
    [Arguments]    ${ten_danh_muc}
    wait element and click    ${button_danh_muc_san_pham}
    ${check}    run keyword and return status    page should contain element    ${button_xem_tat_ca_danh_muc}
    Capture Page Screenshot
    run keyword if    ${check}    wait element and click    ${button_xem_tat_ca_danh_muc}
    wait until page finish loading
    run keyword if    ${check}    Kiểm tra danh mục sản phẩm hiển thị trên website bằng cách xem tất cả danh mục    ${ten_danh_muc}
    ...    ELSE     Kiểm tra danh mục sản phẩm hiển thị trên website     ${ten_danh_muc}

Kiểm tra danh mục sản phẩm hiển thị trên website bằng cách xem tất cả danh mục
    [Arguments]    ${ten_danh_muc}
    FOR    ${i}    IN RANGE    ${retry}
        wait until page finish loading
        Capture Page Screenshot
        ${check}    run keyword and return status   wait until page contains element    (//*[text()='${ten_danh_muc}'])[1]
        exit for loop if    ${check}
        run keyword if     '${i}'=='3'    fail
        sleep    ${retry_interval}
        reload page
    END

Kiểm tra danh mục sản phẩm hiển thị trên website
    [Arguments]    ${ten_danh_muc}
    FOR    ${i}    IN RANGE    ${retry}
        ${check}    run keyword and return status   wait until page contains element    (//*[text()='${ten_danh_muc}'])[1]
        exit for loop if    ${check}
        run keyword if     '${i}'=='3'    fail
        sleep    ${retry_interval}
        reload page
        wait element and click    ${button_danh_muc_san_pham}
    END

Xem tất cả danh mục sản phẩm và kiểm tra không có danh mục sản phẩm hiển thị trên website
    [Arguments]    ${ten_danh_muc}
    wait element and click    ${button_danh_muc_san_pham}
    ${check}    run keyword and return status    page should contain element    ${button_xem_tat_ca_danh_muc}
    Capture Page Screenshot
    run keyword if    ${check}    wait element and click    ${button_xem_tat_ca_danh_muc}
    wait until page finish loading
    run keyword if    ${check}    Kiểm tra danh mục sản phẩm không có trên website    ${ten_danh_muc}
    ...    ELSE     Kiểm tra danh mục sản phẩm trong dropdown-list danh mục sản phẩm không có trên website     ${ten_danh_muc}

Kiểm tra danh mục sản phẩm không có trên website
    [Arguments]    ${ten_danh_muc}
    FOR    ${i}    IN RANGE    ${retry}
        scroll down on page
        Capture Page Screenshot
        ${check}    run keyword and return status     page should not contain element   (//*[text()="${ten_danh_muc}"])[1]
        exit for loop if    ${check}
        run keyword if     '${i}'=='3'    fail
        sleep    ${retry_interval}
        reload page
    END

Kiểm tra danh mục sản phẩm trong dropdown-list danh mục sản phẩm không có trên website
    [Arguments]    ${ten_danh_muc}
    FOR    ${i}    IN RANGE    ${retry}
        ${check}    run keyword and return status   page should not contain element   (//*[text()="${ten_danh_muc}"])[1]
        exit for loop if    ${check}
        run keyword if     '${i}'=='3'    fail
        sleep    ${retry_interval}
        reload page
        wait element and click    ${button_danh_muc_san_pham}
        Capture Page Screenshot
    END

Click xem chi tiết hàng hóa trên trang homepage
    [Arguments]    ${ten_sp}
    scroll element into view    //h3[text()="${ten_sp}"]
    wait element and click      //h3[text()="${ten_sp}"]
    wait until page finish loading

Kiểm tra hiển thị giá khuyến mại, gạch giá bán
    [Arguments]    ${ten_sp}        ${%_giam_gia}
    ${info}    Lấy thông tin hàng hóa KV    ${ten_sp}
    ${gia_sp}    get value from json        ${info}    $..BasePrice
    ${gia_sp}    set variable    ${gia_sp}[0]
    ${gia_km}    evaluate    ${gia_sp}-(${gia_sp}*${%_giam_gia}/100)
    ${text_gia_sp}    wait element and get text    (//*[text()="${ten_sp}"]/ancestor::div[contains(@class,"MuiGrid-root MuiGrid-item")]//*/span)[1]
    ${text_gia_sp}    remove string    ${text_gia_sp}    .    đ
    should be equal as numbers    ${gia_km}    ${text_gia_sp}
#    ${attribute}    Get Element Attribute   (//*[text()="${ten_sp}"]/ancestor::div[contains(@class,"MuiGrid-root MuiGrid-item")]//*)[3]    text-decoration-line
#    should be equal    ${attribute}     line-through

Kiểm tra hiển thị giá bán, không hiển thị giá khuyến mại
    [Arguments]    ${ten_sp}
    ${info}    Lấy thông tin hàng hóa KV    ${ten_sp}
    ${gia_sp}    get value from json        ${info}    $..BasePrice
    ${gia_sp}    set variable    ${gia_sp}[0]
    ${text_gia_sp}    wait element and get text    (//*[text()="${ten_sp}"]/ancestor::div[contains(@class,"MuiGrid-root MuiGrid-item")]//*/span)[1]
    ${text_gia_sp}    remove string    ${text_gia_sp}    .    đ
    should be equal as numbers    ${gia_sp}    ${text_gia_sp}

Click số điện thoại homepage
    scroll element into view    ${sdt_homepage}
    wait element and click    ${sdt_homepage}

Click link facebook homepage
    scroll element into view    ${link_fb_homepage}
    wait element and click    ${link_fb_homepage}

Click button chọn mua đầu tiên trên trang homepage
    scroll element into view    ${button_chon_mua_dau_tien}
    wait element and click    ${button_chon_mua_dau_tien}

Click sản phẩm đầu tiên trên trang homepage
    scroll element into view    ${detail_san_pham_dau_tien_homepage}
    wait element and click    ${detail_san_pham_dau_tien_homepage}

Click button xem thêm sản phẩm đầu tiên trên trang homepage
    scroll element into view    ${button_xem_them_san_pham_dau_tien_homepage}
    wait element and click    ${button_xem_them_san_pham_dau_tien_homepage}

Click button mua ngay
    wait element and click    ${button_mua_ngay}

Click button thêm giỏ hàng
    wait element and click    ${button_them_gio_hang}

Click button đọc thêm nội dung
    wait element and click    ${button_doc_them_noi_dung}

Lấy số lượng hàng hóa có sẵn trong màn chi tiết sản phẩm
    wait until element is visible          ${so_luong_sp_co_san}
    ${sl_co_san}       get value           ${so_luong_sp_co_san}
    [Return]    ${sl_co_san}

*** Variables ***
${so_luong_sp_co_san}                   //*[contains(text(),'Số lượng')]/following-sibling::div//input
${button_ve_trang_chu}                  //button[text()="Về trang chủ"]
${title_ket_qua_tim_kiem}               //*[text()[contains(.,'phù hợp với từ khóa')]]
${title_xac_nhan_don_hang}              //*[text()="Xác nhận đơn hàng"]
${input_sl_man_hinh_detail}             //*[text()="Số lượng"]/following-sibling::div//input
${button_them_gio_hang}                 //button[text()="Thêm giỏ hàng"]
${button_mua_ngay}                      //button[text()="Mua ngay"]
${button_+}                             //*[text()="Số lượng"]/parent::div//button[@btntype="outlined"][last()]
${button_-}                             //*[text()="Số lượng"]/parent::div//button[@btntype="outlined"][1]
${menu_gio_hang}                        //span/following-sibling::p[text()="Giỏ hàng"]
#${menu_gio_hang}                        (//div[@id="header-pattern"]//button[contains(@class,"textPrimary")])[last()]
${toast_sp_duoc_them_vao_gio_hang}      //*[text()="Sản phẩm được thêm vào giỏ hàng"]
${title_tim_kiem_gan_day}               //*[text()="Tìm kiếm gần đây"]
${textbox_tim_kiem_san_pham}            //input[@placeholder="Tìm kiếm sản phẩm"]
${button_tim_kiem}                      //button[text()="Tìm kiếm"]
${logo}                                 ///div[contains(@class,"MuiBox-root")]/img[contains(@style,"box-sizing: border-box")]
${banner_main}                          //div[@class="swiper-slide swiper-slide-active"]
${muibox_root_banner_top}               //div[contains(@id,'section-banner-top')]
${muibox_root_header}                   //div[contains(@id,"section_header")]
${muibox_root_banner_main}              //div[contains(@id,'section-banner') and not(contains(@id,'top')) and not(contains(@id,'extra')) and not(contains(@id,'brand'))]
${muibox_root_service}                  //div[contains(@id,"section-service")]
${muibox_root_list_brand}               //div[contains(@id,"section-banner-brand")]
${muibox_root_product_list}             //div[contains(@id,"section-product-list")]
${muibox_root_banner_sub}               //div[contains(@id,'section-banner-extra')]
${muibox_root_footer}                   //div[contains(@id,"section-footer")]
${title_nuoc_ngot}                      //*[text()="Nước ngọt"]
${danh_muc_sp_nuoc_ngot}                //button[text()="Danh mục sản phẩm"]/following-sibling::div//*[text()="Nước ngọt" and @texttype="text16R"]
${button_xem_them_sp_dien_cong_nghiep}  //div[@aria-label="Điện công nghiệp"]/parent::div/parent::div/following-sibling::div/button[text()="Xem thêm "]
${danh_muc_san_pham_dau_tien}           //button[text()="Danh mục sản phẩm"]/following-sibling::div/div/div/div[1]/p
${danh_muc_san_pham_thu_2}              //button[text()="Danh mục sản phẩm"]/following-sibling::div/div/div/div[2]/p
${button_xem_tat_ca_danh_muc_dau_tien}  (//button[text()="Xem tất cả"])[1]
${button_danh_muc_san_pham}             //button[text()="Danh mục"]
${button_xem_tat_ca_danh_muc}           (//button[text()="Xem tất cả danh mục"])[1]
${button_xem_tat_ca}                    //button[text()="Xem tất cả"]
${button_xem_tat_ca_nuoc_ngot}          //*[text()="Nước ngọt"]/following-sibling::button[text()="Xem tất cả"]
${category_trang_chu_nuoc_ngot}         //*[text()="Trang chủ"]/ancestor::li/following-sibling::li/a/p[text()="Nước ngọt"]
${tim_kiem_pho_bien_dau_tien}           //*[text()="Tìm kiếm phổ biến"]/following-sibling::div/p[1]
${button_chon_mua_item_dau_tien}        (//*[text()="Trang chủ"]/ancestor::nav/following-sibling::div//div[contains(@class,"MuiGrid-item")])[1]//button[text()="Chọn mua"]
${button_xem_them}                      //button[contains(text(),"Xem thêm")]
${sdt_homepage}                         (//*[contains(@href,"tel:")])[1]
${link_fb_homepage}                     (//*[contains(text(),'facebook')])[1]
${button_chon_mua_dau_tien}             (//button[text()="Chọn mua"])[1]
${detail_san_pham_dau_tien_homepage}    ((//button[text()="Chọn mua"])[1]/ancestor::div)[last()]/parent::*/preceding-sibling::*
${button_xem_them_san_pham_dau_tien_homepage}   (//button[contains(text(),'Xem thêm')])[1]
${button_doc_them_noi_dung}             //*[text()="Đọc thêm nội dung"]
${button_he_thong_cua_hang}             //*[text()='Hệ thống cửa hàng']
${section_header_tren_theme}            //div[contains(@data-section-name,"Header")]
${xpath_meta_property_title}            //meta[@property="title" and @content]
${xpath_meta_property_og:image}         //meta[@property="og:image" and @content]
${xpath_meta_property_og:description}   //meta[@property="og:description" and @content]

