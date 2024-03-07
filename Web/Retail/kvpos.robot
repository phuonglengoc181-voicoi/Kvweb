*** Settings ***
Resource    ../../Common/Lib/import.robot
Resource    ../../Api/import_api.robot
*** Keywords ***
Đi đến màn hình admin merchant
    [Arguments]    ${bearertoken}
    ${token}    remove string    ${bearertoken}    Bearer    ${SPACE}
    Open browser url       ${URL_ADMIN_MERCHANT}/retail/sso?code=${token}&website_url=admin-merchant/theme/store    ${browser}
    wait until page finish loading
#    Kiểm tra hiển thị popup hướng dẫn và click button bỏ qua hướng dẫn
#
#Kiểm tra hiển thị popup hướng dẫn và click button bỏ qua hướng dẫn
#    run keyword and ignore error    wait element and click    ${button_bo_qua_huong_dan}

Click chia sẻ website
    wait element and click    ${button_chia_se_website}     30s
    wait until page finish loading

Kiểm tra đúng luồng chia sẻ website
    page should contain element    ${title_chia_se_website_ban_hang}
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

Click button đồng bộ và kiểm tra đang đồng bộ lên website
    wait element and click         ${button_dong_bo}
    wait until element is visible  ${text_dang_dong_bo}

Click menu website của tôi
    wait element and click          ${menu_website_cua_toi}
    wait until page finish loading

Click menu thông tin cửa hàng
    wait element and click          ${menu_thong_tin_cua_hang}
    wait until page finish loading

Mở Thiết lập hàng hóa hiển thị lên website
    Click menu danh sách hàng hóa
    wait element and click          ${button_thiet_lap_hh_hien_thi_len_website}

Click menu hàng hóa và giá bán
    wait element and click          ${menu_hang_hoa_va_gia_ban}
    wait until page finish loading

Click menu tên miền
    wait element and click          ${menu_ten_mien}
    wait until page finish loading

Click menu liên kết chat
    wait element and click          ${menu_lien_ket_chat}
    wait until page finish loading

Click menu popup
    wait element and click          ${menu_popup}
    wait until page finish loading

Click menu seo
    wait element and click          ${menu_seo}
    wait until page finish loading

Click menu danh sách bài viết
    wait element and click    ${menu_danh_sach_bai_viet}
    wait until page finish loading

Click menu danh mục bài viết
    wait element and click    ${menu_danh_muc_bai_viet}
    wait until page finish loading

Click menu kho giao diện
    wait element and click          ${menu_kho_giao_dien}
    wait until page finish loading

Click menu chỉnh sửa giao diện
    wait element and click          ${menu_chinh_sua_giao_dien}
    wait until page finish loading

Click menu hình thức bán hàng
    wait element and click          ${menu_hinh_thuc_ban_hang}
    wait until page finish loading

Click toggle bật/tắt nhận tại cửa hàng
    wait element and click          ${toggle_nhan_tai_cua_hang}
    sleep    2s

Click menu danh sách hàng hóa
    wait element and click          ${menu_danh_sach_hang_hoa}
    wait until page finish loading

Click menu kho hình ảnh
    wait element and click          ${menu_kho_hinh_anh}
    wait until page finish loading

Click menu thiết kế banner
    wait element and click          ${menu_thiet_ke_banner}
    wait until page finish loading

Click menu danh mục sản phẩm nổi bật
    wait element and click          ${menu_danh_muc_san_pham_noi_bat}
    run keyword and ignore error    wait element and click    ${button_kham_pha_ngay}
    wait until page finish loading

Kiểm tra hiển thị và click btn khám phá thêm về kho giao diện
    page should contain element    ${button_chinh_sua_giao_dien}
    wait element and click         ${button_kham_pha_them}
    wait until element is visible  ${title_kho_giao_dien}

Check hiển thị đúng UI tên miền
    page should contain element     ${title_gioi_thieu_ten_mien}
    page should contain element     ${title_ten_mien_hien_tai}
    page should contain element     ${button_thay_doi_ten_mien_hien_tai}

