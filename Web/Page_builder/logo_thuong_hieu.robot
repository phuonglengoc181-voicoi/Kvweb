*** Settings ***
Resource    ../../Common/Lib/import.robot
Resource    ../Retail/theme.robot
Resource    ../Retail/kvpos.robot
*** Variables ***
${button_pb_thuong_hieu_back}           //*[text()='Thương hiệu']/preceding-sibling::button
${button_back_chon_bo_cuc}              //*[text()='Chọn bố cục']/preceding-sibling::button
${button_thay_doi_bo_cuc_hien_thi}      //button[text()='Thay đổi']
${button_luu_nhap}                      //*[text()='Lưu nháp']/parent::button
${toggle_bat_tat_logo_thuong_hieu}      //input[contains(@class,"PrivateSwitchBase-input")]/following-sibling::span[1]
${popup_huy_chinh_sua}                  //*[text()='Hủy chỉnh sửa']
${button_dong}                          //button[text()='Đóng']
${button_xac_nhan_huy}                  //button[text()='Xác nhận hủy']
${checkbox_hien_thi_mo_ta_dich_vu}      //*[text()='Hiển thị mô tả dịch vụ']/preceding-sibling::span/input
${button_bat_noi_dung}                  //*[text()='Bật nội dung']
*** Keywords ***
Click button back logo thương hiệu
    wait element and click    ${button_pb_thuong_hieu_back}

Click button đóng trong popup hủy chỉnh sửa
    ${check}  run keyword and return status    page should contain element    ${popup_huy_chinh_sua}
    run keyword if    ${check}    wait element and click    ${button_dong}

Click button xác nhận hủy trong popup hủy chỉnh sửa
    ${check}  run keyword and return status    page should contain element    ${popup_huy_chinh_sua}
    run keyword if    ${check}    wait element and click    ${button_xac_nhan_huy}

Click button thay đổi bố cục hiển thị
    wait element and click    ${button_thay_doi_bo_cuc_hien_thi}

Click button lưu nháp
    wait element and click    ${button_luu_nhap}

Click Toggle bật/tắt logo thương hiệu
    wait element and click    ${toggle_bat_tat_logo_thuong_hieu}

Click checkbox hiển thị mô tả dịch vụ
    wait element and click    ${checkbox_hien_thi_mo_ta_dich_vu}

Kiểm tra toggle dịch vụ đang tắt và click button bật nội dung
    sleep    3s
    ${check}    run keyword and return status    page should contain element    ${button_bat_noi_dung}
    run keyword if    ${check}    wait element and click    ${button_bat_noi_dung}
    run keyword if   '${check}'=='False'    Click Toggle bật/tắt dịch vụ
    run keyword if   '${check}'=='False'    wait element and click    ${button_bat_noi_dung}
