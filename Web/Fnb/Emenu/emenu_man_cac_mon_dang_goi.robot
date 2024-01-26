*** Settings ***
Resource    ../../../Common/Lib/import.robot
Resource    ../../../Api/Fnb/api_thong_tin_cua_hang_fnb.robot
Resource    ../../../Api/Fnb/api_hang_hoa_fnb.robot
Resource    emenu_thong_tin_cua_hang.robot

*** Variables ***
${so_tien_tong_cong}                            //*[text()='Tổng cộng']/following-sibling::p/span
${location_name}                                //*[text()='Gọi món tại bàn']/following-sibling::*/div/p/p
${dia_chi_cua_hang}                             (//*[text()='Gọi món tại bàn']/following-sibling::*/div/p)[last()]
${btn_gui_yeu_cau_goi_mon}                      //button[text()='Gửi yêu cầu gọi món']
${title_yeu_cau_goi_mon_dang_cho_xac_nhan}      //*[text()='Yêu cầu gọi món đang chờ xác nhận']
*** Keywords ***
Kiểm tra hiển thị màn các món đang chọn đúng thông tin sản phẩm, thông tin bàn, địa chỉ, thông tin thanh toán tổng tiền hàng
    [Arguments]    ${ten_hang_hoa}      ${so_luong_sp}
    ${gia_sp}    Lấy giá hàng hóa theo tên hàng hóa     ${ten_hang_hoa}
    ${gia_sp}    remove string    ${gia_sp}    .0
    ${quantity_in_cart}      get text    //*[text()='${ten_hang_hoa}']/parent::div/following-sibling::div/div//p
    ${quantity_in_cart}    remove string    ${quantity_in_cart}    ${SPACE}
    ${price}    Lấy giá của sản phẩm trong màn hình gọi món    ${ten_hang_hoa}
    should be equal as strings    ${so_luong_sp}    ${quantity_in_cart}
    should be equal as strings    ${gia_sp}         ${price}
    ${total}    evaluate    ${so_luong_sp}*${gia_sp}
    ${tong_cong}    get text    ${so_tien_tong_cong}
    ${tong_cong}    remove string    ${tong_cong}    .    đ
    should be equal as strings    ${tong_cong}    ${total}
    Lấy thông tin liên hệ của cửa hàng
    ${table}        get text    ${location_name}
    should be equal as strings    ${table}    ${ten_ban}
    ${address}    get text    ${dia_chi_cua_hang}
    should be equal as strings    ${address}    ${dia_chi}

Lấy giá của sản phẩm trong màn hình gọi món
    [Arguments]    ${ten_hang_hoa}
    ${price}    get text    //*[text()='${ten_hang_hoa}']/parent::div/following-sibling::div/p/span
    ${price}    remove string    ${price}    .    đ
    [Return]    ${price}

Lấy giá hàng hóa theo tên hàng hóa
    [Arguments]    ${ten_hang_hoa}
    ${resp}    API get thông tin hàng hóa theo tên hàng hóa     ${ten_hang_hoa}
    ${gia_hang_hoa}    get value from json      ${resp.json()}    $..CompareBasePrice
    ${gia_hang_hoa}    set variable            ${gia_hang_hoa}[0]
    ${gia_hang_hoa}    convert to string    ${gia_hang_hoa}
    ${gia_hang_hoa}    remove string    ${gia_hang_hoa}    .0
    [Return]    ${gia_hang_hoa}

Kiểm tra button Gửi yêu cầu gọi món Enable bằng việc click button gửi yêu cầu gọi món
    wait element and click         ${btn_gui_yeu_cau_goi_mon}
    wait until page contains element    ${title_yeu_cau_goi_mon_dang_cho_xac_nhan}

Click button Gửi yêu cầu gọi món, kiểm tra hiển thị popup thông báo thay đổi và update sản phẩm về đúng thông tin đã thay đổi ở màn giỏ hàng
    [Arguments]    ${ten_hang_hoa}    ${price}
    sleep    30s         #chờ hệ thống update lại giá
    wait element and click    ${button_dat_giao_hang}
    page should contain element    ${popup_thong_tin_sp_thay_doi}
    wait element and click    ${button_cap_nhat}
    ${gia_sp}    Get giá sản phẩm ở màn hình xác nhận đơn hàng    ${ten_hang_hoa}
    should be equal as strings    ${gia_sp}    ${price}