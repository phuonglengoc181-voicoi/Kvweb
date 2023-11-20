*** Settings ***
Resource    ../../Api/import_api.robot
Resource    ../../Common/Lib/import.robot

*** Keywords ***
Kiểm tra hiển thị đúng ui hình thức nhận tại cửa hàng, đúng thông tin sản phẩm chọn mua và hiển thị thông tin địa chỉ cửa hàng
    [Arguments]    ${ten_sp}
    wait element and click          ${radio_button_nhan_tai_cua_hang}
    page should contain element     ${title_thanh_toan_khi_nhan_hang}
#    page should contain element     ${radio_button_chuyen_khoan_momo}
#    page should contain element     ${radio_button_chuyen_khoan_ngan_hang}
    page should contain element     ${textbox_ghi_chu_don_hang}
    page should contain element     ${textbox_ten_khach_hang}
    page should contain element     ${textbox_so_dien_thoai}
    page should contain element     ${button_dat_hang}
    Kiểm tra hiển thị đúng địa chỉ cửa hàng trong màn hình xác nhận đơn hàng
    Kiểm tra hiển thị đúng thông tin sản phẩm chọn mua    ${ten_sp}

Kiểm tra hiển thị đúng địa chỉ cửa hàng trong màn hình xác nhận đơn hàng
    ${response}    Get thông tin cửa hàng
    ${address}    get value from json    ${response.json()}     $.branch.address
    wait element and click    ${radio_button_nhan_tai_cua_hang}
    ${text}    get text    ${dia_chi_nhan_tai_cua_hang}
    should be equal as strings      ${text}    ${address}[0]

