*** Settings ***
Resource    ../../Common/Lib/import.robot
Resource    theme.robot
*** Variables ***
${url}                  https://liveretaildeactive.kiotviet.vn/man/#/login
${ten_dang_nhap}        admin
${mat_khau}             123

*** Keywords ***
Kiểm tra hiển thị đúng thông tin bảng giá ở list bảng giá ở màn admin merchant
    [Arguments]    ${ten_bang_gia}
    wait element and click              ${menu_thiet_lap_hang_hoa}
    scroll down on page
    wait element and click              ${dropdown_list_chon_bang_gia_km}
    scroll element into view            //li[text()="${ten_bang_gia}"]
    wait element and click              //li[text()="${ten_bang_gia}"]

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
    scroll element into view            ${dropdown_list_chon_bang_gia_km}
    Click element using JS              ${dropdown_list_chon_bang_gia_km}
    scroll element into view            //li[text()="${ten_bang_gia}"]
    wait element and click              //li[text()="${ten_bang_gia}"]
    wait element and click              ${button_luu_thay_doi}
    Capture Page Screenshot

Không chọn áp dụng bảng giá khuyến mại
    wait element and click              ${menu_thiet_lap_hang_hoa}
    scroll down on page
    wait element and click              ${dropdown_list_chon_bang_gia_km}
    scroll up on page
    wait element and click              //li[text()="Chưa chọn bảng giá"]
    wait element and click              ${button_luu_thay_doi}

Kiểm tra đúng luồng ngừng xuất bản, website không hoạt động nữa
    [Arguments]    ${url}    ${browser}
    Mở website     ${url}    ${browser}
    page should contain element    ${text_trang_khong_hoat_dong}

Kiểm tra đúng luồng chia sẻ website
    page should contain element    ${title_chia_se_website_ban_hang}
    page should contain element    ${title_copy_link_website_ban_hang}
    page should contain element    ${button_sao_chep}
    page should contain element    ${button_tai_xuong_pdf}

Kiểm tra hiển thị màn hình chợ giao diện
    page should contain element    ${title_kho_giao_dien}

Kiểm tra tắt cho phép đặt hàng khi hết tồn kho
    ${response}    Get thông tin thiết lập web bán hàng
    ${allow_order_when_out_stock}    get value from json    ${response.json()}     $..allow_order_when_out_stock
    run keyword if    '${allow_order_when_out_stock}[0]'=='true'    Thiết lập hiển thị hàng hóa và đặt hàng    true    false

*** Variables ***
${title_kho_giao_dien}                  //p[text()="Kho giao diện"]
${button_website}                       //button[normalize-space(.) ="Website"]
${button_thiet_lap_website}             //button[text()="Thiết lập website"]
${button_thiet_lap_mo_rong}             //button[text()="Thiết lập mở rộng"]
${menu_giao_dien_cua_hang}              //p[text()="Giao diện cửa hàng"]
${menu_thiet_lap_hang_hoa}              //p[text()="Thiết lập hàng hóa"]
${menu_thong_tin_cua_hang}              //*[text()='Thiết lập hiển thị']/parent::div/parent::div/following-sibling::div//*[text()='Thông tin cửa hàng']
${title_thong_tin_lien_he}              //*[text()='Thông tin liên hệ']
${dropdown_list_chon_bang_gia_km}       //p[text()='Bảng giá khuyến mại']/following-sibling::div
${option_chua_chon_bang_gia}            //li[text()="Chưa chọn bảng giá"]
${button_luu_thay_doi}                  //button[text()="Lưu thay đổi"]
${text_trang_khong_hoat_dong}           //p[text()="Trang không hoạt động"]
${popup_website_duoc_xuat_ban}          //p[text()="Website của bạn đã được xuất bản và đang hoạt động Online"]
${button_ket_noi_ten_mien}              //p[text()="Kết nối tên miền"]
${button_chinh_sua_thong_tin}           //button[text()="Chỉnh sửa thông tin"]
${button_xem_website}                   //button[text()="Chỉnh sửa thông tin"]/parent::a/following-sibling::a/button[text()="Xem website"]
${title_chia_se_website_ban_hang}       //h4[text()="CHIA SẺ WEBSITE BÁN HÀNG"]
${title_copy_link_website_ban_hang}     //p[text()="Copy link website bán hàng"]
${button_sao_chep}                      //button[text()="Sao chép"]
${button_tai_xuong_pdf}                 //button[text()="Tải xuống (PDF)"]