*** Settings ***
*** Keywords ***
Kiểm tra hàng hóa KV đã được tạo
    [Arguments]     ${ma_hh}    ${ten_hh}   ${nhom_hh}=auto_test    ${gia_ban}=66000    ${giavon}=50000    ${ton}=1000     ${is_reward_point}=false
    ${get_pr_id_1}    Get product ID    ${ma_hh}
    run keyword if    '${get_pr_id_1}'=='0'    Tạo hàng hoá KV trên trang Danh mục qua API     ${ma_hh}     ${ten_hh}    ${nhom_hh}   ${gia_ban}    ${giavon}    ${ton}     is_reward_point=${is_reward_point}
