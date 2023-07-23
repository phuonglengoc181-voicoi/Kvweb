*** Settings ***
Resource    ../../Common/Lib/import.robot
*** Keywords ***
Đi đến màn hình admin merchant
    Open browser url       ${admin_merchant_url}    ${browser}
    wait until page finish loading

Kiểm tra hiển thị đúng thông tin bảng giá ở list bảng giá ở màn admin merchant
    [Arguments]    ${ten_bang_gia}
    wait element and click              ${menu_thiet_lap_hang_hoa}
    scroll down on page
    wait element and click              ${dropdown_list_chon_bang_gia_km}
    mouse over                          ${option_chua_chon_bang_gia}
    page should contain element         //li[text()="${ten_bang_gia}"]

Kiểm tra không hiển thị bảng giá ở màn admin merchant
    [Arguments]    ${ten_bang_gia}
    wait element and click              ${menu_thiet_lap_hang_hoa}
    scroll down on page
    wait element and click              ${dropdown_list_chon_bang_gia_km}
    mouse over                          ${option_chua_chon_bang_gia}
    page should not contain element         //li[text()="${ten_bang_gia}"]

Chọn bảng giá khuyến mại
    [Arguments]    ${ten_bang_gia}
    wait element and click              ${menu_thiet_lap_hang_hoa}
    scroll down on page
    wait element and click              ${dropdown_list_chon_bang_gia_km}
    scroll element into view            //li[text()="${ten_bang_gia}"]
    click element                       //li[text()="${ten_bang_gia}"]
    wait element and click              ${button_luu_thay_doi}
    Capture Page Screenshot

Không chọn áp dụng bảng giá khuyến mại
    wait element and click              ${menu_thiet_lap_hang_hoa}
    scroll down on page
    wait element and click              ${dropdown_list_chon_bang_gia_km}
    scroll up on page
    wait element and click              //li[text()="Chưa chọn bảng giá"]
    wait element and click              ${button_luu_thay_doi}

*** Variables ***
${button_website}                       //button[normalize-space(.) ="Website"]
${button_thiet_lap_website}             //button[text()="Thiết lập website"]
${button_thiet_lap_mo_rong}             //button[text()="Thiết lập mở rộng"]
${menu_giao_dien_cua_hang}              //p[text()="Giao diện cửa hàng"]
${menu_thiet_lap_hang_hoa}              //p[text()="Thiết lập hàng hóa"]
${dropdown_list_chon_bang_gia_km}       //p[text()="Bảng giá khuyến mại"]/following-sibling::div
${option_chua_chon_bang_gia}            //li[text()="Chưa chọn bảng giá"]
${button_luu_thay_doi}                  //button[text()="Lưu thay đổi"]
