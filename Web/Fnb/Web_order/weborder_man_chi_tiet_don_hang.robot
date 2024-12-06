*** Settings ***
Resource    ../../../Common/Lib/import.robot
Resource    ../../../Api/Fnb/api_thong_tin_cua_hang_fnb.robot
Resource    ../../../Api/Fnb/api_hang_hoa_fnb.robot
Resource    weborder_man_home.robot
Resource    weborder_chi_tiet_mon.robot
Resource    ../../../Api/Fnb/api_thiet_lap_gia_fnb.robot
Resource    ../../../Api/Fnb/api_thu_ngan_fnb.robot
*** Variables ***
${element_trang_thai_don_hang}                  //p[text()='Đơn hàng']/p/div
${element_ma_don_hang}                          //p[text()='Mã đơn hàng']/parent::div/following-sibling::div/p
${element_thoi_gian_order}                      //*[text()='Chờ xác nhận']/following-sibling::p
${element_dia_chi}                              (//p[text()='Mã đơn hàng']/parent::div/parent::div/following-sibling::div//p)[last()]
${element_ho_ten_sdt}                           (//p[text()='Mã đơn hàng']/parent::div/parent::div/following-sibling::div//p)[3]
${element_don_hang_cua_ban}                     (//*[contains(text(),"Đơn hàng của bạn")])
*** Keywords ***
Get trạng thái đơn hàng trên màn chi tiết đơn hàng
    ${status}    get text    ${element_trang_thai_don_hang}
    [Return]    ${status}

Get mã đơn hàng trên màn chi tiết đơn hàng
    ${ma_don_hang}    get text    ${element_ma_don_hang}
    [Return]    ${ma_don_hang}

Get thời gian đặt đơn hàng trên màn chi tiết đơn hàng
    wait until page contains element    ${element_thoi_gian_order}
    ${order_time}    get text    ${element_thoi_gian_order}
    set test variable    ${order_time}    ${order_time}
    [Return]    ${order_time}

Get địa chỉ đặt hàng trên màn chi tiết đơn hàng
    ${dia_chi}    get text    ${element_dia_chi}
    [Return]    ${dia_chi}

Get họ tên và số điện thoại trên màn chi tiết đơn hàng
    ${ho_ten_va_sdt}    get text    ${element_ho_ten_sdt}
    [Return]    ${ho_ten_va_sdt}

Get số lượng tên sản phẩm trên màn chi tiết đơn hàng
    ${so_luong_ten_san_pham}        get text    ${element_don_hang_cua_ban}
    ${so_luong_ten_san_pham}    remove string    ${so_luong_ten_san_pham}        Đơn hàng của bạn    (    )
    [Return]    ${so_luong_ten_san_pham}

Get số lượng sản phẩm đặt mua theo tên sản phẩm trên màn chi tiết đơn hàng
    [Arguments]    ${ten_hang_hoa}
    ${quantity}    get text    //p[text()='${ten_hang_hoa}']/preceding-sibling::p
    ${quantity}    remove string    ${quantity}    x
    [Return]    ${quantity}

Get giá của sản phẩm trên màn chi tiết đơn hàng
    [Arguments]    ${ten_hang_hoa}
    ${price}    get text    //p[text()='${ten_hang_hoa}']/following-sibling::p/span
    ${price}    remove string    ${price}    .    đ
    [Return]    ${price}

Kiểm tra đơn hàng hiển thị đúng thông tin đặt hàng
    [Documentation]    áp dụng với đơn hàng có 1 loại hàng hóa
    [Arguments]    ${order_time}        ${ten_hang_hoa}
#    ${status}    Get trạng thái đơn hàng trên màn chi tiết đơn hàng
    ${ma_don_hang}    Get mã đơn hàng trên màn chi tiết đơn hàng
    ${dia_chi}    Get địa chỉ đặt hàng trên màn chi tiết đơn hàng
    ${ho_ten_va_sdt}    Get họ tên và số điện thoại trên màn chi tiết đơn hàng
    ${quantity}    Get số lượng sản phẩm đặt mua theo tên sản phẩm trên màn chi tiết đơn hàng    ${ten_hang_hoa}
    ${price}    Get giá của sản phẩm trên màn chi tiết đơn hàng    ${ten_hang_hoa}
    ${resp}    API get thông tin đơn hàng theo thời gian đặt hàng      ${order_time}
    ${ma_don_hang_api}    get value from json   ${resp.json()}    $..code
    ${address_api}    get value from json   ${resp.json()}    $..address
    ${locationName_api}    get value from json   ${resp.json()}    $..locationName
    ${wardName_api}    get value from json   ${resp.json()}    $..wardName
    ${name_api}    get value from json   ${resp.json()}    $..name
    ${contactNumber_api}    get value from json   ${resp.json()}    $..contactNumber
    ${quantity_api}    get value from json   ${resp.json()}    $..quantity
    ${price_api}    get value from json   ${resp.json()}    $..price
    ${price_api}    set variable    ${price_api}[0]
    ${price_api}    convert to string    ${price_api}
    ${price_api}    remove string    ${price_api}    .0
    should be equal as strings    ${ma_don_hang}    ${ma_don_hang_api}[0]
    should contain    ${dia_chi}    ${address_api}[0]
#    should contain    ${dia_chi}    ${locationName_api}[0]
    should contain    ${dia_chi}    ${wardName_api}[0]
    should contain    ${ho_ten_va_sdt}    ${contactNumber_api}[0]
    should contain    ${ho_ten_va_sdt}    ${name_api}[0]
    should be equal as strings    ${quantity}    ${quantity_api}[0]
    should be equal as strings    ${price}    ${price_api}

Tạo bảng giá mới
    [Arguments]    ${ten_bang_gia}=random
    ${random}     generate random string     10     [LETTERS][NUMBERS]
    ${ten_bang_gia}     set variable if        '${ten_bang_gia}'=='random'    ${random}       ${ten_bang_gia}
    ${resp}    API tạo bảng giá     ${ten_bang_gia}
    ${id_bang_gia}    get value from json   ${resp.json()}    $..Data
    set test variable    ${id_bang_gia}    ${id_bang_gia}[0]
    set test variable    ${ten_bang_gia}    ${ten_bang_gia}

Kiểm tra bảng giá đang áp dụng trên weborder
    ${resp}    API get danh sách bảng giá trên weborder
    ${current_price_book_id}    get value from json    ${resp.json()}       $..current_price_book_id
    ${current_price_book_id}    set variable    ${current_price_book_id}[0]
    ${current_price_book_name}    get value from json    ${resp.json()}     $..price_formulas[?(@.id==${current_price_book_id})].name
    set test variable    ${current_price_book_name}    ${current_price_book_name}[0]
    [Return]    ${current_price_book_name}

Kiểm tra bảng giá đang áp dụng trên weborder là bảng giá chung
    ${current_price_book_name}    Kiểm tra bảng giá đang áp dụng trên weborder
    ${check}    run keyword and return status    should be equal as strings    ${current_price_book_name}    Bảng giá chung
    run keyword if    '${check}'=='False'    Thiết lập bảng giá bán trực tuyến (weborder)    Bảng giá chung

Kiểm tra giá hàng hóa đồng bộ theo bảng giá chung
    [Arguments]    ${ten_hang_hoa}
    ${gia_sp}    Lấy giá hàng hóa theo tên hàng hóa     ${ten_hang_hoa}
    ${gia_sp}    remove string    ${gia_sp}    .0
    ${gia_hang_hoa}    Get giá sản phẩm trên giao diện website    ${ten_hang_hoa}
    should be equal    ${gia_hang_hoa}    ${gia_sp}

Kiểm tra giá hàng hóa đồng bộ theo bảng giá thiết lập
    [Arguments]    ${ten_hang_hoa}      ${gia_km}
    FOR    ${i}    IN RANGE    ${retry}
        ${gia_hang_hoa}    Get giá sản phẩm trên giao diện website    ${ten_hang_hoa}
        ${check}    run keyword and return status    should be equal    ${gia_hang_hoa}    ${gia_km}
        exit for loop if    ${check}
        reload page
        run keyword if     '${i}'=='4'    fail
    END