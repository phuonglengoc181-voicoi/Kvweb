*** Settings ***
Resource    ../../Common/Lib/import.robot
#Resource    ../Retail/theme.robot
#Resource    ../Retail/kvpos.robot
*** Variables ***
@{list_font_aria_label}                            Pacifico - Inter    Bungee - IBM Plex Sans    Gluten - Rubik    Alfa slab one - Nunito Sans    Cherry Bomb One - Mali    Coiny - Museomoderno
...    Chonburi - Philosopher    Mali - Grandstander    Inter - Inter    Gowun Batang - Gowun Batang    Noto Serif Japanese - Noto sans    Noto Sans Simplified Chinese - Inter
...    Josefin Sans - Raleway    Oswald - Inter    Tinos - Gowun Batang    Bad Script - IBM Plex Mono    Hurricane - Inclusive Sans
${xpath_list_color}                     //div[contains(@style,"background-color: rgb")]
${xpath_list_font}
${dropdown_list_font}                   //p[text()='Cài đặt chung']/following-sibling::div[2]//div[@aria-haspopup="listbox"]
${font_aria_label}                      //div[@data-testid="sentinelStart"]//following-sibling::div/ul
${xpath_header_color}                   (//div[@id="header-pattern"]/div)[1]
${ten_nhom_hang_dau_tien_tren_theme}    (//div[contains(@id,"productList")]//h2)[1]
*** Keywords ***
Chọn random 1 màu sắc trong cài đặt chung và lấy ra mã màu
    ${so_luong_mau_sac_chu_de}    get element count    ${xpath_list_color}
    ${i}    Evaluate    random.sample(range(1, ${so_luong_mau_sac_chu_de}), 1)    random
    ${i}    set variable    ${i}[0]
    wait element and click    (${xpath_list_color})[${i}]
    ${background_color}     Get CSS Property Value       (${xpath_list_color})[${i}]       background-color
    set test variable    ${background_color}    ${background_color}

Lấy random tên 1 font chữ
    ${length}    get length    ${list_font_aria_label}
    ${length}    evaluate    ${length}-1
    ${i}    Evaluate    random.sample(range(0, ${length}), 1)    random
    ${i}    set variable    ${i}[0]
    ${font_name}    set variable    ${list_font_aria_label}[${i}]
    [Return]    ${font_name}

Chọn font chữ trong cài đặt chung và lấy ra tên font chữ
    [Arguments]    ${font}=random
    ${font_name}    run keyword if    '${font}'=='random'    Lấy random tên 1 font chữ    ELSE    Set Variable    ${font}
    wait element and click    ${dropdown_list_font}
    scroll element into view    //div[@data-testid="sentinelStart"]//following-sibling::div/ul/li/div[@aria-label="${font_name}"]
    wait element and click    //div[@data-testid="sentinelStart"]//following-sibling::div/ul/li/div[@aria-label="${font_name}"]
    set test variable    ${font_name}    ${font_name}

Kiểm tra màu sắc header trên theme giống với màu sắc chủ đề đã chọn
    [Arguments]    ${mau_rgb}
    ${property_value}    Get CSS Property Value    ${xpath_header_color}   background-color
    should contain    ${property_value}   ${mau_rgb}

Kiểm tra font chữ trên theme giống với font đã chọn
    [Arguments]    ${font_name}
    ${property_value}    Get CSS Property Value    ${ten_nhom_hang_dau_tien_tren_theme}    font-family
    ${property_value}    remove string    ${property_value}    !important;    "
    should contain    ${font_name}    ${property_value}
