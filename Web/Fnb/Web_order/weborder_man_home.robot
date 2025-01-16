*** Settings ***
Resource    ../../../Common/Lib/import.robot
Resource    ../../../Api/Fnb/api_thong_tin_cua_hang_fnb.robot
Resource    ../../../Api/Fnb/api_hang_hoa_fnb.robot
Resource    ../../../Api/Fnb/api_hang_hoa_fnb.robot

*** Variables ***
${textbox_tim_kiem}                         (//input[@placeholder="Bạn đang cần tìm kiếm gì?"])[last()]
${button_don_hang}                          (//*[text()='Đơn hàng'])[last()]
${button_thuc_don}                          //*[text()='Thực đơn']
${button_gio_hang}                          //button[contains(text(),'Giỏ hàng')]
${title_gio_hang}                           //*[text()='Giỏ hàng']
${title_chi_tiet_mon}                       //*[text()='Chi tiết món']
${button_xac_nhan_don}                      //button[contains(text(),'Xác nhận đơn')]
*** Keywords ***
Kiểm tra màn home hiển thị đúng UI
    page should contain element    ${textbox_tim_kiem}
    page should contain element    ${button_don_hang}
    page should contain element    ${button_thuc_don}

Click sản phẩm ở màn home theo tên sản phẩm
    [Arguments]    ${ten_hang_hoa}
    wait until page contains element    //*[text()='${ten_hang_hoa}']    30s
    scroll element into view    //*[text()='${ten_hang_hoa}']
    Click element using JS    //*[text()='${ten_hang_hoa}']
    sleep    2s

Kiểm tra hiển thị đúng ui hàng hóa còn hàng
    [Arguments]    ${ten_hang_hoa}
    scroll element into view    //*[text()='${ten_hang_hoa}']
    Kiểm tra hiển thị ảnh của sản phẩm trên màn home        ${ten_hang_hoa}
    Kiểm tra hiển thị button 'add to cart' của sản phẩm trên màn home   ${ten_hang_hoa}
    ${gia_sp}    Get giá sản phẩm trên giao diện website    ${ten_hang_hoa}
    ${gia_hang_hoa}    Lấy giá hàng hóa theo tên hàng hóa    ${ten_hang_hoa}
    ${gia_hang_hoa}    remove string    ${gia_hang_hoa}    .0
    should be equal    ${gia_hang_hoa}    ${gia_sp}

Click button chọn mua sản phẩm ở homepage
    [Arguments]    ${ten_hang_hoa}
    scroll element into view    //*[text()='${ten_hang_hoa}']
    wait element and click    (//*[text()='${ten_hang_hoa}']/ancestor::div)[last()]/following-sibling::div//button

Kiểm tra hiển thị ảnh của sản phẩm trên màn home
    [Arguments]    ${ten_hang_hoa}
    page should contain element    //*[@alt='${ten_hang_hoa}']

Kiểm tra hiển thị button 'add to cart' của sản phẩm trên màn home
    [Arguments]    ${ten_hang_hoa}
    page should contain element    (//*[text()='${ten_hang_hoa}']/ancestor::div)[last()]/following-sibling::div//button

Get giá sản phẩm trên giao diện website
    [Arguments]    ${ten_hang_hoa}
    scroll element into view        //*[text()='${ten_hang_hoa}']
    ${gia_sp}    get text    (//*[text()='${ten_hang_hoa}']/ancestor::div)[last()]/following-sibling::div//p/span
    ${gia_sp}    remove string    ${gia_sp}    .    đ
    [Return]    ${gia_sp}

Click chọn mua sản phẩm ở màn home
    [Arguments]    ${ten_hang_hoa}
    scroll element into view        (//*[text()='${ten_hang_hoa}']/ancestor::div)[last()]/following-sibling::div//button
    Click element using JS    (//*[text()='${ten_hang_hoa}']/ancestor::div)[last()]/following-sibling::div//button
    page should contain element        //*[text()='Đã thêm ${ten_hang_hoa}']

Click button "+" số lượng sản phẩm ở màn home
    [Arguments]    ${ten_hang_hoa}
    Click element using JS    ((//*[text()='${ten_hang_hoa}']/ancestor::div)[last()]/following-sibling::div//button)[last()]
    page should contain element        //*[text()='Đã thêm ${ten_hang_hoa}']
    capture page screenshot
    sleep    1s
    capture page screenshot

Click button "-" số lượng sản phẩm ở màn home
    [Arguments]    ${ten_hang_hoa}
    wait element and click    ((//*[text()='${ten_hang_hoa}']/ancestor::div)[last()]/following-sibling::div//button)[1]
    sleep    1s

Get số lượng của sản phẩm đã thêm vào giỏ hàng ở màn home
    [Arguments]    ${ten_hang_hoa}
    ${so_luong_sp}      get text  ((//*[text()='${ten_hang_hoa}']/ancestor::div)[last()]/following-sibling::div//p)[last()]
    set test variable    ${so_luong_sp}    ${so_luong_sp}
    capture page screenshot

Click button giỏ hàng
    wait element and click    ${button_gio_hang}
    page should contain element    ${title_gio_hang}

Kiểm tra hiển thị màn giỏ hàng đúng số lượng và thông tin sản phẩm đã được thêm vào
    [Arguments]    ${ten_hang_hoa}      ${so_luong_sp}
    ${gia_sp}    Lấy giá hàng hóa theo tên hàng hóa     ${ten_hang_hoa}
    ${gia_sp}    remove string    ${gia_sp}    .0
    page should contain element    (//*[text()='Giỏ hàng']/parent::*/following-sibling::div)[1]//p[text()='${ten_hang_hoa}']
    ${quantity_in_cart}      get text    ((//*[text()='Giỏ hàng']/parent::*/following-sibling::div)[1]//p)[last()]
    ${price}    Lấy giá của sản phẩm trong giỏ hàng    ${ten_hang_hoa}
    should be equal as strings    ${so_luong_sp}    ${quantity_in_cart}
    should be equal as strings    ${gia_sp}         ${price}

Lấy giá của sản phẩm trong giỏ hàng
    [Arguments]    ${ten_hang_hoa}
    ${price}    get text    //p[text()='${ten_hang_hoa}']/parent::*/following-sibling::div/p/span
    ${price}    convert to string    ${price}
    ${price}    remove string    ${price}    .    đ
    [Return]    ${price}

Click button xác nhận đơn ở màn home
    wait element and click    ${button_xac_nhan_don}
