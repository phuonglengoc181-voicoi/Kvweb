*** Settings ***
Resource    ../../Common/Lib/import.robot
Resource    ../Retail/theme.robot
Resource    ../Retail/kvpos.robot
*** Variables ***
${button_pb_header_back}                    //*[text()='Đầu trang']/preceding-sibling::button
${button_close_huy_chinh_sua}               //p[text()="Hủy chỉnh sửa"]/following-sibling::button
${button_xac_nhan_huy}                      //button[text()='Xác nhận hủy']
${button_thay_doi_bo_cuc_hien_thi}          //button[text()='Thay đổi']
${button_luu_nhap}                          //*[text()='Lưu nháp']/parent::button
${button_van_ban}                           //*[text()='Văn bản']
${button_hinh_anh}                          //*[text()='Hình ảnh']
${option_dau_trang_kieu_1}                  //p[text()='Đầu trang kiểu 1']
${option_dau_trang_kieu_2}                  //p[text()='Đầu trang kiểu 2']
${option_dau_trang_kieu_3}                  //p[text()='Đầu trang kiểu 3']
${option_dau_trang_kieu_4}                  //p[text()='Đầu trang kiểu 4']

*** Keywords ***
Chọn bố cục hiển thị là đầu trang kiểu 1
    run keyword and ignore error    Click button thay đổi bố cục hiển thị
    wait element and click    ${option_dau_trang_kieu_1}

Chọn bố cục hiển thị là đầu trang kiểu 2
    run keyword and ignore error    Click button thay đổi bố cục hiển thị
    wait element and click    ${option_dau_trang_kieu_2}

Chọn bố cục hiển thị là đầu trang kiểu 3
    run keyword and ignore error    Click button thay đổi bố cục hiển thị
    wait element and click    ${option_dau_trang_kieu_3}

Chọn bố cục hiển thị là đầu trang kiểu 4
    run keyword and ignore error    Click button thay đổi bố cục hiển thị
    wait element and click    ${option_dau_trang_kieu_4}

Click button header back
    wait element and click    ${button_pb_header_back}

Click button close hủy chỉnh sửa
    wait element and click    ${button_close_huy_chinh_sua}

Click button xác nhận hủy
    wait element and click    ${button_xac_nhan_huy}

Click button thay đổi bố cục hiển thị
    wait element and click    ${button_thay_doi_bo_cuc_hien_thi}

Click button lưu
    wait element and click    ${button_luu_nhap}

Click button văn bản
    wait element and click    ${button_van_ban}

Click button hình ảnh
    wait element and click    ${button_hinh_anh}



