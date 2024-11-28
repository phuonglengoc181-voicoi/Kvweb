*** Settings ***
Resource    ../../../Common/Lib/import.robot
Resource    ../../../Api/Fnb/api_access_fnb.robot
Resource    ../../../Api/Fnb/api_thong_tin_cua_hang_fnb.robot

*** Variables ***
${toggle_phi_van_chuyen_dong_gia_enable}                    //*[text()='Phí vận chuyển đồng giá']/following-sibling::span/span[contains(@class,'Mui-checked')]
${toggle_phi_van_chuyen_dong_gia}                           //*[text()='Phí vận chuyển đồng giá']/following-sibling::span
${btn_luu_thay_doi_thiet_lap_phi_van_chuyen}                //*[text()='Lưu thay đổi']
${btn_luu_thay_doi_thiet_lap_phi_van_chuyen_disable}        //*[text()='Lưu thay đổi' and contains(@class,'Mui-disable')]
${text_vui_long_nhap_phi_van_chuyen_lon_hon_0}              //*[text()='Vui lòng nhập phí vận chuyển lớn hơn 0.']
${textbox_nhap_so_tien_phi_van_chuyen}                      //*[@placeholder='Nhập số tiền']
${textbox_nhap_so_tien_phi_van_chuyen_disable}              //*[@placeholder='Nhập số tiền' and contains(@class,'Mui-disable')]
${toast_luu_thay_doi_thanh_cong}                            //*[text()='Lưu thay đổi thành công']

*** Keywords ***
Kiểm tra toggle phí vận chuyển đồng giá đang bật
    ${check}    run keyword and return status    page should contain element    ${toggle_phi_van_chuyen_dong_gia_enable}
    run keyword if    '${check}'=='False'       click element    ${toggle_phi_van_chuyen_dong_gia}
    run keyword and ignore error    Click button lưu thay đổi thiết lập phí vận chuyển

Kiểm tra toggle phí vận chuyển đồng giá đang tắt
    ${check}    run keyword and return status    page should contain element    ${toggle_phi_van_chuyen_dong_gia_enable}
    run keyword if    '${check}'=='True'       click element    ${toggle_phi_van_chuyen_dong_gia_enable}
    run keyword and ignore error    Click button lưu thay đổi thiết lập phí vận chuyển

Để trống phí vận chuyển và click lưu thay đổi
    Press Keys      ${textbox_nhap_so_tien_phi_van_chuyen}      CTRL+a
    press keys    None    BACKSPACE
    wait element and click    ${btn_luu_thay_doi_thiet_lap_phi_van_chuyen}

Click button lưu thay đổi thiết lập phí vận chuyển
    wait element and click    ${btn_luu_thay_doi_thiet_lap_phi_van_chuyen}
    page should contain element     ${toast_luu_thay_doi_thanh_cong}

Kiểm tra btn Lưu thay đổi disable và textbox số tiền báo 'Vui lòng nhập phí vận chuyển lớn hơn 0'
    page should contain element    ${btn_luu_thay_doi_thiet_lap_phi_van_chuyen_disable}
    page should contain element    ${text_vui_long_nhap_phi_van_chuyen_lon_hon_0}

Check nhập tiền là số >0 và <13 ký tự
    [Arguments]    ${so_tien}=random
    Press Keys      ${textbox_nhap_so_tien_phi_van_chuyen}      CTRL+a
    press keys    None    BACKSPACE
    ${random}     generate random string     5     [NUMBERS]
    ${so_tien}     set variable if        '${so_tien}'=='random'    ${random}       ${so_tien}
    ${so_tien}     run keyword if        '${so_tien}'=='${random}'     catenate    1${so_tien}
    wait element and input text    ${textbox_nhap_so_tien_phi_van_chuyen}    ${so_tien}
    set test variable    ${so_tien}    ${so_tien}

Kiểm tra lưu thay đổi thành công
    wait until page contains element    ${toast_luu_thay_doi_thanh_cong}