Kiểm tra hiển thị đúng thông tin sản phẩm chọn mua
    [Arguments]    ${ten_sp}
    #kiểm tra tên sản phẩm
    ${text}    get text    ${sp_dau_tien_trong_don_hang}
    should be equal as strings      ${text}    ${ten_sp}
    #kiểm tra đơn giá sản phẩm
    ${info}    Lấy thông tin hàng hóa KV    ${ten_sp}
    ${gia_sp}    get value from json        ${info}    $..BasePrice
    ${gia_sp}    set variable    ${gia_sp}[0]
    page should contain element    (//p[text()="${ten_sp}"]/parent::div/parent::div/following-sibling::div)[1]//span    #${don_gia_theo_ten_sp}
    ${text_gia_sp}    wait element and get text    (//p[text()="${ten_sp}"]/parent::div/parent::div/following-sibling::div)[1]//span
    ${text_gia_sp}    remove string    ${text_gia_sp}    .    đ
    should be equal as numbers    ${gia_sp}    ${text_gia_sp}
    #kiểm tra Thành tiền
    ${text_sl}    get text    (//p[text()="${ten_sp}"]/parent::div/parent::div/following-sibling::div)[2]/p    #${so_luong_theo_ten_sp}
    ${text_sl}    remove string   ${text_sl}    x
    ${text_thanh_tien}    get text    (//p[text()="${ten_sp}"]/parent::div/parent::div/following-sibling::div)[3]//span    #${thanh_tien_theo_ten_sp}
    ${text_thanh_tien}    remove string   ${text_thanh_tien}    .    đ
    ${total}    evaluate    ${gia_sp}*${text_sl}
    should be equal as numbers    ${total}     ${text_thanh_tien}

Kiểm tra hiển thị validate khi không nhập hoặc nhập sai tên khách hàng và sdt
    page should contain element    ${textbox_ten_khach_hang}
    page should contain element    ${textbox_so_dien_thoai}
    wait element and click         ${button_dat_hang}
    element should be visible      ${validate_vui_long_nhap_ho_ten}
    element should be visible      ${validate_sdt_khong_dung_dinh_dang}
    input text                     ${textbox_so_dien_thoai}    1234567
    wait element and click         ${button_dat_hang}
    page should contain element    ${validate_sdt_khong_dung_dinh_dang}

Kiểm tra hiển thị validate khi không nhập địa chỉ
    wait element and click          ${button_dat_hang}
    element should be visible       ${validate_vui_long_chon_tinh_thanh}
    element should be visible       ${validate_vui_long_chon_phuong_xa}
    element should be visible       ${validate_vui_long_nhap_dia_chi}

Kiểm tra hiển thị khi nhập đúng tên khách hàng và sdt, ghi chú
    reload page
    Nhập ghi chú cho hàng hóa và đơn hàng       đây là ghi chú
    wait element and input text    ${textbox_ten_khach_hang}    anh quan nguyen
    wait element and input text    ${textbox_so_dien_thoai}     0901231234
    wait element and click         ${button_dat_hang}
    page should not contain element        ${validate_vui_long_nhap_ho_ten}
    page should not contain element        ${validate_vui_long_nhap_sdt}
    page should not contain element        ${validate_sdt_khong_dung_dinh_dang}

Kiểm tra hiển thị khi chọn địa chỉ nhận hàng
    reload page
    wait element and input text    ${textbox_dia_chi_nhan_hang}    1A yet kieu
    wait element and click      ${dropdown_list_tinh_tp_quan_huyen}
    wait element and click      ${button_an_giang_huyen_an_phu}
    wait element and click      ${button_xac_nhan}
    wait element and click      ${dropdown_list_phuong_xa}
    wait element and click      ${button_thi_tran_an_phu}
    wait element and click      ${button_xac_nhan}
    page should not contain element        ${validate_vui_long_chon_tinh_thanh}
    page should not contain element        ${validate_vui_long_chon_phuong_xa}
    page should not contain element        ${validate_vui_long_nhap_dia_chi}

Nhập ghi chú cho hàng hóa và đơn hàng
    [Arguments]    ${text}
    wait element and input text         ${textbox_ghi_chu_don_hang}     ${text}

Điền thông tin khách hàng, chọn hình thức nhận tại cửa hàng
    wait element and input text    ${textbox_ten_khach_hang}    anh quan nguyen
    wait element and input text    ${textbox_so_dien_thoai}     0901231234
    wait element and click         ${radio_button_nhan_tai_cua_hang}

Click đặt hàng và kiểm tra đặt hàng thành công
    wait element and click         ${button_dat_hang}
    wait until page finish loading
    wait until page contains element    ${title_dat_hang_thanh_cong}

Kiểm tra hiển thị popup thông báo thay đổi và quay trở lại màn giỏ hàng
    sleep    20s
    wait element and click         ${button_dat_hang}
    wait until page contains element    ${popup_cap_nhat_san_pham}
    wait element and click         ${button_cap_nhat_ngay}
    wait until page finish loading
    page should contain element    ${title_gio_hang}

Kiểm tra hiển thị đúng ui hình thức giao hàng tận nơi, đúng thông tin sản phẩm chọn mua và hiển thị thông tin địa chỉ cửa hàng
    [Arguments]    ${ten_sp}
#    page should contain element     ${radio_button_thanh_toan_tien_mat}
#    page should contain element     ${radio_button_chuyen_khoan_momo}
#    page should contain element     ${radio_button_chuyen_khoan_ngan_hang}
    page should contain element     ${title_phuong_thuc_thanh_toan}
    page should contain element     ${textbox_ghi_chu_don_hang}
    page should contain element     ${textbox_ten_khach_hang}
    page should contain element     ${textbox_so_dien_thoai}
    page should contain element     ${button_dat_hang}
    page should contain element     ${dropdown_list_tinh_tp_quan_huyen}
    page should contain element     ${dropdown_list_phuong_xa}
    page should contain element     ${textbox_dia_chi_nhan_hang}
    Kiểm tra hiển thị đúng thông tin sản phẩm chọn mua    ${ten_sp}

Nhập đầy đủ thông tin màn hình thanh toán giao hàng tận nơi
    wait element and input text    ${textbox_ten_khach_hang}    anh quan nguyen
    wait element and input text    ${textbox_so_dien_thoai}     0901231234
    wait element and input text    ${textbox_dia_chi_nhan_hang}    1A yet kieu
    wait element and click      ${dropdown_list_tinh_tp_quan_huyen}
    wait element and click      ${button_an_giang_huyen_an_phu}
    wait element and click      ${button_xac_nhan}
    wait until element is not visible    ${button_xac_nhan}
    wait element and click      ${dropdown_list_phuong_xa}
    wait element and click      ${button_thi_tran_an_phu}
    wait element and click      ${button_xac_nhan}

Kiểm tra thông tin đặt hàng sau được tự động fill lại ở màn hình xác nhận đơn hàng
    [Arguments]    ${ten_kh}    ${sdt}    ${tinh_tp}    ${phuong_xa}    ${dia_chi}
    ${get_ten_kh}       get value    ${textbox_ten_khach_hang}
    ${get_sdt}          get value    ${textbox_so_dien_thoai}
    ${get_tinh_tp}      get value    ${dropdown_list_tinh_tp_quan_huyen}
    ${get_phuong_xa}    get value    ${dropdown_list_phuong_xa}
    ${get_dia_chi}      get value    ${textbox_dia_chi_nhan_hang}
    should be equal as strings    ${get_ten_kh}    ${ten_kh}
    should be equal as strings    ${get_sdt}    ${sdt}
    should be equal as strings    ${get_tinh_tp}    ${tinh_tp}
    should be equal as strings    ${get_phuong_xa}    ${phuong_xa}
    should be equal as strings    ${get_dia_chi}    ${dia_chi}

Kiểm tra giá hàng hóa đã thay đổi
    [Arguments]    ${ten_sp}
    ${resp}    Lấy thông tin trên web bán hàng

Click textbox tên người nhận
    wait element and click    ${textbox_ten_khach_hang}

Click textbox số điện thoại
    wait element and click    ${textbox_so_dien_thoai}

Click radio button nhận tại cửa hàng
    wait element and click    ${radio_button_nhan_tai_cua_hang}

Click radio button giao hàng tận nơi
    wait element and click    ${radio_button_giao_hang_tan_noi}
*** Variables ***
${title_don_hang_dang_duoc_xu_ly}       //p[text()="Đơn hàng đang được xử lý"]
${title_dat_hang_thanh_cong}            //p[text()="Đặt hàng thành công!"]
${title_xac_nhan_don_hang}              //p[text()="Xác nhận đơn hàng"]
${radio_button_nhan_tai_cua_hang}       //p[text()="Nhận tại cửa hàng"]/parent::span/preceding-sibling::div/span
${radio_button_giao_hang_tan_noi}       //p[text()="Giao hàng tận nơi"]/parent::span/preceding-sibling::div/span
${title_chon_hinh_thuc_nhan_hang}       //p[text()="Chọn hình thức nhận hàng"]
${dia_chi_nhan_tai_cua_hang}            (//p[text()="Hình thức nhận hàng"]/parent::div/div/div)[last()]//p
${sp_dau_tien_trong_don_hang}           ((//p[text()="Sản phẩm"]/parent::div/following-sibling::div/div)[1]//p)[1]
${title_phuong_thuc_thanh_toan}         //p[text()="Phương thức thanh toán"]
${title_thanh_toan_khi_nhan_hang}       //p[text()="Thanh toán khi nhận hàng"]
${radio_button_thanh_toan_tien_mat}     (//p[text()="Thanh toán bằng tiền mặt khi nhận hàng"]/parent::div/preceding-sibling::div)[1]
${radio_button_chuyen_khoan_momo}       (//p[text()="Chuyển khoản qua ví Momo"]/parent::div/preceding-sibling::div)[1]
${radio_button_chuyen_khoan_ngan_hang}  (//p[text()="Chuyển khoản qua ngân hàng"]/parent::div/preceding-sibling::div)[1]
${title_thong_tin_khach_hang}           //p[text()="Thông tin khách hàng"]
${textbox_ten_khach_hang}               (//p[text()="Thông tin khách hàng"]/parent::div//input)[1]
${textbox_so_dien_thoai}                (//p[text()="Thông tin khách hàng"]/parent::div//input)[2]
${validate_vui_long_nhap_ho_ten}        //p[text()="Vui lòng nhập họ và tên"]
${validate_vui_long_nhap_sdt}           //p[text()="Vui lòng nhập số điện thoại"]
${validate_sdt_khong_dung_dinh_dang}    //p[text()="Số điện thoại không đúng định dạng"]
${textbox_ghi_chu_don_hang}             //textarea[@placeholder="Nhập ghi chú (Nếu có)"]
${button_dat_hang}                      //button[text()="Đặt hàng"]
${popup_cap_nhat_san_pham}              //p[text()="Cập nhật sản phẩm"]
${button_cap_nhat_ngay}                 //button[text()="Cập nhật ngay"]
${title_gio_hang}                       //p[text()="Giỏ hàng"]
${dropdown_list_tinh_tp_quan_huyen}     (//p[text()="Giao hàng tận nơi"]/ancestor::div[@role="radiogroup"]/following-sibling::div//input)[1]
${dropdown_list_phuong_xa}              (//p[text()="Giao hàng tận nơi"]/ancestor::div[@role="radiogroup"]/following-sibling::div//input)[2]
${textbox_dia_chi_nhan_hang}            (//p[text()="Giao hàng tận nơi"]/ancestor::div[@role="radiogroup"]/following-sibling::div//input)[last()]
${validate_vui_long_chon_tinh_thanh}    //p[text()="Vui lòng chọn Tỉnh/Thành phố - Quận/Huyện"]
${validate_vui_long_chon_phuong_xa}     //p[text()="Vui lòng chọn Phường/Xã"]
${validate_vui_long_nhap_dia_chi}       //p[text()="Vui lòng nhập địa chỉ nhận hàng"]
${button_an_giang_huyen_an_phu}         //button[text()="An Giang - Huyện An Phú"]
${button_thi_tran_an_phu}               //button[text()="Thị trấn An Phú"]
${button_xac_nhan}                      //button[text()="Xác nhận"]
${button_quay_lai}                      //button[text()="Quay lại"]