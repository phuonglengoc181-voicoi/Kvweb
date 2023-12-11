*** Settings ***
Resource    ../../Common/Lib/import.robot
Resource    ../../Api/import_api.robot

*** Variables ***
${button_trang_chu}         //*[text()='Trang chủ']
${textbox_mo_ta_lien_ket}   //*[@name='shopInfo.shared_description']
${button_thay_anh}          //*[text()='Thay ảnh']
${button_luu_thay_doi_seo}  //*[text()='Lưu thay đổi']
${toast_luu_thay_doi_thanh_cong_seo}        //p[text()='Lưu thay đổi thành công']

*** Keywords ***
Click button trang chủ thiết lập SEO
    wait element and click    ${button_trang_chu}

Click textbox mô tả liên kết
    wait element and click    ${textbox_mo_ta_lien_ket}

Click button thay ảnh
    wait element and click    ${button_thay_anh}

Click button lưu thay đổi seo
    wait element and click    ${button_luu_thay_doi_seo}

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
    page should contain element    ${toast_luu_thay_doi_thanh_cong_seo}














