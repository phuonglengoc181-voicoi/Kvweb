*** Settings ***
Resource    ../../Common/Lib/import.robot
Resource    ../../Web/Retail/theme.robot
Resource    page_builder.robot
*** Variables ***
${iframe_page_builder}                  //iframe[@id="frameEle"]
${menu_dau_trang}                       //*[text()='Đầu trang']
${mui_header_pattern_background}        //div[@id="header-pattern"]/div[1]
${mui_tieu_de_dich_vu}                  //*[text()='KHÁCH HÀNG VIP']
${mui_section_blogpost1_background}     ((//div[contains(@id,'section_blogpost1')])[1]//p)[1]/parent::div
${mui_section_border_bottom_blogpost1}  (//div[contains(@id,'section_blogpost1')]/div)[1]
${mau_sac_chu_de_dang_chon}             //div[contains(@class,'active selected') and contains(@style,'background-color')]

*** Keywords ***
Chọn màu sắc chủ đề trong page builder và kiểm tra theme thay đổi theo màu sắc vừa chọn
    [Arguments]    ${chon_mau_sac}      ${mau_rgb}
    Wait Element And Click    ${chon_mau_sac}
    Click button áp dụng trong page builder
    Mở website      ${website}    ${browser}
#    Kiểm tra màu sắc header trên theme giống với màu sắc chủ đề đã chọn    ${mau_rgb}
#    Kiểm tra màu sắc service trên theme giống với màu sắc chủ đề đã chọn    ${mau_rgb}
#    Kiểm tra màu sắc tiêu đề bài viết trên theme giống với màu sắc chủ đề đã chọn   ${mau_rgb}
    Kiểm tra màu sắc border bottom tiêu đề bài viết trên theme giống với màu sắc chủ đề đã chọn  ${mau_rgb}

Kiểm tra màu sắc header trên theme giống với màu sắc chủ đề đã chọn
    [Arguments]    ${mau_rgb}
    scroll element into view    ${mui_header_pattern_background}
    ${property_value}    Get CSS Property Value    ${mui_header_pattern_background}    background-color
    ${check}    run keyword and return status    should contain    ${property_value}    rgba
    ${property_value}    run keyword if    ${check}    remove string    ${property_value}    rgba    (    )
    ${mau_rgb}      run keyword if    ${check}    remove string    ${mau_rgb}    rgb    (    )
    should contain    ${property_value}    ${mau_rgb}

Kiểm tra màu sắc service trên theme giống với màu sắc chủ đề đã chọn
    [Arguments]    ${mau_rgb}
    scroll element into view    ${mui_tieu_de_dich_vu}
    ${property_value}    Get CSS Property Value    ${mui_tieu_de_dich_vu}   color
    ${check}    run keyword and return status    should contain    ${property_value}    rgba
    ${property_value}    run keyword if    ${check}    remove string    ${property_value}    rgba    (    )
    ${mau_rgb}      run keyword if    ${check}    remove string    ${mau_rgb}    rgb    (    )
    should contain    ${property_value}    ${mau_rgb}

Kiểm tra màu sắc tiêu đề bài viết trên theme giống với màu sắc chủ đề đã chọn
    [Arguments]    ${mau_rgb}
    scroll element into view    ${mui_section_blogpost1_background}
    ${property_value}    Get CSS Property Value    ${mui_section_blogpost1_background}   background-color
    ${check}    run keyword and return status    should contain    ${property_value}    rgba
    ${property_value}    run keyword if    ${check}    remove string    ${property_value}    rgba    (    )
    ${mau_rgb}      run keyword if    ${check}    remove string    ${mau_rgb}    rgb    (    )
    should contain    ${property_value}    ${mau_rgb}

Kiểm tra màu sắc border bottom tiêu đề bài viết trên theme giống với màu sắc chủ đề đã chọn
    [Arguments]    ${mau_rgb}
    scroll element into view     ${mui_section_border_bottom_blogpost1}
    ${property_value}    Get CSS Property Value    ${mui_section_border_bottom_blogpost1}   border-bottom
    ${check}    run keyword and return status    should contain    ${property_value}    rgba
    ${property_value_1}    run keyword if    ${check}    remove string    ${property_value}    rgba    (    )
    ${mau_rgb_1}      run keyword if    ${check}    remove string    ${mau_rgb}    rgb    (    )
    ${property_value}    run keyword if    '${property_value_1}'=!'None'    set variable    ${property_value_1}
    ${mau_rgb}    run keyword if    '${mau_rgb_1}'=!'None'    set variable    ${mau_rgb_1}
    should contain    ${property_value}    ${mau_rgb}

Lấy màu sắc chủ đề đang chọn
    ${background_color}    Get CSS Property Value    ${mau_sac_chu_de_dang_chon}        background-color
    set test variable    ${background_color}    ${background_color}
    [Return]    ${background_color}