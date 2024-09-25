*** Settings ***
Resource    ../../Common/Lib/import.robot
Resource    ../../Api/import_api.robot

*** Variables ***
${button_trang_chu}                         //*[text()='Trang chủ']
${textbox_mo_ta_lien_ket}                   //*[@name='shopInfo.shared_description']
${button_thay_anh}                          //*[text()='Thay ảnh']
${button_luu_thay_doi_seo}                  //*[text()='Lưu thay đổi']
${toast_luu_thay_doi_thanh_cong_seo}        //p[text()='Lưu thay đổi thành công']
${title_toi_uu_hoa_tim_kiem}                //p[text()='Tối ưu hóa tìm kiếm (SEO)']
${title_gioi_thieu_seo}                     //p[text()='Tối ưu hóa trang web này cho các công cụ tìm kiếm để nhiều người có thể tìm thấy bạn trên mạng hơn']
${title_thiet_lap_seo_theo_trang_web}       //p[text()='Thiết lập SEO theo trang website']
${input_textbox_tieu_de_lien_ket}           //input[@placeholder="Nhập tiêu đề liên kết"]
*** Keywords ***
Click button trang chủ thiết lập SEO
    wait element and click    ${button_trang_chu}
    wait until element is visible    ${textbox_mo_ta_lien_ket}

Click textbox mô tả liên kết
    wait element and click    ${textbox_mo_ta_lien_ket}

Click button thay ảnh
    wait element and click    ${button_thay_anh}

Click button lưu thay đổi seo
    wait element and click    ${button_luu_thay_doi_seo}
    page should contain element    ${toast_luu_thay_doi_thanh_cong_seo}

Sửa mô tả liên kết seo và ấn lưu chỉnh sửa
    [Arguments]    ${text_mo_ta_lien_ket}=random
    ${random}     generate random string     10     [LETTERS][NUMBERS]
    ${text_mo_ta_lien_ket}     set variable if        '${text_mo_ta_lien_ket}'=='random'    ${random}       ${text_mo_ta_lien_ket}
    set test variable       ${text_mo_ta_lien_ket}     ${text_mo_ta_lien_ket}
    page should contain element      ${textbox_mo_ta_lien_ket}
    Press Keys      ${textbox_mo_ta_lien_ket}      CTRL+a
    sleep    1s
    press keys    None    BACKSPACE
    input text      ${textbox_mo_ta_lien_ket}    ${text_mo_ta_lien_ket}
    Click button lưu thay đổi seo

Check hiển thị đúng UI màn tối ưu SEO
    page should contain element     ${title_toi_uu_hoa_tim_kiem}
    page should contain element     ${title_gioi_thieu_seo}
    page should contain element     ${title_thiet_lap_seo_theo_trang_web}
    page should contain element     ${button_trang_chu}

Check hiển thị đúng UI màn thiết lập SEO
    page should contain element    ${button_thay_anh}
    page should contain element    ${input_textbox_tieu_de_lien_ket}
    page should contain element    ${textbox_mo_ta_lien_ket}
    page should contain element    ${button_luu_thay_doi_seo}

Sửa mô tả liên kết seo
    [Arguments]    ${text_mo_ta_lien_ket}=random
    ${random}     generate random string     10     [LETTERS][NUMBERS]
    ${text_mo_ta_lien_ket}     set variable if        '${text_mo_ta_lien_ket}'=='random'    ${random}       ${text_mo_ta_lien_ket}
    ${text_mo_ta_lien_ket}    catenate    mô tả SEO ${text_mo_ta_lien_ket}
    Press Keys      ${textbox_mo_ta_lien_ket}      CTRL+a
    sleep    1s
    press keys    None    BACKSPACE
    input text      ${textbox_mo_ta_lien_ket}    ${text_mo_ta_lien_ket}
    set test variable       ${text_mo_ta_lien_ket}     ${text_mo_ta_lien_ket}

Sửa tiêu đề liên kết seo
    [Arguments]    ${text_tieu_de_lien_ket}=random
    ${random}     generate random string     10     [LETTERS][NUMBERS]
    ${text_tieu_de_lien_ket}     set variable if        '${text_tieu_de_lien_ket}'=='random'    ${random}       ${text_tieu_de_lien_ket}
    ${text_tieu_de_lien_ket}    catenate    tiêu đề SEO ${text_tieu_de_lien_ket}
    Press Keys      ${input_textbox_tieu_de_lien_ket}      CTRL+a
    sleep    1s
    press keys    None    BACKSPACE
    input text      ${input_textbox_tieu_de_lien_ket}    ${text_tieu_de_lien_ket}
    set test variable       ${text_tieu_de_lien_ket}     ${text_tieu_de_lien_ket}

Kiểm tra tiêu đề liên kết seo thay đổi theo ở 3 vị trí demo trong phần thiết lập seo
    [Arguments]     ${text_tieu_de_lien_ket}
    ${count}    get element count    //p[text()='${text_tieu_de_lien_ket}']
    should be equal as numbers    ${count}    3

Kiểm tra mô tả liên kết seo thay đổi theo ở 2 vị trí demo trong phần thiết lập seo
    [Arguments]     ${text_mo_ta_lien_ket}
    ${count}    get element count    //p[text()='${text_mo_ta_lien_ket}']
    should be equal as numbers    ${count}    2