Kiểm tra hiển thị đúng tên miền mặc định
    [Arguments]    ${default_domain}
    ${domain}       get text    ${link_ten_mien}
    should contain    ${default_domain}    ${domain}

Random tên miền
    ${random}  generate random string    10    [LETTERS]
    ${ten_mien}    catenate    ${random}.tami.vn
    [Return]    ${ten_mien}

Thay đổi tên miền
    [Arguments]    ${domain}=random
    run keyword and ignore error    wait element and click    ${button_thay_doi_ten_mien_hien_tai}
    ${ten_mien}    Random tên miền
    ${ten_mien_moi}    set variable if     '${gia_ban}'!='random'     ${domain}    ${ten_mien}
    wait element and input text         ${input_nhap_ten_mien_cua_ban}      ${ten_mien_moi}
    wait element and click              ${button_tiep_tuc}

Lấy current URL
    ${current_url}    Get current URL
    set test variable    ${current_url}    ${current_url}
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

Click button thay ảnh tiêu đề trang
    wait element and click    ${button_thay_anh_tieu_de_trang}

Click textbox tiêu đề trang
    wait element and click    ${input_text_tieu_de_trang}

Random số điện thoại
    ${code}    Generate Mobile number
    set test variable    ${sdt}    ${code}

Thay đổi thông tin cửa hàng
    [Arguments]  ${locator}    ${value}=random
    ${random}     generate random string     10     [LETTERS][NUMBERS]
    ${value}     set variable if        '${value}'=='random'    ${random}       ${value}
    set test variable    ${value}    ${value}
    Press Keys      ${locator}      CTRL+a
    sleep    1s
    press keys    None    BACKSPACE
    input text      ${locator}    ${value}
    run keyword and ignore error    wait element and click     ${button_luu_thay_doi}
    run keyword and ignore error    wait until element is visible    ${popup_luu_thay_doi_thanh_cong}

#Kiểm tra hiển thị tên mới ở góc bên trái KVpos
#    [Arguments]    ${ten_cua_hang}
#    ${get_ten_cua_hang}     get text        ${title_ten_cua_hang}
#    ${get_ten_cua_hang}    convert to lower case    ${get_ten_cua_hang}
#    ${ten_cua_hang}    convert to lower case    ${ten_cua_hang}
#    should be equal as strings      ${get_ten_cua_hang}    ${ten_cua_hang}

Click xem hệ thống cửa hàng
    scroll element into view    ${btn_he_thong_cua_hang}
    wait element and click      ${btn_he_thong_cua_hang}
    wait until page finish loading

Kiểm tra hiển thị zalo lên website
    [Arguments]    ${zalo}
    ${get_zalo}    wait element and get text      ${zalo_website}
    ${get_zalo}      replace string    ${get_zalo}    ${space}   ${empty}
    should be equal as numbers    ${get_zalo}    ${zalo}

Kiểm tra hiển thị địa chỉ và sdt lên website
    [Arguments]    ${address}    ${phone}
    scroll element into view    ${muibox_root_footer}
#    page should contain element    //p[text()="${address}"]
#    ${sdt}    wait element and get text      //p[text()="${address}"]/ancestor::a/following-sibling::div//p
#    ${sdt}      replace string    ${sdt}    ${space}   ${empty}
#    should be equal as numbers    ${sdt}    ${phone}
    page should contain element    //p[text()="${address}"]
    ${sdt}    wait element and get text      //p[text()="Hotline: "]/p
    should be equal as numbers    ${sdt}    ${phone}


Kiểm tra đúng luồng theme đã áp dụng
    page should contain element    ${button_dang_ap_dung}
    scroll element into view       ${theme_dang_ap_dung}
    wait element and click         ${theme_dang_ap_dung}
    wait until element is visible  ${text_thong_tin_chi_tiet}
    page should contain element    ${button_tuy_chinh_giao_dien}

Kiểm tra đúng luồng theme chưa áp dụng
    wait element and click         ${button_xem_thu_dau_tien}
    @{windows}                     get window handles
    switch window                  ${windows}[1]
    wait until page finish loading
    page should contain element    ${button_ap_dung_giao_dien}
