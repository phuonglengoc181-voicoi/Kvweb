*** Settings ***
Resource    ../../Common/Lib/import.robot
Resource    ../../Api/import_api.robot
*** Keywords ***
Đi đến màn hình admin merchant
    [Arguments]    ${bearertoken}
    ${token}    remove string    ${bearertoken}    Bearer    ${SPACE}
    Open browser url       https://newadmin.kiotvietweb.vn/retail/sso?code=${token}&website_url=admin-merchant/theme/store    ${browser}
    wait until page finish loading

Click chia sẻ website
    wait element and click    ${button_chia_se_website}     30s
    wait until page finish loading

Kiểm tra đúng luồng chia sẻ website
    page should contain element    ${title_chia_se_website_ban_hang}
    page should contain element    ${title_copy_link_website_ban_hang}
    page should contain element    ${button_sao_chep}
    page should contain element    ${button_tai_xuong_pdf}

Click button xem website
    wait element and click          ${button_xem_website_admin_merchant}

Kiểm tra hiển thị website bán hàng
    wait until page finish loading
    page should contain element     ${menu_gio_hang}
    page should contain element     ${textbox_tim_kiem_san_pham}

Click đồng bộ sản phẩm và kiểm tra đang đồng bộ lên website
    wait element and click         ${button_dong_bo_san_pham}
    page should contain element    ${button_dang_dong_bo}

Click menu thông tin cửa hàng
    wait element and click          ${menu_thong_tin_cua_hang}

Lấy thông tin tên, địa chỉ và sdt của gian hàng
    ${response}    Get thông tin cửa hàng
    ${address}    get value from json    ${response.json()}       $.branch.address
    ${phone}      get value from json    ${response.json()}       $.branch.phone
    ${name}       get value from json    ${response.json()}       $.merchant.name
    set test variable    ${address}      ${address}[0]
    set test variable    ${phone}        ${phone}[0]
    set test variable    ${name}         ${name}[0]

Kiểm tra thông tin được đồng bộ từ retail sang khi kích hoạt website
    [Arguments]    ${name}      ${address}       ${phone}
    ${ten_cua_hang}     get value    ${input_textbox_ten_cua_hang}
    ${sdt}              get value    ${input_textbox_so_dien_thoai}
    ${dia_chi}          get value    ${input_textbox_dia_chi_cua_hang}
    should be equal as strings    ${ten_cua_hang}    ${name}
    should be equal as strings    ${dia_chi}    ${address}
    should be equal as strings    ${sdt}    ${phone}

Thay đổi thông tin cửa hàng
    [Arguments]  ${locator}    ${value}
    Press Keys      ${locator}      CTRL+a
    sleep    1s
    press keys    None    BACKSPACE
    input text      ${locator}    ${value}
    wait element and click     ${button_luu_thay_doi}

Kiểm tra hiển thị tên mới ở góc bên trái KVpos
    [Arguments]    ${ten_cua_hang}
    ${get_ten_cua_hang}     get text        ${title_ten_cua_hang}
    should be equal as strings      ${get_ten_cua_hang}    ${ten_cua_hang}

Kiểm tra hiển thị địa chỉ và sdt lên website
    [Arguments]    ${address}    ${phone}    ${zalo}
    scroll element into view    ${muibox_root_footer}
    page should contain element    //p[text()="${address}"]
    ${sdt}    wait element and get text      //p[text()="${address}"]/parent::div/following-sibling::div/p
    ${sdt}      replace string    ${sdt}    ${space}   ${empty}
    should be equal as numbers    ${sdt}    ${phone}
    ${get_zalo}    wait element and get text      ${zalo_website}
    ${get_zalo}      replace string    ${get_zalo}    ${space}   ${empty}
    should be equal as numbers    ${get_zalo}    ${zalo}

*** Variables ***
${zalo_website}                         (//p[text()="Kết nối"]/following-sibling::div)[last()]/p
${muibox_root_footer}                   //div[@id="section-footer"]
${title_ten_cua_hang}                   //p[contains(text(),"Cửa hàng:")]/following-sibling::p
${input_textbox_ten_cua_hang}           //input[@placeholder="Nhập tên cửa hàng"]
${input_textbox_so_dien_thoai}          //input[@placeholder="Nhập số điện thoại"]
${input_textbox_dia_chi_cua_hang}       //input[@placeholder="Nhập địa chỉ cửa hàng"]
${input_textbox_zalo}                   //input[@placeholder="Nhập số zalo"]
${menu_gio_hang}                        //span/following-sibling::p[text()="Giỏ hàng"]
${textbox_tim_kiem_san_pham}            //input[@placeholder="Tìm kiếm sản phẩm"]
${title_cho_giao_dien}                  //p[text()="Chợ giao diện"]
${menu_giao_dien_cua_hang}              //p[text()="Giao diện cửa hàng"]
${menu_thiet_lap_hang_hoa}              //p[text()="Thiết lập hàng hóa"]
${menu_thong_tin_cua_hang}              //p[text()="Thiết lập Hiển thị"]/following-sibling::div//p[text()="Thông tin cửa hàng"]
${dropdown_list_chon_bang_gia_km}       //p[text()="Bảng giá khuyến mại"]/following-sibling::div
${option_chua_chon_bang_gia}            //li[text()="Chưa chọn bảng giá"]
${button_luu_thay_doi}                  //button[text()="Lưu thay đổi"]
${button_xem_website_admin_merchant}    //button[text()="Xem website"]
${title_chia_se_website_ban_hang}       //h4[text()="CHIA SẺ WEBSITE BÁN HÀNG"]
${title_copy_link_website_ban_hang}     //p[text()="Copy link website bán hàng"]
${button_sao_chep}                      //button[text()="Sao chép"]
${button_tai_xuong_pdf}                 //button[text()="Tải xuống (PDF)"]
${button_chia_se_website}               //button[text()="Chia sẻ website"]
${button_dong_bo_san_pham}              //button[text()="Đồng bộ sản phẩm "]
${button_dang_dong_bo}                   //button[text()="Đang đồng bộ..."]