*** Settings ***
Resource    ../../../Common/Lib/import.robot
Resource    ../../../Api/Fnb/api_access_fnb.robot
Resource    ../../../Api/Fnb/api_thong_tin_cua_hang_fnb.robot

*** Variables ***
${textbox_chinh_sua_lien_ket}                   //*[@placeholder='Nhập nội dung chỉnh sửa liên kết']
${btn_luu_thay_doi_thiet_lap_ten_mien}          //*[text()='Lưu thay đổi']
${text_vui_long_nhap_duong_dan}                 //*[text()='Vui lòng nhập đường dẫn']
${text_error_ky_tu_dac_biet}                    //*[text()='Đường dẫn không chứa dấu và ký tự đặc biệt, không viết hoa']
${button_dong_y_thay_doi_lien_ket}              //*[text()='Đồng ý']
${button_khong_thay_doi_lien_ket}               //*[text()='Không']
${toast_luu_thay_doi_thanh_cong}                //*[text()='Lưu thay đổi thành công']
${button_sao_chep_lien_ket}                     //*[text()='Sao chép liên kết']
${toast_sao_chep_thanh_cong}                    //*[text()='Sao chép thành công']
${button_xem_website}                           //*[text()='Xem website']
${button_don_hang_tren_website}                 (//*[text()='Đơn hàng'])[last()]
${text_khong_tim_thay_trang}                    //*[text()='Không tìm thấy trang']

*** Keywords ***
Kiểm tra đường dẫn mặc định theo đúng cầu trúc ban đầu (tên gian hàng _ retailerID_ branchID)
    ${value}    get value    ${textbox_chinh_sua_lien_ket}
    should be equal as strings    ${value}    ${RETAILER_NAME}-${retailer_id}-${BRANCH_ID}

Click button Lưu thay đổi thiết lập tên miền và kiểm tra lưu thành công
    wait element and click    ${btn_luu_thay_doi_thiet_lap_ten_mien}
    wait element and click    ${button_dong_y_thay_doi_lien_ket}
    page should contain element    ${toast_luu_thay_doi_thanh_cong}

Click button Lưu thay đổi thiết lập tên miền và click button "Không"
    wait element and click    ${btn_luu_thay_doi_thiet_lap_ten_mien}
    wait element and click    ${button_khong_thay_doi_lien_ket}

Check bỏ trống path báo validate
    Press Keys      ${textbox_chinh_sua_lien_ket}      CTRL+a
    press keys    None    BACKSPACE
    page should contain element    ${text_vui_long_nhap_duong_dan}

Check nhập ký tự đặc biệt báo validate
    Press Keys      ${textbox_chinh_sua_lien_ket}      CTRL+a
    press keys    None    BACKSPACE
    wait element and input text    ${textbox_chinh_sua_lien_ket}    !@#$%
    page should contain element    ${text_error_ky_tu_dac_biet}

Check cho phép nhập tên path bằng số
    Press Keys      ${textbox_chinh_sua_lien_ket}      CTRL+a
    press keys    None    BACKSPACE
    wait element and input text    ${textbox_chinh_sua_lien_ket}    54321
    Click button Lưu thay đổi thiết lập tên miền và kiểm tra lưu thành công

Check chỉ cho phép nhập path có ký tự "-" ở giữa các ký tự
    Press Keys      ${textbox_chinh_sua_lien_ket}      CTRL+a
    press keys    None    BACKSPACE
    wait element and input text    ${textbox_chinh_sua_lien_ket}    -
    page should contain element    ${text_error_ky_tu_dac_biet}
    Press Keys      ${textbox_chinh_sua_lien_ket}      CTRL+a
    press keys    None    BACKSPACE
    wait element and input text    ${textbox_chinh_sua_lien_ket}    -12345
    page should contain element    ${text_error_ky_tu_dac_biet}
    Press Keys      ${textbox_chinh_sua_lien_ket}      CTRL+a
    press keys    None    BACKSPACE
    wait element and input text    ${textbox_chinh_sua_lien_ket}    12345-
    page should contain element    ${text_error_ky_tu_dac_biet}
    Press Keys      ${textbox_chinh_sua_lien_ket}      CTRL+a
    press keys    None    BACKSPACE
    wait element and input text    ${textbox_chinh_sua_lien_ket}    12345-123
    Click button Lưu thay đổi thiết lập tên miền và kiểm tra lưu thành công

Sửa liên kết website bán hàng về đường dẫn mặc định
    Press Keys      ${textbox_chinh_sua_lien_ket}      CTRL+a
    press keys    None    BACKSPACE
    wait element and input text    ${textbox_chinh_sua_lien_ket}    ${RETAILER_NAME}-${retailer_id}-${BRANCH_ID}
    Click button Lưu thay đổi thiết lập tên miền và kiểm tra lưu thành công

Kiểm tra click button sao chép và hiển thị toast sao chép thành công
    wait element and click    ${button_sao_chep_lien_ket}
    wait element and click    ${toast_sao_chep_thanh_cong}

Click button xem website và kiểm tra hiển thị đúng website
    wait element and click    ${button_xem_website}
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    page should contain element    ${button_don_hang_tren_website}
#    @{window_titles}      get window titles
#    should be equal    ${window_titles}[1]      KiotVietWeb - Home

Nhập tên path mới vào textbox chỉnh sửa liên kết website bán hàng
    [Arguments]    ${ten_path}=random
    ${random}     generate random string     10     [NUMBERS]
    ${ten_path}     set variable if        '${ten_path}'=='random'    ${random}       ${ten_path}
    Press Keys      ${textbox_chinh_sua_lien_ket}      CTRL+a
    press keys    None    BACKSPACE
    wait element and input text    ${textbox_chinh_sua_lien_ket}    ${ten_path}
    set test variable    ${ten_path}    ${ten_path}

Kiểm tra tên path giữ nguyên như sau chỉnh sửa liên kết khi click button không đồng ý thay đổi liên kết
    [Arguments]    ${ten_path}
    ${value}    get value    ${textbox_chinh_sua_lien_ket}
    should be equal as strings    ${value}    ${ten_path}

Đi đến website sử dụng tên miền hiện tại đang liên kết và kiểm tra link đang hoạt động
    ${value}    get value    ${textbox_chinh_sua_lien_ket}
    go to    https://theme.kiotvietweb.vn/weborder/${value}
    @{window_titles}      get window titles
    switch window                       ${windows}[1]
    page should contain element    ${button_don_hang_tren_website}
    set test variable    ${value}    ${value}

Tạo biến thứ tự cho tên path
    [Documentation]    gán biến thứ tự cho tên path
    [Arguments]    ${ten_path}       ${number}
    set test variable    ${ten_path_${number}}      ${ten_path}

Kiểm tra link cũ không hoạt động sau khi thay đổi tên miền
    [Arguments]    ${ten_path}
    go to    https://theme.kiotvietweb.vn/weborder/${ten_path}
    page should contain element    ${text_khong_tim_thay_trang}