Xóa số tiền, tắt toggle phí vận chuyển đồng giá và click Lưu thay đổi
    run keyword and ignore error    Press Keys      ${textbox_nhap_so_tien_phi_van_chuyen}      CTRL+a
    run keyword and ignore error    press keys    None    BACKSPACE
    Kiểm tra toggle phí vận chuyển đồng giá đang tắt
    run keyword and ignore error    Click button lưu thay đổi thiết lập phí vận chuyển

Kiểm tra số tiền ngăn cách phần nghìn bằng dấu ,
    ${money}    get value    ${textbox_nhap_so_tien_phi_van_chuyen}
    should contain    ${money}    ,

Kiểm tra nhập số tiền <0 và hiển thị thông báo Vui lòng nhập phí vận chuyển lớn hơn 0
    Press Keys      ${textbox_nhap_so_tien_phi_van_chuyen}      CTRL+a
    press keys    None    BACKSPACE
    wait element and input text    ${textbox_nhap_so_tien_phi_van_chuyen}    -1
    page should contain element    ${text_vui_long_nhap_phi_van_chuyen_lon_hon_0}

Check không cho nhập số tiền tới kí tự thứ 15
    [Arguments]    ${so_tien}=random
    Press Keys      ${textbox_nhap_so_tien_phi_van_chuyen}      CTRL+a
    press keys    None    BACKSPACE
    ${random}     generate random string     15     [NUMBERS]
    ${so_tien}     set variable if        '${so_tien}'=='random'    ${random}       ${so_tien}
    ${so_tien}     run keyword if        '${so_tien}'=='${random}'     catenate    1${so_tien}
    wait element and input text    ${textbox_nhap_so_tien_phi_van_chuyen}    ${so_tien}
    ${value}    get value       ${textbox_nhap_so_tien_phi_van_chuyen}
    ${value}    remove string    ${value}    .
    ${length}    get length     ${value}
    should be equal as strings    ${length}    14

Check nhập số 0000.XXX sẽ Format về XXX
    [Arguments]    ${so_tien}=random
    Press Keys      ${textbox_nhap_so_tien_phi_van_chuyen}      CTRL+a
    press keys    None    BACKSPACE
    ${random}     generate random string     2     [NUMBERS]
    ${so_tien}     set variable if        '${so_tien}'=='random'    ${random}       ${so_tien}
    ${so_tien}     run keyword if        '${so_tien}'=='${random}'     catenate    1${so_tien}
    ${so_tien_them_000}     catenate    000${so_tien}
    wait element and input text    ${textbox_nhap_so_tien_phi_van_chuyen}    ${so_tien_them_000}
    Click button lưu thay đổi thiết lập phí vận chuyển
    Kiểm tra lưu thay đổi thành công
    ${value}    get value       ${textbox_nhap_so_tien_phi_van_chuyen}
    ${value}    remove string    ${value}    .
    should be equal as strings    ${value}    ${so_tien}

Check không cho nhập chữ, kí tự đặc biệt, thẻ html
    Press Keys      ${textbox_nhap_so_tien_phi_van_chuyen}      CTRL+a
    press keys    None    BACKSPACE
    ${so_tien}    set variable    !@#$%^&*
    wait element and input text    ${textbox_nhap_so_tien_phi_van_chuyen}    ${so_tien}
    wait element and click    ${btn_luu_thay_doi_thiet_lap_phi_van_chuyen}
    Kiểm tra btn Lưu thay đổi disable và textbox số tiền báo 'Vui lòng nhập phí vận chuyển lớn hơn 0'

Kiểm tra số tiền disable và giữ nguyên giá trị update gần nhất
    [Arguments]    ${so_tien_update_gan_nhat}
    page should contain element    ${btn_luu_thay_doi_thiet_lap_phi_van_chuyen_disable}
    ${value}    get value    ${textbox_nhap_so_tien_phi_van_chuyen}
    ${value}    remove string    ${value}    .    ,
    should be equal as strings    ${value}      ${so_tien_update_gan_nhat}
