*** Settings ***
Resource    ../../Common/Lib/import.robot
Resource    ../Retail/theme.robot
Resource    ../Retail/kvpos.robot
Resource    ../../Api/api_merchants.robot
*** Variables ***
${ten_dang_nhap}        admin
${mat_khau}             123
${mau_chu_de_dau_tien}  //*[text()='Chọn màu sắc chủ đề:']/following-sibling::*[1]/div[1]
${button_xem_truoc}     //button[text()='Xem trước']
${button_xuat_ban}      //button[text()='Xuất bản']
${menu_banner_top}      //*[text()='Banner top']
${menu_dau_trang}       //*[text()='Đầu trang']
${menu_banner_chinh}    //*[text()='Banner chính']
${menu_dich_vu}         //*[text()='Dịch vụ']
${menu_nhom_hang_hoa}   //*[text()='Nhóm hàng hóa']
${menu_banner_phu}      //*[text()='Banner phụ']
${menu_logo_thuong_hieu}    //*[text()='Logo thương hiệu']
${menu_chan_trang}      //*[text()='Chân trang']
*** Keywords ***
#Đi đến màn hình page builder
#    [Arguments]    ${bearertoken}
#    Đi đến màn hình admin merchant      ${bearertoken}
#    ${current_theme_id}    Get current theme id
#    ${theme_code}    Get current theme code
#    go to       ${URL_ADMIN_MERCHANT}/preview-v2/${current_theme_id}?platform=retail&preview=false&id=${current_theme_id}&code_theme=${theme_code}
#    wait until page finish loading

Đi đến màn hình page builder
    ${token}    remove string    ${bearertoken}    Bearer    ${SPACE}
    ${current_theme_id}    Get current theme id
    ${theme_code}    Get current theme code
    ${merchant_id}    Get merchant id
    ${branch_id_theme}    Get branch id theme
    Mở website    ${URL_ADMIN_MERCHANT}/preview-v2/${current_theme_id}?platform=retail&preview=false&id=${current_theme_id}&code_theme=${theme_code}&access_token=${token}&merchantId=${merchant_id}&branchId=${branch_id_theme}&is_sample=false    ${browser}

Click màu sắc chủ đề đầu tiên
    wait element and click    ${mau_chu_de_dau_tien}

Click button xem trước
    wait element and click    ${button_xem_truoc}

Click button xuất bản
    wait element and click    ${button_xuat_ban}

Click menu banner top
    wait element and click    ${menu_banner_top}

Click menu đầu trang
    wait element and click    ${menu_dau_trang}

Click menu banner chính
    wait element and click    ${menu_banner_chinh}

Click menu dịch vụ
    wait element and click    ${menu_dich_vu}
    sleep    2s

Click menu banner phụ
    wait element and click    ${menu_banner_phu}
    sleep    2s

Click menu logo thương hiệu
    wait element and click    ${menu_logo_thuong_hieu}
    sleep    2s

Click menu chân trang
    wait element and click    ${menu_chan_trang}
