*** Settings ***
Resource    ../../Common/Lib/import.robot
Resource    ../../Api/import_api.robot
Resource    ../../Web/Kiot_viet/thiet_lap_website.robot
Resource    ../../Web/Retail/kvpos.robot
Resource    ../../Web/Page_builder/page_builder.robot
Resource    ../../Web/Retail/admin_merchant_kho_giao_dien.robot

*** Variables ***
${text_hien_thi_khi_danh_sach_trong}                   //p[text()='Thêm nhiều giao diện để chỉnh sửa linh hoạt và có thể xuất bản bất cứ lúc nào']
${list_draft_theme}                                    //div[@id="list-draft-theme"]/div/div/div
${button_..._cua_theme_dau_tien}                       ((//div[@id="list-draft-theme"]/div/div)[1]//button)[1]
${button_xoa_trong_button_...}                         //button[text()='Xem trước']/following-sibling::button[text()='Xóa']
${button_xoa_giao_dien}                                //div[@aria-labelledby='customized-dialog-title']//button[text()='Xóa']
${button_huy_tren_popup}                               //button[text()='Hủy']
${button_X}                                            //p[contains(text(),'Xóa giao diện')]/following-sibling::button
${popup_xoa_giao_dien}                                 //p[contains(text(),'Xóa giao diện')]
${toast_xoa_giao_dien_thanh_cong}                      //p[text()='Xóa thành công']
${toast_them_giao_dien_thanh_cong}                     //p[text()='Thêm giao diện mới thành công']
${toast_ap_dung_giao_dien_chinh_thanh_cong}            //p[text()='Áp dụng giao diện chính thành công']
${button_them_tren_theme_mau_trong_kho_giao_dien}      (//button[text()='Thêm'])[1]
${theme_dau_tien_co_btn_them_enable}                   (//button[text()='Thêm'])[1]/../../preceding-sibling::*
${popup_chi_them_toi_da_3_giao_dien}                   //p[text()='Bạn chỉ có thể thêm tối đa 3 giao diện']
${button_close_popup_chi_them_toi_da_3_giao_dien}      //p[text()='Bạn chỉ có thể thêm tối đa 3 giao diện']/following-sibling::button
${xpath_theme_add_lastest}                             (//*[text()='Kho lưu trữ giao diện']/../following-sibling::div//p[@texttype="text16S"])[1]
${button_them_giao_dien}                               //button[text()='Thêm giao diện']
${ten_theme_trong_man_hình_chi_tiet_theme}             //button[text()='Thêm giao diện']/../../p[1]
${title_popup_them_giao_dien_moi_thanh_cong}           //p[text()='Giao diện mới đã được thêm vào kho lưu trữ. Bạn có thể vào chỉnh sửa giao diện mới ngay bây giờ!']
${button_chinh_sua_ngay}                               //button[text()='Chỉnh sửa ngay']
${button_dong}                                         //button[text()='Đóng']
${title_chinh_sua_giao_dien_pb}                        //p[text()='Chỉnh sửa giao diện']
${title_cai_dat_trang_pb}                              //p[text()='Cài đặt trang']
${title_cai_dat_chung_pb}                              //p[text()='Cài đặt chung']
${button_dat_lam_giao_dien_chinh}                      (//button[text()='Đặt làm giao diện chính'])[1]
${popup_dat_lam_giao_dien_chinh}                       //p[text()='Giao diện này sẽ thay thế giao diện hiện tại của cửa hàng. Hãy kiểm tra trước khi áp dụng!']
${button_xac_nhan}                                     //button[text()='Xác nhận']
${button_dang_la_gd_chinh_disabled}                    //button[text()='Đang là giao diện chính' and @disabled]

*** Keywords ***
Tìm theo tên và thêm giao diện trong kho giao diện và kho lưu trữ
    [Arguments]    ${theme_name}
    Click menu kho giao diện
    FOR    ${i}    IN RANGE    10
        ${n}    evaluate    ${i} + 1
        wait element and click     //div[@role="tablist"]/button[${n}]
        ${check}    run keyword and return status    scroll element into view    //p[text()='${theme_name}']
        run keyword if    ${check}    wait element and click    //p[text()='${theme_name}']/../../../../following-sibling::div//button[text()='Thêm']
        run keyword if    ${check}    wait until element is visible    ${toast_them_giao_dien_thanh_cong}
        exit for loop if    ${check}
    END

Kiểm tra danh sách trống hiển thị đúng text note như design
    page should contain element    ${text_hien_thi_khi_danh_sach_trong}

Count và return số theme trong kho lưu trữ giao diện
    page should contain element    ${list_draft_theme}
    ${count}    get element count    ${list_draft_theme}
    [Return]    ${count}

Xóa tất cả theme đang có trong kho lưu trữ giao diện
    ${check}    run keyword and return status    page should contain element    ${text_hien_thi_khi_danh_sach_trong}
    run keyword if    ${check}     Return From Keyword
    reload page
    wait until page finish loading
    ${count}    Count và return số theme trong kho lưu trữ giao diện
    FOR    ${i}    IN RANGE    ${count}
        Xóa theme đã được add trong kho lưu trữ giao diện
    END

Xóa theme đã được add trong kho lưu trữ giao diện
    [Arguments]    ${theme_name}=null
    run keyword if    '${theme_name}'!='null'    wait element and click    //div[@id="list-draft-theme"]//p[text()='${theme_name}']/../../following-sibling::div/div/button[1]
    run keyword if    '${theme_name}'=='null'    wait element and click    ${button_..._cua_theme_dau_tien}
    wait element and click    ${button_xoa_trong_button_...}
    wait until element is visible    ${popup_xoa_giao_dien}
    Wait Until Keyword Succeeds    10x    1s    wait element and click    ${button_xoa_giao_dien}
    wait until element is visible    ${toast_xoa_giao_dien_thanh_cong}
    wait until page does not contain element    ${toast_xoa_giao_dien_thanh_cong}

Click button xóa giao diện đầu tiên trong kho lưu trữ giao diện để hiển thị popup xóa (kiểm tra Click Xóa - Click Hủy - Click X)
    wait element and click    ${button_..._cua_theme_dau_tien}
    wait element and click    ${button_xoa_trong_button_...}
    wait until element is visible    ${popup_xoa_giao_dien}
    wait element and click    ${button_huy_tren_popup}
    page should not contain element    ${popup_xoa_giao_dien}

    wait element and click    ${button_..._cua_theme_dau_tien}
    wait element and click    ${button_xoa_trong_button_...}
    wait until element is visible    ${popup_xoa_giao_dien}
    wait element and click    ${button_X}
    page should not contain element    ${popup_xoa_giao_dien}

    wait element and click    ${button_..._cua_theme_dau_tien}
    wait element and click    ${button_xoa_trong_button_...}
    wait until element is visible    ${popup_xoa_giao_dien}
    wait element and click    ${button_xoa_giao_dien}
    page should contain element    ${toast_xoa_giao_dien_thanh_cong}
    wait until page does not contain element    ${toast_xoa_giao_dien_thanh_cong}

Add tối đa 3 theme vào kho lưu trữ giao diện
    FOR    ${i}    IN RANGE    3
        Click menu kho giao diện
        ${resp}    Get thông tin themes trong kho lưu trữ giao diện page builder
        ${count_theme}    get value from json    ${resp.json()}    $..theme_name
        ${length}    get length    ${count_theme}
        exit for loop if    '${length}' == '3'
        wait element and click    ${button_them_tren_theme_mau_trong_kho_giao_dien}
    END

Kiểm tra không add được nhiều hơn 3 themes vào kho lưu trữ giao diện
    Click menu kho giao diện
    wait element and click         ${button_them_tren_theme_mau_trong_kho_giao_dien}
    page should contain element    ${popup_chi_them_toi_da_3_giao_dien}

Đóng popup cảnh báo chỉ có thể thêm tối đa 3 giao diện
    wait element and click      ${button_close_popup_chi_them_toi_da_3_giao_dien}
    wait until page does not contain element    ${popup_chi_them_toi_da_3_giao_dien}

Add theme vào kho lưu trữ giao diện và kiểm tra điều hướng sang block Kho lưu trữ giao diện
    [Arguments]    ${theme_name}
    Click menu kho giao diện
    Tìm theo tên và thêm giao diện trong kho giao diện và kho lưu trữ    ${theme_name}
#    wait element and click    //p[text()='${theme_name}']/../../../../following-sibling::div//button[text()='Thêm']
    wait until element is visible    ${toast_them_giao_dien_thanh_cong}
    set test variable    ${theme_name}    ${theme_name}
    wait until page contains element    ${button_chinh_sua_giao_dien}    #kiểm tra tự động điều hướng chuyển sang màn chỉnh sửa giao diện sau khi add theme

Click button thêm theo tên theme trong block Giao diện mới nhất và scroll tự động lên block “Kho lưu trữ giao diện”
    [Arguments]    ${locator}    ${theme_name}=null
    ${y1}    get Vertical position    ${locator}
    run keyword if    '${theme_name}'=='null'    wait element and click    (//div[@id="list-draft-theme"]/following-sibling::div//button[text()='Thêm'])[1]
    run keyword if    '${theme_name}'!='null'    wait element and click    //p[text()='${theme_name}']/../following-sibling::div//button[text()='Thêm']
    wait until element is visible    ${toast_them_giao_dien_thanh_cong}
    ${y2}    get Vertical position    ${locator}
    should not be equal    ${y1}    ${y2}

Get tên theme vừa add vào kho lưu trữ giao diện
    ${theme_name}    wait element and get text    ${xpath_theme_add_lastest}
    set test variable    ${theme_name}    ${theme_name}
    [Return]    ${xpath_theme_add_lastest}

Kiểm tra sau khi add theme thì btn Thêm chuyển thành Đã thêm và disable btn (block giao diện mới nhất)
    [Arguments]    ${theme_name}
    scroll down on page
    page should contain element    //*[text()='Giao diện mới nhất']/../following-sibling::div//p[text()='${theme_name}']/../following-sibling::div//button[text()='Đã thêm' and @disabled]

Kiểm tra sau khi add theme thì btn Thêm chuyển thành Đã thêm và disable btn (màn Kho giao diện)
    [Arguments]    ${theme_name}
    Click menu kho giao diện
    page should not contain element    //p[text()='${theme_name}']/../../../../following-sibling::div//button[text()='Thêm']
    page should contain element    //p[text()='${theme_name}']/../../../../following-sibling::div//button[text()='Đã thêm' and @disabled]

Kiểm tra sau khi add theme thì btn Thêm chuyển thành Đã thêm giao diện và disable btn (màn Chi tiết giao diện)
    [Arguments]    ${theme_name}
    wait until page contains element    //p[text()='${theme_name}']/following-sibling::div//button[text()='Đã thêm giao diện' and @disabled]

Kiểm tra đúng theme được add vào kho lưu trữ giao diện
    [Arguments]    ${theme_name}
    page should contain element    //p[text()='Kho lưu trữ giao diện']/../following-sibling::div//p[text()='${theme_name}']

Kiểm tra theme được add mới nhất lên trên
    [Arguments]    ${theme_name_add_lastest}
    Click menu chỉnh sửa giao diện
    page should contain element    (//p[text()='Kho lưu trữ giao diện']/../following-sibling::div/div)[1]//p[text()='${theme_name_add_lastest}']

Click vào xem chi tiết theme đầu tiên có btn Thêm enable
    wait element and click    ${theme_dau_tien_co_btn_them_enable}

Click button thêm giao diện trong màn chi tiết giao diện và kiểm tra điều hướng sang block Kho lưu trữ giao diện
    wait element and click    ${button_them_giao_dien}
    wait until element is visible    ${toast_them_giao_dien_thanh_cong}
    wait until page contains element    ${button_chinh_sua_giao_dien}    #kiểm tra tự động điều hướng chuyển sang màn chỉnh sửa giao diện sau khi add theme

Click xem chi tiết theme trong kho giao diện
    [Arguments]    ${theme_name}
    wait element and click    //p[text()='${theme_name}']

Click button thêm giao diện trong màn xem thử giao diện và kiểm tra xuất hiện popup Thêm giao diện mới thành công
    wait element and click    ${button_them_giao_dien}      30s
    wait until element is visible    ${toast_them_giao_dien_thanh_cong}
    wait until page contains element    ${title_popup_them_giao_dien_moi_thanh_cong}    #kiểm tra xuất hiện popup Thêm giao diện mới thành công

Click button chỉnh sửa ngay trên popup "Thêm giao diện mới thành công"
    wait element and click    ${button_chinh_sua_ngay}

Kiểm tra mở newtab sang Page Builder
    wait until page contains element        ${title_chinh_sua_giao_dien_pb}
    wait until page contains element        ${title_cai_dat_trang_pb}
    wait until page contains element        ${title_cai_dat_chung_pb}

Click button Đóng để close popup "Thêm giao diện mới thành công"
    wait element and click    ${button_dong}
    page should not contain element    ${title_popup_them_giao_dien_moi_thanh_cong}

Đặt làm giao diện chính
    wait until page finish loading
    click element using js    ${button_dat_lam_giao_dien_chinh}
    Kiểm tra popup xác nhận hiển thị đúng nội dung
    wait element and click    ${button_xac_nhan}
    wait until element is visible    ${toast_ap_dung_giao_dien_chinh_thanh_cong}

Click button đặt làm giao diện chính
    wait element and click    ${button_dat_lam_giao_dien_chinh}

Click button chỉnh sửa theo tên giao diện
    [Arguments]    ${theme_name}
    wait element and click    //p[text()='${theme_name}']/../../following-sibling::div//button[text()='Chỉnh sửa']

Kiểm tra giao diện đang sử dụng theo tên giao diện
    [Arguments]    ${theme_name}
    wait until page contains element    //p[text()='Giao diện đang sử dụng:']/following-sibling::p[text()='${theme_name}']

Kiểm tra popup xác nhận hiển thị đúng nội dung
    wait until page contains element     ${popup_dat_lam_giao_dien_chinh}

Kiểm tra Với block “kho lưu trữ giao diện”: Hoán đổi vị trí của theme phụ & theme chính. (Đầu danh sách)
    [Arguments]   ${theme_hien_tai_lam_theme_chinh}     ${theme_xuong_lam_theme_phu}
    Kiểm tra giao diện đang sử dụng theo tên giao diện    ${theme_hien_tai_lam_theme_chinh}
    ${theme_phu_1}    wait element and get text    ${xpath_theme_add_lastest}
    should be equal    ${theme_phu_1}    ${theme_xuong_lam_theme_phu}

Kiểm tra Với màn Page Builder | Chỉnh sửa giao diện: Button CTA đổi thành “Áp dụng”
    reload page
    wait until page finish loading
    wait until page contains element    ${button_ap_dung}

Kiểm tra Với màn “Xem trước”: Button CTA đổi thành “Đang là giao diện chính” & disable
    wait until page contains element    ${button_dang_la_gd_chinh_disabled}

Kiểm tra button Hủy trên popup đặt làm GD chính, Hủy thành công thao tác đặt làm GD chính và GD phụ ko trở thành GD chính
    wait element and click    ${button_huy_tren_popup}
    page should not contain element    ${popup_dat_lam_giao_dien_chinh}

Tìm theo tên và click xem thử giao diện trong menu Kho giao diện
    [Arguments]    ${theme_name}
    Click menu kho giao diện
    FOR    ${i}    IN RANGE    6
        ${n}    evaluate    ${i} + 1
        wait element and click     //div[@role="tablist"]/button[${n}]
        ${check}    run keyword and return status    scroll element into view    //p[text()='${theme_name}']
        run keyword if    ${check}    wait element and click    //p[text()='${theme_name}']/../../../../following-sibling::div//button[@btntype='outlined']
        exit for loop if    ${check}
    END

Kiểm tra đang ở màn xem thử theme
    wait until page finish loading
    wait until page contains element    ${button_them_giao_dien}
    wait until page contains element    ${iframe_pb_preview}
