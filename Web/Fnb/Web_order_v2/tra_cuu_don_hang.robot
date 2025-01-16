*** Settings ***
Resource    ../../../Common/Lib/import.robot

*** Variables ***
${input_textbox_nhạp_sdt_dat_hang}              //*[@placeholder='Nhập số điện thoại đặt hàng']
${button_tra_cuu}                               //button[text()='Tra cứu']

*** Keywords ***
Nhập số điện thoại đặt hàng và click button tra cứu
    [Arguments]    ${sdt}
    wait element and input text                 ${input_textbox_nhạp_sdt_dat_hang}      ${sdt}
    wait element and click                      ${button_tra_cuu}

