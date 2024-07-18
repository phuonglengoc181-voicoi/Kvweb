*** Settings ***
Resource    ../../Common/Lib/import.robot
Resource    ../Retail/theme.robot
Resource    ../Retail/kvpos.robot
*** Variables ***
${button_pb_banner_chinh_back}                  //*[text()='Banner chính']/preceding-sibling::button
${button_back_chon_bo_cuc}                      //*[text()='Chọn bố cục']/preceding-sibling::button
${button_thay_doi_bo_cuc_hien_thi}              //button[text()='Thay đổi']
${banner_tong_hop_1}                            //*[text()='Banner tổng hợp 1']
${banner_tong_hop_2}                            //*[text()='Banner tổng hợp 2']
${banner_tong_hop_3}                            //*[text()='Banner tổng hợp 3']
${banner_1_hinh_anh}                            //*[text()='Banner 1 hình ảnh']
${button_chon_anh_banner_slide_1/6}             //*[text()='Banner slide 1/6']/parent::div/following-sibling::div//button[text()='Chọn ảnh']
${button_luu_nhap}                              //*[text()='Lưu nháp']/parent::button
${banner_tong_hop_1_checked}                    //*[text()='Banner tổng hợp 1']/parent::div/following-sibling::div//input[@checked]
${popup_huy_chinh_sua}                          //*[text()='Hủy chỉnh sửa']
${button_dong}                                  //button[text()='Đóng']
${button_xac_nhan_huy}                          //button[text()='Xác nhận hủy']
${dropdown_button_chon_mau_nen}                 //p[text()='Màu nền']/following-sibling::div//button
${button_chon_mau}                              //p[text()='Màu nền']/parent::div/following-sibling::div//button
${background_color}                             //div[@class="rcp-saturation"]
${con_tro_chon_mau_background}                  //div[@class='rcp-saturation-cursor']
${mau_nen_banner_chinh}                         //p[text()='Màu nền']/parent::div/following-sibling::div//button/parent::div/preceding-sibling::div
${input_textbox_nhap_duong_dan_anh_slide_1}     (//p[text()='Ảnh slide 1']/parent::div/following-sibling::div)[last()]//input
*** Keywords ***
Click button back banner chính
    wait element and click    ${button_pb_banner_chinh_back}

Click button thay đổi bố cục hiển thị
    wait element and click    ${button_thay_doi_bo_cuc_hien_thi}

Click button đóng trong popup hủy chỉnh sửa
    ${check}  run keyword and return status    page should contain element    ${popup_huy_chinh_sua}
    run keyword if    ${check}    wait element and click    ${button_dong}

Click button xác nhận hủy trong popup hủy chỉnh sửa
    ${check}  run keyword and return status    page should contain element    ${popup_huy_chinh_sua}
    run keyword if    ${check}    wait element and click    ${button_xac_nhan_huy}

Chọn bố cục hiển thị là banner tổng hợp 1
    run keyword and ignore error    Click button thay đổi bố cục hiển thị
    wait element and click    ${banner_tong_hop_1}

Chọn bố cục hiển thị là banner tổng hợp 2
    run keyword and ignore error    Click button thay đổi bố cục hiển thị
    wait element and click    ${banner_tong_hop_2}

Chọn bố cục hiển thị là banner tổng hợp 3
    run keyword and ignore error    Click button thay đổi bố cục hiển thị
    wait element and click    ${banner_tong_hop_3}

Chọn bố cục hiển thị là banner 1 hình ảnh
    run keyword and ignore error    Click button thay đổi bố cục hiển thị
    wait element and click    ${banner_1_hinh_anh}

Click button back chọn bố cục
    wait element and click    ${button_back_chon_bo_cuc}

Click button chọn ảnh banner slide 1/6
    wait element and click    ${button_chon_anh_banner_slide_1/6}

Chọn 1 bố cục khác với bố cục đang sử dụng
    ${check}    run keyword and return status     page should contain element      ${banner_tong_hop_1_checked}
    run keyword if    ${check}    wait element and click    ${banner_tong_hop_2}
    run keyword if    '${check}'=='False'    wait element and click    ${banner_tong_hop_1}

Click button lưu nháp
    wait element and click    ${button_luu_nhap}

Đổi màu nền banner chính
    ${value}    Get CSS Property Value      ${button_chon_mau}    visibility
    run keyword if    '${value}'=='hidden'    wait element and click    ${dropdown_button_chon_mau_nen}
    wait element and click    ${button_chon_mau}
    ${x}    Evaluate    random.sample(range(10, 30), 1)    random
    ${y}    Evaluate    random.sample(range(10, 30), 1)    random
    click element at coordinates    ${background_color}    ${x}[0]    ${y}[0]
    ${background_color_banner_chinh_pb}    Get CSS Property Value       ${mau_nen_banner_chinh}       background-color
    Press Keys    None   ESC
    set test variable    ${background_color_banner_chinh_pb}    ${background_color_banner_chinh_pb}

Nhập link đường dẫn ảnh slide 1 trong banner chính
    [Arguments]    ${link}=https://dantri.com.vn/
    Press Keys      ${input_textbox_nhap_duong_dan_anh_slide_1}      CTRL+a
    sleep    0.5s
    press keys    None    BACKSPACE
    wait element and input text     ${input_textbox_nhap_duong_dan_anh_slide_1}       ${link}