*** Settings ***
Resource    ../../Common/Lib/import.robot
Resource    ../../Api/import_api.robot
Resource    xac_nhan_don_hang.robot
*** Keywords ***
Click vào menu giỏ hàng
    wait element and click         ${menu_gio_hang}
    wait until page finish loading

Kiểm tra hiển thị sản phẩm không có sẵn trong giỏ hàng
    [Arguments]    ${ten_sp}
    wait element and click         ${menu_gio_hang}
    wait until page finish loading
    wait until page contains element    ${title_san_pham_khong_co_san}
    wait until page contains element    //p[text()="Sản phẩm ngừng bán"]/preceding-sibling::p[text()="${ten_sp}"]

Tích chọn hàng hóa mua trong giỏ hàng theo tên sản phẩm
    [Arguments]    ${ten_sp}
    FOR    ${i}    IN RANGE    ${retry}
        wait until page contains element    //p[text()='${ten_sp}']/parent::div/parent::div/parent::div/preceding-sibling::div/span
        Click element using JS          //p[text()='${ten_sp}']/parent::div/parent::div/parent::div/preceding-sibling::div/span
        capture page screenshot
#        ${check}    run keyword and return status    page should contain element    //p[text()="${ten_sp}"]/parent::div/parent::div/parent::div/preceding-sibling::div//input[@checked]
        ${check}    run keyword and return status    page should contain element    ${button_mua_hang_enable}
        exit for loop if    ${check}
        reload page
        wait until page finish loading
    END

Click mua hàng và kiểm tra hiển thị màn hình xác nhận đơn hàng
    FOR    ${i}    IN RANGE    ${retry}
        wait element and click      ${button_mua_hang}
        ${check}    run keyword and return status    wait for element to appear on page    ${title_xac_nhan_don_hang}    5
        exit for loop if   '${check}'=='True'
        run keyword if     '${i}'=='4'    fail
    END

Xóa tất cả sản phẩm trong giỏ hàng
    wait element and click      ${checkbox_all_san_pham}
    wait element and click      ${button_xoa_all_san_pham}
    wait for element to appear on page    ${title_popup_xoa_san_pham}
    wait element and click      ${button_xoa_san_pham}
    wait for element to appear on page    ${button_tiep_tuc_mua_sam}

Xóa sản phẩm trong giỏ hàng
    [Arguments]    ${ten_sp}
    sleep  5s
    Tích chọn hàng hóa mua trong giỏ hàng theo tên sản phẩm     ${ten_sp}
    wait element and click      ${button_xoa_all_san_pham}
    wait for element to appear on page    ${title_popup_xoa_san_pham}
    wait element and click      ${button_xoa_san_pham}
    ${check}    run keyword and return status     wait for element to appear on page    ${popup_da_xoa_hang_hoa}
    run keyword if    '${check}'=='false'    page should contain element    ${button_tiep_tuc_mua_sam}

Lấy đơn giá của sản phẩm trong giỏ hàng và kiểm tra giá sản phẩm đã update
    [Arguments]    ${ten_sp}    ${gia_update}
    FOR    ${i}    IN RANGE    ${retry}
        Lấy đơn giá của sản phẩm trong giỏ hàng    ${ten_sp}
        ${check}    run keyword and return status     Kiểm tra update sản phẩm về đúng thông tin đã thay đổi ở màn giỏ hàng    ${gia_update}    ${gia_sp_trong_gio_hang}
        exit for loop if    ${check}
        run keyword if     '${i}'=='4'    fail      Giá sản phẩm không được đồng bộ
        sleep    ${retry_interval}
        reload page
        wait until page finish loading
    END

Lấy đơn giá của sản phẩm trong giỏ hàng
    [Arguments]    ${ten_sp}
    ${text}    wait element and get text    //p[text()="${ten_sp}"]/ancestor::div[contains(@class,"cart-item")]/div[3]//span
    set test variable    ${gia_sp_trong_gio_hang}    ${text}

Kiểm tra update sản phẩm về đúng thông tin đã thay đổi ở màn giỏ hàng
    [Arguments]    ${gia_update}    ${gia_sp_trong_gio_hang}
    ${text_gia_sp}    remove string    ${gia_sp_trong_gio_hang}    .    đ
    should be equal as numbers    ${gia_update}    ${text_gia_sp}

Click button mua thêm trong giỏ hàng
    wait element and click      ${button_mua_them}
*** Variables ***
${menu_gio_hang}                        //span/following-sibling::p[text()="Giỏ hàng"]
${button_mua_hang}                      //p[contains(text(),"Mua hàng")]
${title_san_pham_khong_co_san}          //p[text()="Sản phẩm ngừng bán"]
${title_column_san_pham}                //p[contains(text(),"Sản phẩm")]
${checkbox_all_san_pham}                //p[contains(text(),"Sản phẩm")]/preceding-sibling::div//input
${button_xoa_all_san_pham}              (//p[contains(text(),"Sản phẩm")]/preceding-sibling::div/parent::div/div)[last()]//button
${title_popup_xoa_san_pham}             //p[text()="Xóa sản phẩm?"]
${button_xoa_san_pham}                  //button[text()="Xóa"]
${button_tiep_tuc_mua_sam}              //p[text()="Tiếp tục mua sắm"]
${popup_da_xoa_hang_hoa}                //p[text()="Đã xóa hàng hóa"]
${button_mua_hang_enable}               //p[contains(text(),"Mua hàng")]/parent::button[@tabindex="0"]
${button_mua_them}                      //button[text()="Mua thêm"]