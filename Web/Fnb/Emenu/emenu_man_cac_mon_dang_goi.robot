*** Settings ***
Resource    ../../../Common/Lib/import.robot
Resource    ../../../Api/Fnb/api_thong_tin_cua_hang_fnb.robot
Resource    ../../../Api/Fnb/api_hang_hoa_fnb.robot
Resource    emenu_thong_tin_cua_hang.robot
Resource    ../../../Api/Fnb/api_thiet_lap_gia_fnb.robot
Resource    emenu_man_home.robot

*** Variables ***
${so_tien_tong_cong}                            //*[text()='Tổng cộng']/following-sibling::p/span
${location_name}                                //*[text()='Gọi món tại bàn']/following-sibling::*/div/p/p
${dia_chi_cua_hang}                             (//*[text()='Gọi món tại bàn']/following-sibling::*/div/p)[last()]
${btn_gui_yeu_cau_goi_mon}                      //button[text()='Gửi yêu cầu gọi món']
${title_yeu_cau_goi_mon_dang_cho_xac_nhan}      //*[text()='Yêu cầu gọi món đang chờ xác nhận']
${btn_tiep_tuc_goi_mon}                         //button[text()='Tiếp tục gọi món']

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

Kiểm tra button Gửi yêu cầu gọi món Enable bằng việc click button gửi yêu cầu gọi món
    wait element and click         ${btn_gui_yeu_cau_goi_mon}
    wait until page contains element    ${title_yeu_cau_goi_mon_dang_cho_xac_nhan}

Click button Tiếp tục gọi món và kiểm tra màn hình back về màn home
    wait element and click         ${btn_tiep_tuc_goi_mon}
    Kiểm tra màn home emenu hiển thị đúng UI

Get giá sản phẩm ở màn hình các món đang chọn
    [Arguments]    ${ten_hang_hoa}
    ${price}    get text    //p[text()='${ten_hang_hoa}']/parent::div/following-sibling::div/p/span
    ${price}    remove string    ${price}    .    đ
    [Return]    ${price}

Click button Gửi yêu cầu gọi món, kiểm tra hiển thị popup thông báo thay đổi và update sản phẩm về đúng thông tin đã thay đổi ở màn giỏ hàng
    [Arguments]    ${ten_hang_hoa}    ${price}
    sleep    30s         #chờ hệ thống update lại giá
    wait element and click    ${btn_gui_yeu_cau_goi_mon}
    page should contain element    ${popup_thong_tin_sp_thay_doi}
    wait element and click    ${button_cap_nhat}
    ${gia_sp}    Get giá sản phẩm ở màn hình các món đang chọn    ${ten_hang_hoa}
    should be equal as strings    ${gia_sp}    ${price}

Kiểm tra bảng giá đang áp dụng trên emenu
    ${resp}    API get danh sách bảng giá trên emenu
    ${current_price_book_id}    get value from json    ${resp.json()}       $..current_price_book_id
    ${current_price_book_id}    set variable    ${current_price_book_id}[0]
    ${current_price_book_name}    get value from json    ${resp.json()}     $..price_formulas[?(@.id==${current_price_book_id})].name
    set test variable    ${current_price_book_name}    ${current_price_book_name}[0]
    [Return]    ${current_price_book_name}

Kiểm tra bảng giá đang áp dụng trên emenu là bảng giá chung
    ${current_price_book_name}    Kiểm tra bảng giá đang áp dụng trên emenu
    ${check}    run keyword and return status    should be equal as strings    ${current_price_book_name}    Bảng giá chung
    run keyword if    '${check}'=='False'    Thiết lập bảng giá bán tại cửa hàng (emenu}    Bảng giá chung

Kiểm tra giá hàng hóa đồng bộ theo bảng giá chung
    [Arguments]    ${ten_hang_hoa}
    ${gia_sp}    Lấy giá hàng hóa theo tên hàng hóa     ${ten_hang_hoa}
    ${gia_sp}    remove string    ${gia_sp}    .0
    ${gia_hang_hoa}    Get giá sản phẩm trên màn home emenu    ${ten_hang_hoa}
    should be equal    ${gia_hang_hoa}    ${gia_sp}

Tạo bảng giá mới emenu
    [Arguments]    ${ten_bang_gia}=random
    ${random}     generate random string     10     [LETTERS][NUMBERS]
    ${ten_bang_gia}     set variable if        '${ten_bang_gia}'=='random'    ${random}       ${ten_bang_gia}
    ${resp}    API tạo bảng giá     ${ten_bang_gia}
    ${id_bang_gia}    get value from json   ${resp.json()}    $..Data
    set test variable    ${id_bang_gia}    ${id_bang_gia}[0]
    set test variable    ${ten_bang_gia}    ${ten_bang_gia}

Kiểm tra giá hàng hóa đồng bộ theo bảng giá thiết lập
    [Arguments]    ${ten_hang_hoa}      ${gia_km}
    FOR    ${i}    IN RANGE    ${retry}
        ${gia_hang_hoa}    Get giá sản phẩm trên màn home emenu    ${ten_hang_hoa}
        ${check}    run keyword and return status    should be equal    ${gia_hang_hoa}    ${gia_km}
        exit for loop if    ${check}
        reload page
        run keyword if     '${i}'=='4'    fail
    END