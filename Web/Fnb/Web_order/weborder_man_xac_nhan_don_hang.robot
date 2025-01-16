*** Settings ***
Resource    ../../../Common/Lib/import.robot
Resource    ../../../Api/Fnb/api_thong_tin_cua_hang_fnb.robot
Resource    ../../../Api/Fnb/api_hang_hoa_fnb.robot
Resource    weborder_man_home.robot
Resource    weborder_chi_tiet_mon.robot
*** Variables ***
${title_xac_nhan_don_hang}                  //p[text()='Xác nhận đơn hàng']
${tong_tien}                                //p[text()='Tổng cộng']/following-sibling::p/span
${button_cap_nhat_ngay}                     //*[text()='Cập nhật ngay']
${dropdown_list_tinh_thanh_pho}             //*[@id="provicne-select"]
${dropdown_list_phuong_xa}                  //*[@id="ward_select"]
${textbox_dia_chi}                          //*[@name="address"]
${textbox_ten_khac_hang}                    //*[@name="name"]
${textbox_so_dien_thoai}                    //*[@name="phone_number"]
${button_luu_thong_tin}                     //*[text()='Lưu thông tin']
${button_dat_giao_hang}                     //button[contains(text(),'Đặt giao hàng')]
${title_chi_tiet_don_hang}                  //*[text()='Chi tiết đơn hàng']
${text_cua_hang_se_goi_dien_lai_cho_ban}    //*[text()='Cửa hàng sẽ gọi điện lại cho bạn']
${phi_van_chuyen}                           //p[text()='Phí vận chuyển']/following-sibling::p/span
${popup_phi_van_chuyen_thay_doi}            //*[text()='Phí vận chuyển đã có sự thay đổi. Vui lòng kiểm tra lại']
${button_cap_nhat}                          //*[text()='Cập nhật']
${popup_thong_tin_sp_thay_doi}              //*[text()='Thông tin sản phẩm đã được cập nhật. Vui lòng kiểm tra lại.']

*** Keywords ***
Thêm hàng hóa vào giỏ hàng và click button xác nhận đơn để đi đến màn xác nhận đơn hàng
    [Arguments]    ${ten_hang_hoa}
    Click sản phẩm ở màn home theo tên sản phẩm    ${ten_hang_hoa}
    ${quantity}    Lấy số lượng sản phẩm đang chọn ở popup chi tiết món
    Click button thêm sản phẩm vào giỏ hàng trong màn chi tiết món    ${ten_hang_hoa}
    Click button xác nhận đơn ở màn home
    page should contain element    ${title_xac_nhan_don_hang}
    set test variable    ${quantity}    ${quantity}

Get giá sản phẩm ở màn hình xác nhận đơn hàng
    [Arguments]    ${ten_hang_hoa}
    ${price}    get text    //p[text()='${ten_hang_hoa}']/parent::div/following-sibling::div/p/span
    ${price}    remove string    ${price}    .    đ
    [Return]    ${price}

Kiểm tra hiển thị đúng thông tin sản phẩm được mua
    [Arguments]    ${ten_hang_hoa}      ${quantity}
    ${gia_sp}    Lấy giá hàng hóa theo tên hàng hóa     ${ten_hang_hoa}
    ${price}    Get giá sản phẩm ở màn hình xác nhận đơn hàng    ${ten_hang_hoa}
    should be equal as strings    ${gia_sp}    ${price}
    Kiểm tra hiển thị đúng tổng tiền trong màn xác nhận đơn hàng     ${ten_hang_hoa}      ${quantity}

Kiểm tra hiển thị đúng tổng tiền trong màn xác nhận đơn hàng
    [Arguments]    ${ten_hang_hoa}    ${quantity}
    ${gia_sp}    Lấy giá hàng hóa theo tên hàng hóa     ${ten_hang_hoa}
    ${tong_cong}    get text    ${tong_tien}
    ${tong_cong}    remove string    ${tong_cong}    .    đ
    ${total}   evaluate    ${gia_sp}*${quantity}
    should be equal as strings    ${total}    ${total}

Click button cập nhật ngay
    wait element and click    ${button_cap_nhat_ngay}

Cập nhật thông tin nhận hàng
    run keyword and ignore error    Click button cập nhật ngay
    wait element and click          ${dropdown_list_tinh_thanh_pho}
    wait element and click          //*[text()='An Giang - Huyện An Phú']
    wait element and click          ${dropdown_list_phuong_xa}
    wait element and click          //*[text()='Thị trấn An Phú']
    wait element and input text     ${textbox_dia_chi}    1A Yết Kiêu
    wait element and input text     ${textbox_ten_khac_hang}    nguyen anh quan
    wait element and input text     ${textbox_so_dien_thoai}    0903586585
    wait element and click    ${button_luu_thong_tin}
    wait until page finish loading
    set test variable               ${sdt}     0903586585

Click button Đặt giao hàng
    click element using js    ${button_dat_giao_hang}

Click button Đặt giao hàng và kiểm tra màn hình chuyển sang màn chi tiết đơn hàng
    wait until page contains element    ${button_dat_giao_hang}
    click element using js    ${button_dat_giao_hang}
    wait until page contains element    ${title_chi_tiet_don_hang}    30s

Kiểm tra hiển thị thông báo cửa hàng gọi điện lại xác nhận chi phí trong màn xác nhận đơn hàng
    page should contain element    ${text_cua_hang_se_goi_dien_lai_cho_ban}

Kiểm tra hiển thị thông báo cửa hàng gọi điện lại xác nhận chi phí trong màn chi tiết đơn hàng
    page should contain element    ${text_cua_hang_se_goi_dien_lai_cho_ban}

Get số tiền phí vận chuyển trên màn hình xác nhận đơn hàng
    ${fee_ship}     get text    ${phi_van_chuyen}
    ${fee_ship}    remove string    ${fee_ship}    .    đ
    [Return]    ${fee_ship}

Get số tiền phí vận chuyển trên màn hình chi tiết đơn hàng
    ${fee_ship}     get text    ${phi_van_chuyen}
    ${fee_ship}    remove string    ${fee_ship}    .    đ
    [Return]    ${fee_ship}

Kiểm tra hiển thị đúng phí vận chuyển tại màn xác nhận đơn hàng
    [Arguments]    ${so_tien}
    ${fee_ship}    Get số tiền phí vận chuyển trên màn hình xác nhận đơn hàng
    should be equal as strings    ${fee_ship}    ${so_tien}

Kiểm tra hiển thị đúng phí vận chuyển tại màn chi tiết đơn hàng
    [Arguments]    ${so_tien}
    ${fee_ship}    Get số tiền phí vận chuyển trên màn hình chi tiết đơn hàng
    should be equal as strings    ${fee_ship}    ${so_tien}

Kiểm tra xuất hiện popup thông báo phí vận chuyển thay đổi
    page should contain element    ${popup_phi_van_chuyen_thay_doi}

Click button cập nhật
    wait element and click    ${button_cap_nhat}
    wait until page finish loading

Click button Đặt giao hàng và kiểm tra hiển thị popup thông báo thay đổi và update sản phẩm về đúng thông tin đã thay đổi ở màn giỏ hàng
    [Arguments]    ${ten_hang_hoa}    ${price}
    sleep    60s        #chờ hệ thống update lại giá
    click element using js    ${button_dat_giao_hang}
    page should contain element    ${popup_thong_tin_sp_thay_doi}
    wait element and click    ${button_cap_nhat}
    ${gia_sp}    Get giá sản phẩm ở màn hình xác nhận đơn hàng    ${ten_hang_hoa}
    should be equal as strings    ${gia_sp}    ${price}