#    page should contain element    ${button_may_tinh}
#    page should contain element    ${button_dien_thoai}
    ${check}    run keyword and return status    page should contain element       ${button_danh_muc_san_pham}
    run keyword if      '${check}'=='false'     wait until element is visible  ${button_danh_muc_san_pham}

Kiểm tra đúng luồng áp dụng giao diện
    wait element and click         ${button_ap_dung_giao_dien}
    wait until element is visible  ${popup_ap_dung_giao_dien_thanh_cong}

Tìm kiếm sản phẩm trong màn hình danh sách sản phẩm
    [Arguments]    ${keyword_tim_kiem}     ${ten_hang_hoa}
    wait element and input text         ${textbox_nhap_ten_ma_san_pham}     ${keyword_tim_kiem}
    press keys                          ${textbox_nhap_ten_ma_san_pham}     ENTER
    wait until page finish loading
    ${ten_hang_hoa}    convert to lower case    ${ten_hang_hoa}
    page should contain element         //p[text()="${ten_hang_hoa}"]

Ẩn hàng hóa lên website
    [Arguments]    ${ten_hang_hoa}
    #kiểm tra trạng thái sản phẩm
    ${ten_hang_hoa}    convert to lower case    ${ten_hang_hoa}
    ${check}    run keyword and return status    page should contain element    //p[text()="${ten_hang_hoa}"]/ancestor::tr//p[text()="Hiển thị"]
    #click btn ẩn sản phẩm trên website
    run keyword if    ${check}    wait element and click           //p[text()="${ten_hang_hoa}"]/ancestor::tr//button
    run keyword if    ${check}    wait until element is visible    ${popup_da_an_khoi_website}
    run keyword if    ${check}    page should contain element      //p[text()="${ten_hang_hoa}"]/ancestor::tr//p[text()="Ẩn"]

Chọn bộ lọc theo trạng thái
    [Documentation]    có 3 trạng thái : Tất cả, Đang hiển thị trên website, Bị ẩn khỏi website
    [Arguments]    ${trang_thai}=Đang hiển thị trên website
    wait element and click          ${button_bo_loc}
    wait until page finish loading
    wait element and click          ${dropdown_list_trang_thai_bo_loc}
    wait element and click          //p[text()="${trang_thai}"]
    wait element and click          ${button_ap_dung_bo_loc}
    page should contain element     //span[text()="Trạng thái: ${trang_thai}"]
    wait until page finish loading

Kiểm tra đúng luồng chọn hàng hóa
    Wait until table finish loading
    page should contain element        ${checkbox_sp_dau_tien_trong_ds_sp}
    Click element using JS             ${checkbox_sp_dau_tien_trong_ds_sp}
    page should contain element        ${button_thao_tac}

