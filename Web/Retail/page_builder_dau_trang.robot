*** Settings ***
Resource    ../../Common/Lib/import.robot
Resource    theme.robot
Resource    kvpos.robot
*** Variables ***
${button_pb_header_back}                    //*[text()='Đầu trang']/preceding-sibling::button
${button_close_huy_chinh_sua}               //p[text()="Hủy chỉnh sửa"]/following-sibling::button
${button_xac_nhan_huy}                  //button[text()='Xác nhận hủy']
${button_thay_doi_bo_cuc_hien_thi}      //button[text()='Thay đổi']
${button_luu}                           //button[text()='Lưu']
${button_van_ban}                       //*[text()='Văn bản']
${button_hinh_anh}                       //*[text()='Hình ảnh']
*** Keywords ***
Click button header back
    wait element and click    ${button_pb_header_back}

Click button close hủy chỉnh sửa
    wait element and click    ${button_close_huy_chinh_sua}

Click button xác nhận hủy
    wait element and click    ${button_xac_nhan_huy}

Click button thay đổi bố cục hiển thị
    wait element and click    ${button_thay_doi_bo_cuc_hien_thi}

Click button lưu
    wait element and click    ${button_luu}

Click button văn bản
    wait element and click    ${button_van_ban}

Click button hình ảnh
    wait element and click    ${button_hinh_anh}

