*** Settings ***
Resource    ../../../Common/Lib/import.robot
Resource    ../../../Api/Fnb/api_access_fnb.robot
Resource    ../../../Api/Fnb/api_thong_tin_cua_hang_fnb.robot

*** Variables ***
${fnb_textbox_ten_cua_hang}             //*[@placeholder='Nhập tên cửa hàng của bạn']
${fnb_textbox_ten_chi_nhanh}            //*[@placeholder='Nhập tên chi nhánh']
${fnb_textbox_so_dien_thoai}            //*[@placeholder='Nhập số điện thoại']
${fnb_textbox_dia_chi_cua_hang}         //*[@placeholder='Nhập địa chỉ cửa hàng']
${fnb_button_luu_thay_doi_enable}       //*[text()='Lưu thay đổi'and@tabindex="0"]
${fnb_toast_luu_thay_doi_thanh_cong}    //*[text()='Lưu thay đổi thành công']
${text_thay_doi_lan_cuoi}               //*[contains(text(),'Thay đổi lần cuối ')]

*** Keywords ***
Nhập thông tin tên cửa hàng
    [Arguments]    ${ten_cua_hang}=random
    ${random}     generate random string     10     [LETTERS][NUMBERS]
    ${ten_cua_hang}     set variable if        '${ten_cua_hang}'=='random'    ${random}       ${ten_cua_hang}
    ${ten_cua_hang}    run keyword if    '${ten_cua_hang}'=='${random}'    catenate    quankvweb_${random}
    Press Keys      ${fnb_textbox_ten_cua_hang}      CTRL+a
    sleep    1s
    press keys    None    BACKSPACE
    wait element and input text    ${fnb_textbox_ten_cua_hang}    ${ten_cua_hang}
    set test variable    ${ten_cua_hang}    ${ten_cua_hang}

Nhập thông tin tên chi nhánh
    [Arguments]    ${ten_chi_nhanh}=random
    ${random}     generate random string     10     [LETTERS][NUMBERS]
    ${ten_chi_nhanh}     set variable if        '${ten_chi_nhanh}'=='random'    ${random}       ${ten_chi_nhanh}
    ${ten_chi_nhanh}    run keyword if    '${ten_chi_nhanh}'=='${random}'    catenate    chi nhánh ${random}
    Press Keys      ${fnb_textbox_ten_chi_nhanh}      CTRL+a
    sleep    1s
    press keys    None    BACKSPACE
    wait element and input text    ${fnb_textbox_ten_chi_nhanh}    ${ten_chi_nhanh}
    set test variable    ${ten_chi_nhanh}    ${ten_chi_nhanh}

Nhập thông tin số điện thoại
    [Arguments]    ${so_dien_thoai}=random
    ${random}     generate random string     7     [NUMBERS]
    ${so_dien_thoai}     set variable if        '${so_dien_thoai}'=='random'    ${random}       ${so_dien_thoai}
    ${so_dien_thoai}    run keyword if    '${so_dien_thoai}'=='${random}'    catenate    098${random}
    Press Keys      ${fnb_textbox_so_dien_thoai}      CTRL+a
    sleep    1s
    press keys    None    BACKSPACE
    wait element and input text    ${fnb_textbox_so_dien_thoai}    ${so_dien_thoai}
    set test variable    ${so_dien_thoai}    ${so_dien_thoai}

Nhập thông tin địa chỉ cửa hàng
    [Arguments]    ${dia_chi_cua_hang}=random
    ${random}     generate random string     10     [LETTERS][NUMBERS]
    ${dia_chi_cua_hang}     set variable if        '${dia_chi_cua_hang}'=='random'    ${random}       ${dia_chi_cua_hang}
    Press Keys      ${fnb_textbox_dia_chi_cua_hang}      CTRL+a
    sleep    1s
    press keys    None    BACKSPACE
    wait element and input text    ${fnb_textbox_dia_chi_cua_hang}    ${dia_chi_cua_hang}
    click element    ${fnb_textbox_dia_chi_cua_hang}
    press keys    None    SPACE
    set test variable    ${dia_chi_cua_hang}    ${dia_chi_cua_hang}

Chờ button lưu thay đổi enable và click lưu thay đổi
    wait element and click    ${fnb_button_luu_thay_doi_enable}
    wait until page contains element    ${fnb_toast_luu_thay_doi_thanh_cong}

Thay đổi thông tin liên hệ
    [Arguments]    ${ten_cua_hang}=random   ${ten_chi_nhanh}=random     ${so_dien_thoai}=random     ${dia_chi_cua_hang}=random
    Nhập thông tin tên cửa hàng    ${ten_cua_hang}
    Nhập thông tin tên chi nhánh    ${ten_chi_nhanh}
    Nhập thông tin số điện thoại    ${so_dien_thoai}
    Nhập thông tin địa chỉ cửa hàng     ${dia_chi_cua_hang}
    Chờ button lưu thay đổi enable và click lưu thay đổi

Get thông tin cửa hàng FnB và kiểm tra các thông tin đã được thay dổi đúng
    [Arguments]    ${ten_cua_hang}    ${ten_chi_nhanh}     ${so_dien_thoai}     ${dia_chi_cua_hang}
    ${resp}    Get thông tin cửa hàng trên theme FnB
    ${name}    get value from json    ${resp.json()}    $..data.merchant.name
    ${name}    set variable    ${name}[0]
    should be equal    ${name}    ${ten_cua_hang}
    ${branch_name}    get value from json    ${resp.json()}    $..data.branch.name
    ${branch_name}    set variable    ${branch_name}[0]
    should be equal    ${branch_name}    ${ten_chi_nhanh}
    ${branch_phone}     get value from json    ${resp.json()}    $..data.branch.phone
    ${branch_phone}    set variable    ${branch_phone}[0]
    should be equal    ${branch_phone}    ${so_dien_thoai}
    ${branch_address}     get value from json    ${resp.json()}    $..data.branch.address
    ${branch_address}    set variable    ${branch_address}[0]
    should be equal    ${branch_address}    ${dia_chi_cua_hang}

Kiểm tra hiển thị text thay đổi lần cuối
    page should contain element     ${text_thay_doi_lan_cuoi}

Thay đổi tên cửa hàng và kiểm tra lưu thay đổi thành công
    Nhập thông tin tên cửa hàng
    Chờ button lưu thay đổi enable và click lưu thay đổi

Kiểm tra lưu lại thời gian lần cuối thay đổi thông tin cửa hàng
    ${time}    get text     ${text_thay_doi_lan_cuoi}
    ${current_date}    get current date    result_format=%d/%m/%Y
    should contain    ${time}    ${current_date}



