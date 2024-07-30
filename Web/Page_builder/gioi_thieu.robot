*** Settings ***
Resource    ../../Common/Lib/import.robot
Resource    ../Retail/theme.robot
Resource    ../Retail/kvpos.robot
*** Variables ***
${button_bat_noi_dung}                          //button[text()='Bật nội dung']
${toggle_pb_gioi_thieu_display}                 //*[text()='Giới thiệu']/parent::div/following-sibling::span
${button_thay_doi_pb_gioi_thieu}                //button[text()='Thay đổi']
${bo_cuc_loai_1}                                //p[text()='Bố cục loại 1']
${bo_cuc_loai_2}                                //p[text()='Bố cục loại 2']
${bo_cuc_loai_3}                                //p[text()='Bố cục loại 3']
${bo_cuc_loai_4}                                //p[text()='Bố cục loại 4']
${bo_cuc_loai_5}                                //p[text()='Bố cục loại 5']
${dropdown_button_chon_mau_nen}                 //p[text()='Màu nền']/following-sibling::div//button
${button_chon_mau}                              //p[text()='Màu nền']/parent::div/following-sibling::div//button
${background_color}                             //div[@class="rcp-saturation"]
${mau_nen_pattern_gioi_thieu}                   //p[text()='Màu nền']/parent::div/following-sibling::div//button/parent::div/preceding-sibling::div
*** Keywords ***
Kiểm tra pattern giới thiệu đang bật thì click togger để tắt banner top
    ${check}    run keyword and return status    page should contain element    ${button_bat_noi_dung}
    run keyword if    '${check}'=='False'    Click toggle bật tắt pattern giới thiệu

Kiểm tra pattern giới thiệu đang tắt thì click togger để bật banner top
    ${check}    run keyword and return status    page should contain element    ${button_bat_noi_dung}
    run keyword if    '${check}'=='True'    Click toggle bật tắt pattern giới thiệu

Click button bật nội dung
    wait element and click    ${button_bat_noi_dung}

Click toggle bật tắt pattern giới thiệu
    wait element and click    ${toggle_pb_gioi_thieu_display}

Click button thay đổi bố cục hiển thị
    wait element and click    ${button_thay_doi_pb_gioi_thieu}

Chọn bố cục là pattern giới thiệu 1
    run keyword and ignore error    Click button thay đổi bố cục hiển thị
    wait element and click    ${bo_cuc_loai_1}

Chọn bố cục là pattern giới thiệu 2
    run keyword and ignore error    Click button thay đổi bố cục hiển thị
    wait element and click    ${bo_cuc_loai_2}

Chọn bố cục là pattern giới thiệu 3
    run keyword and ignore error    Click button thay đổi bố cục hiển thị
    wait element and click    ${bo_cuc_loai_3}

Chọn bố cục là pattern giới thiệu 4
    run keyword and ignore error    Click button thay đổi bố cục hiển thị
    wait element and click    ${bo_cuc_loai_4}

Chọn bố cục là pattern giới thiệu 5
    run keyword and ignore error    Click button thay đổi bố cục hiển thị
    wait element and click    ${bo_cuc_loai_5}

Đổi màu nền pattern giới thiệu
    ${value}    Get CSS Property Value      ${button_chon_mau}    visibility
    run keyword if    '${value}'=='hidden'    wait element and click    ${dropdown_button_chon_mau_nen}
    wait element and click    ${button_chon_mau}
    ${x}    Evaluate    random.sample(range(10, 30), 1)    random
    ${y}    Evaluate    random.sample(range(10, 30), 1)    random
    click element at coordinates    ${background_color}    ${x}[0]    ${y}[0]
    ${background_color_pb_gioi_thieu}    Get CSS Property Value       ${mau_nen_pattern_gioi_thieu}       background-color
    ${background_color_pb_gioi_thieu}    replace string    ${background_color_pb_gioi_thieu}    rgba     rgb
    ${background_color_pb_gioi_thieu}    replace string    ${background_color_pb_gioi_thieu}    , 1)     )
    Press Keys    None   ESC
    set test variable    ${background_color_pb_gioi_thieu}    ${background_color_pb_gioi_thieu}