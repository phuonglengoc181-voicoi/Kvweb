*** Settings ***
Resource    ../../Common/Lib/import.robot
Resource    ../Retail/theme.robot
Resource    ../Retail/kvpos.robot
Resource    ../../Api/api_merchants.robot

*** Variables ***
${mau_chu_de_dau_tien}                          //*[text()='Chọn màu sắc chủ đề:']/following-sibling::*[1]/div[1]
${button_xem_truoc}                             //button[text()='Xem trước']
${button_xuat_ban}                              //button[text()='Xuất bản']
${button_ap_dung}                               //button[text()='Áp dụng']
${button_tiep_tuc_chinh_sua}                    //button[text()='Tiếp tục chỉnh sửa']
${button_PC}                                    //button[text()='Áp dụng']/ancestor::div[3]/div[2]//button[1]
${button_mobile}                                //button[text()='Áp dụng']/ancestor::div[3]/div[2]//button[2]
${title_chinh_sua_giao_dien}                    //p[text()='Chỉnh sửa giao diện']
${popup_ap_dung_thanh_cong}                     //*[text()='Áp dụng thành công']
${button_close_popup_ap_dung_thanh_cong}        //*[text()='Áp dụng thành công']/parent::div/preceding-sibling::div/button
${menu_banner_top}                              //*[text()='Banner top']
${menu_dau_trang}                               //*[text()='Đầu trang']
${menu_banner_chinh}                            //*[text()='Banner chính']
${menu_dich_vu}                                 //*[text()='Dịch vụ']
${menu_nhom_hang_hoa}                           //*[text()='Nhóm hàng hóa']
${menu_hang_hoa}                                //*[text()='Hàng hóa']
${menu_gioi_thieu}                              //*[text()='Giới thiệu']
${menu_banner_phu}                              //*[text()='Banner phụ']
${menu_logo_thuong_hieu}                        //*[text()='Logo thương hiệu']
${menu_chan_trang}                              //*[text()='Chân trang']
${iframe_pb_preview}                            //iframe[@id='frameEle']
${button_xem_website}                           //button[text()='Xem Website']

*** Keywords ***
Đi đến page builder
    ${token}    remove string    ${bearertoken}    Bearer    ${SPACE}
    ${current_theme_id}    Get current theme id
    ${theme_code}    Get current theme code
    ${merchant_id}    Get merchant id
    ${branch_id_theme}    Get branch id theme
    Mở website    ${URL_ADMIN_MERCHANT}/preview-v2/${current_theme_id}?platform=${platform}&preview=false&id=${current_theme_id}&code_theme=${theme_code}&access_token=${token}&merchantId=${merchant_id}&branchId=${branch_id_theme}&is_sample=false    ${browser}
    FOR     ${i}    IN RANGE    ${retry}
        ${check}    run keyword and return status    wait until element is visible    ${menu_gioi_thieu}
        run keyword if    '${check}'=='False'    reload page
        exit for loop if    ${check}
    END

Click màu sắc chủ đề đầu tiên
    wait element and click    ${mau_chu_de_dau_tien}

Click button xem trước
    wait element and click    ${button_xem_truoc}

Click button xuất bản
    wait element and click    ${button_xuat_ban}

Click menu banner top
    wait element and click    ${menu_banner_top}

Click menu đầu trang
    wait element and click    ${menu_dau_trang}

Click menu banner chính
    wait element and click    ${menu_banner_chinh}

Click menu nhóm hàng hóa
    wait element and click    ${menu_nhom_hang_hoa}

Click menu hàng hóa
    wait element and click    ${menu_hang_hoa}

Click menu giới thiệu
    wait element and click    ${menu_gioi_thieu}

Click menu dịch vụ
    wait element and click    ${menu_dich_vu}
    sleep    2s

Click menu banner phụ
    wait element and click    ${menu_banner_phu}
    sleep    2s

Click menu logo thương hiệu
    wait element and click    ${menu_logo_thuong_hieu}
    sleep    2s

Click menu chân trang
    wait element and click    ${menu_chan_trang}

Click button áp dụng trong page builder
    sleep    0.5s
    click element using js    ${button_ap_dung}
    wait until page contains element    ${popup_ap_dung_thanh_cong}    15s

Click button xem website sau khi áp dụng thành công
    Wait Element And Click      ${button_xem_website}

Tắt popup áp dụng thành công
    Wait Element And Click      ${button_close_popup_ap_dung_thanh_cong}

Kiểm tra đang ở giao diện Page Builder
    page should contain element    ${title_chinh_sua_giao_dien}
    page should contain element    ${button_xem_truoc}
    page should contain element    ${button_ap_dung}

Kiểm tra tính năng xem trước có hoạt động
    page should contain element     ${button_tiep_tuc_chinh_sua}
    page should not contain element    ${title_chinh_sua_giao_dien}

Kiểm tra tính năng button preview page builder giao diện PC
    unselect frame
    wait element and click    ${button_PC}
    select frame    ${iframe_pb_preview}
    ${width_pc}    Get CSS Property Value      ${header_pattern}      width
    should contain    ${width_pc}    1566px

Kiểm tra tính năng button preview page builder giao diện Mobile
    unselect frame
    wait element and click    ${button_mobile}
    select frame    ${iframe_pb_preview}
    ${width_mobile}    Get CSS Property Value      ${header_pattern}      width
    should contain    ${width_mobile}    424px