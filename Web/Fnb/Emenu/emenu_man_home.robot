*** Settings ***
Resource    ../../../Common/Lib/import.robot
Resource    ../../../Api/Fnb/api_thong_tin_cua_hang_fnb.robot
Resource    ../../../Api/Fnb/api_hang_hoa_fnb.robot
Resource    emenu_man_cac_mon_dang_goi.robot

*** Variables ***
${textbox_tim_kiem}                         //input[@placeholder="Bạn đang cần tìm món gì?"]
${text_ban_dang_ngoi_ban}                   //*[text()='Bạn đang ngồi bàn']
${category_content}                         (//*[contains(@id,'category-content')])[1]
${button_goi_mon}                           //*[contains(text(),'Gọi món')]
${text_cac_mon_dang_chon}                   //*[text()='Các món đang chọn']
${button_ngon_ngu}                          //input[@placeholder]/parent::div/parent::div/parent::div/parent::div/following-sibling::div//button
*** Keywords ***
Kiểm tra màn home emenu hiển thị đúng UI
    page should contain element    ${textbox_tim_kiem}
    page should contain element    ${text_ban_dang_ngoi_ban}
    page should contain element    ${category_content}



#Click danh mục trên màn home và kiểm tra màn hình scroll đến danh mục đó
#    [Arguments]    ${ten_danh_muc}
#    ${element}    Get Webelement    ((//*[text()='${ten_danh_muc}'])[last()]/parent::div/following-sibling::div//a)[1]
#    Run Keyword If    ${element.is_displayed()}    Log    Element is visible
#    Run Keyword If    not ${element.is_displayed()}    Log    Element is not visible
#    wait element and click      //button[contains(@id,'category-tab')]/*[text()='${ten_danh_muc}']
#    element should be visible    ((//*[text()='${ten_danh_muc}'])[last()]/parent::div/following-sibling::div//a)[1]
#    click element       ((//*[text()='${ten_danh_muc}'])[last()]/parent::div/following-sibling::div//a)[1]

Click sản phẩm ở màn home theo tên sản phẩm
    [Arguments]    ${ten_hang_hoa}
    scroll element into view    //*[text()='${ten_hang_hoa}']
    wait element and click    //*[text()='${ten_hang_hoa}']
    sleep    2s

Kiểm tra hiển thị đúng ui hàng hóa còn hàng trên emenu
    [Arguments]    ${ten_hang_hoa}
    scroll element into view    //*[text()='${ten_hang_hoa}']
    Kiểm tra hiển thị ảnh của sản phẩm trên màn home emenu        ${ten_hang_hoa}
    Kiểm tra hiển thị button 'add to cart' của sản phẩm trên màn home emenu   ${ten_hang_hoa}
    ${gia_sp}    Get giá sản phẩm trên màn home emenu   ${ten_hang_hoa}
    ${gia_hang_hoa}    Lấy giá hàng hóa theo tên hàng hóa    ${ten_hang_hoa}
    ${gia_hang_hoa}    remove string    ${gia_hang_hoa}    .0
    should be equal    ${gia_hang_hoa}    ${gia_sp}

Kiểm tra hiển thị ảnh của sản phẩm trên màn home emenu
    [Arguments]    ${ten_hang_hoa}
    page should contain element    //*[@alt='${ten_hang_hoa}']

Kiểm tra hiển thị button 'add to cart' của sản phẩm trên màn home emenu
    [Arguments]    ${ten_hang_hoa}
    page should contain element    //*[text()='${ten_hang_hoa}']/parent::p/following-sibling::div//button

Get giá sản phẩm trên màn home emenu
    [Arguments]    ${ten_hang_hoa}
    scroll element into view        //*[text()='${ten_hang_hoa}']
    ${gia_sp}    get text    //*[text()='${ten_hang_hoa}']/parent::p/following-sibling::div/p/span
    ${gia_sp}    remove string    ${gia_sp}    .    đ
    [Return]    ${gia_sp}

Click chọn mua sản phẩm ở màn home emenu
    [Arguments]    ${ten_hang_hoa}
    scroll element into view        //*[text()='${ten_hang_hoa}']
    wait element and click    //*[text()='${ten_hang_hoa}']/parent::p/following-sibling::div//button
    page should contain element        //*[text()='Đã thêm ${ten_hang_hoa}']
    sleep    1s

Get số lượng của sản phẩm đã thêm vào giỏ hàng ở màn home emenu
    [Arguments]    ${ten_hang_hoa}
    ${so_luong_sp}      get text  ${button_goi_mon}
    ${so_luong_sp}    remove string    ${so_luong_sp}    Gọi món    (    )    ${SPACE}
    set test variable    ${so_luong_sp}    ${so_luong_sp}
    capture page screenshot

Click button gọi món
    wait element and click    ${button_goi_mon}
    page should contain element    ${text_cac_mon_dang_chon}

Kiểm tra hiển thị màn gọi món đúng số lượng và thông tin sản phẩm đã được thêm vào
    [Arguments]    ${ten_hang_hoa}      ${so_luong_sp}
    ${gia_sp}    Lấy giá hàng hóa theo tên hàng hóa     ${ten_hang_hoa}
    ${gia_sp}    remove string    ${gia_sp}    .0
    ${quantity_in_cart}      get text    //*[text()='${ten_hang_hoa}']/parent::div/following-sibling::div/div//p
    ${quantity_in_cart}    remove string    ${quantity_in_cart}    ${SPACE}
    ${price}    Lấy giá của sản phẩm trong màn hình gọi món    ${ten_hang_hoa}
    should be equal as strings    ${so_luong_sp}    ${quantity_in_cart}
    should be equal as strings    ${gia_sp}         ${price}

Click button ngôn ngữ trên eMenu
    wait until page contains element    ${button_ngon_ngu}
    click element using js              ${button_ngon_ngu}