*** Variables ***
${zalo_website}                             (//p[text()="Kết nối"]/following-sibling::div)[last()]//p
${muibox_root_footer}                       //div[@id="section-footer"]
${title_ten_cua_hang}                       (//*[text()="Thiết lập hiển thị"]/ancestor::div)[1]//p[@texttype="text18S"]
${input_textbox_ten_cua_hang}               //input[@placeholder="Nhập tên cửa hàng"]
${input_textbox_so_dien_thoai}              //input[@placeholder="Nhập số điện thoại"]
${input_textbox_dia_chi_cua_hang}           //*[@placeholder="Nhập địa chỉ cửa hàng"]
${input_textbox_zalo}                       //input[@placeholder="Nhập số zalo"]
${input_textbox_facebook}                   //input[@placeholder="Nhập link Facebook"]
${button_thay_anh_dai_dien}                 //p[text()="Ảnh đại diện"]/following-sibling::button
${button_thay_anh_bia}                      //p[text()="Ảnh bìa"]/following-sibling::button
${menu_gio_hang}                            //span/following-sibling::p[text()="Giỏ hàng"]
${textbox_tim_kiem_san_pham}                //input[@placeholder="Tìm kiếm sản phẩm"]
${title_kho_giao_dien}                      //p[text()="Kho giao diện" and @texttype="text20S"]
${menu_website_cua_toi}                     (//*[text()='Website của tôi'])[1]
${menu_giao_dien_cua_hang}                  //p[text()="Giao diện cửa hàng"]
${menu_hang_hoa_va_gia_ban}                 //*[text()="Hàng hoá & giá bán"]
${menu_hinh_thuc_ban_hang}                  //*[text()="Hình thức bán hàng"]
${toggle_nhan_tai_cua_hang}                 //*[text()='Nhận tại cửa hàng']/parent::div/parent::div/following-sibling::*
${menu_ten_mien}                            //*[text()='Thiết lập hiển thị']/parent::div/parent::div/following-sibling::div//*[text()='Tên miền']
${menu_thong_tin_cua_hang}                  //*[text()='Thiết lập hiển thị']/parent::div/parent::div/following-sibling::div//*[text()='Thông tin cửa hàng']
${menu_kho_giao_dien}                       //*[text()='Trang trí cửa hàng']/parent::div/parent::div/following-sibling::div//*[text()='Kho giao diện']
${menu_chinh_sua_giao_dien}                 //*[text()='Trang trí cửa hàng']/parent::div/parent::div/following-sibling::div//*[text()='Chỉnh sửa giao diện']
${menu_popup}                               //*[text()='Tiện ích']/parent::div/parent::div/following-sibling::div//*[text()='Popup']
${menu_seo}                                 //*[text()='Tiện ích']/parent::div/parent::div/following-sibling::div//*[text()='SEO']
${menu_lien_ket_chat}                       //*[text()='Tiện ích']/parent::div/parent::div/following-sibling::div//*[text()='Liên kết Chat']
${menu_danh_muc_bai_viet}                   //*[text()='Bài viết']/parent::div/parent::div/following-sibling::div//*[text()='Danh mục bài viết']
${menu_danh_sach_bai_viet}                  //*[text()='Bài viết']/parent::div/parent::div/following-sibling::div//*[text()='Danh sách bài viết']
${menu_danh_sach_hang_hoa}                  //*[text()='Hàng hoá']/parent::div/parent::div/following-sibling::div//*[text()='Danh sách hàng hoá']
${button_thiet_lap_hh_hien_thi_len_website}     //p[text()='Hướng dẫn']/parent::button/parent::div/following-sibling::div
${menu_kho_hinh_anh}                        (//p[text()="Kho hình ảnh"])[1]
${menu_thiet_ke_banner}                     //p[text()="Thiết kế banner"]
${menu_danh_muc_san_pham_noi_bat}           (//p[text()="Danh mục nổi bật"])[1]
${button_danh_muc_san_pham}                 //*[text()="Danh mục sản phẩm"]
${button_kham_pha_ngay}                     //button[text()="Khám phá ngay"]
${dropdown_list_chon_bang_gia_km}           //p[text()='Bảng giá khuyến mại']/following-sibling::div
${option_chua_chon_bang_gia}                //li[text()="Chưa chọn bảng giá"]
${bang_gia_thu_2_trong_dropdown_list}       (//li[text()="Chưa chọn bảng giá"]/following-sibling::li)[1]
${button_luu_thay_doi}                      //button[text()="Lưu thay đổi"]
${button_xem_website_admin_merchant}        //button[text()="Xem website"]
${title_chia_se_website_ban_hang}           //p[text()="Chia sẻ website"]
${title_copy_link_website_ban_hang}         //p[text()="Copy link website bán hàng"]
${button_sao_chep}                          //*[text()="Sao chép"]
${button_tai_xuong_pdf}                     //*[text()="Tải ảnh"]
${button_chia_se_website}                   //*[text()="Chia sẻ website"]
${button_close_share}                       //*[@data-testid="CloseIcon"]
${button_dong_bo_san_pham}                  //button[text()="Đồng bộ sản phẩm "]
${button_dong_bo}                           //button[text()="Đồng bộ"]
${button_dang_dong_bo}                      //button[text()="Đang đồng bộ..."]
${text_dang_dong_bo}                        //p[text()="Quá trình đồng bộ đang được xử lý. Vui lòng kiểm tra lại sau"]
${title_gioi_thieu_ten_mien}                //p[text()="Tạo tên miền cá nhân để nâng cao khả năng tìm thấy trang web của bạn với khách hàng"]
${title_ten_mien_hien_tai}                  //p[text()="Tên miền hiện tại:"]
${input_nhap_ten_mien_cua_ban}              //input[@placeholder="Ví dụ là: tenmienabc.com"]
${button_thay_doi_ten_mien_hien_tai}        //button[text()="Thay đổi tên miền hiện tại"]
${link_ten_mien}                            //*[text()="Tên miền hiện tại:"]/following-sibling::div//a
${popup_luu_thay_doi_thanh_cong}            //p[text()="Lưu thay đổi thành công"]
${button_dang_ap_dung}                      //button[text()="Đang áp dụng"]
${theme_dang_ap_dung}                       //button[text()="Đang áp dụng"]/parent::div/preceding-sibling::div
${text_thong_tin_chi_tiet}                  //p[text()="Thông tin chi tiết"]
${button_tuy_chinh_giao_dien}               //button[text()="Tùy chỉnh giao diện"]
${button_chinh_sua_giao_dien}               //button[text()="Chỉnh sửa giao diện"]
${button_xem_thu_dau_tien}                  (//button[text()="Xem thử"])[1]
${button_ap_dung_giao_dien}                 //button[text()="Áp dụng giao diện"]
${button_may_tinh}                          //button[text()="Máy tính"]
${button_dien_thoai}                        //button[text()="Điện thoại"]
${popup_ap_dung_giao_dien_thanh_cong}       //p[text()="Áp dụng giao diện thành công”"]
${button_kham_pha_them}                     //button[text()="Khám phá thêm"]
${title_giao_dien_dang_su_dung}             //p[text()="Giao diện đang sử dụng"]
${textbox_nhap_ten_ma_san_pham}             //input[@placeholder="Theo mã, tên hàng"]
${popup_da_hien_thi_len_website}            //p[contains(text(),'đã hiển thị trên website')]
${popup_da_an_khoi_website}                 //p[contains(text(),'đã ẩn khỏi website')]
${button_bo_loc}                            //button[text()="Bộ lọc"]
${button_ap_dung_bo_loc}                    //button[text()="Áp dụng bộ lọc"]
${box_trang_thai_bi_an_khoi_website}        //span[text()="Trạng thái: Bị ẩn khỏi website"]
${box_trang_thai_hien_thi_tren_website}     //span[text()="Trạng thái: Đang hiển thị trên website"]
${box_trang_thai_tat_ca}                    //span[text()="Trạng thái: Tất cả"]
${dropdown_list_trang_thai_bo_loc}          //p[text()="Bộ lọc"]/parent::div/following-sibling::div//p[text()="Trạng thái"]/following-sibling::div
${checkbox_sp_dau_tien_trong_ds_sp}         (//input[contains(@class,'PrivateSwitchBase-input')])[2]
${button_hien_thi}                          //button[text()="Hiển thị"]
${button_an}                                //button[text()="Ẩn"]
${button_thao_tac}                          //button[text()="Thao tác"]
${button_tiep_tuc}                          //button[text()="Tiếp tục"]
${button_sao_chep}                          //button[text()="Sao chép"]
${popup_sao_chep_ip_thanh_cong}             //p[text()="Sao chép địa chỉ IP thành công"]
${hdsd_xem_chi_tiet_matbao.vn}              (//a[text()="xem chi tiết"])[1]
${button_thay_anh_tieu_de_trang}            //p[text()='Thay ảnh']
${input_text_tieu_de_trang}                 //*[@placeholder="Nhập tiêu đề trang"]
${button_bo_qua_huong_dan}                  //*[text()='Bỏ qua']
${btn_he_thong_cua_hang}                    //*[text()='Hệ thống cửa hàng:']/following-sibling::*/a