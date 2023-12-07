*** Settings ***
Resource    ../../Common/Lib/import.robot
Resource    ../../Api/import_api.robot

*** Variables ***
${toggle_bat_tat_messenger}             //p[text()='Messenger']/parent::*/following-sibling::*//input
${toggle_bat_tat_zalo}                  //p[text()='Zalo']/parent::*/following-sibling::*//input
${toggle_bat_tat_telegram}              //p[text()='Telegram']/parent::*/following-sibling::*//input
${toggle_bat_tat_hotline}               //p[text()='Hotline']/parent::*/following-sibling::*//input
${input_text_messenger}                 //p[text()='Messenger']/parent::*/parent::*/following-sibling::*//input[@placeholder="Nhập đường dẫn link"]
${input_text_telegram}                  //p[text()='Telegram']/parent::*/parent::*/following-sibling::*//input[@placeholder="Nhập đường dẫn link"]
${input_text_zalo}                      //p[text()='Zalo']/parent::*/parent::*/following-sibling::*//input[@placeholder="Nhập đường dẫn link"]
${button_luu_thay_doi}                  //button[text()="Lưu thay đổi"]
${popup_luu_thay_doi_thanh_cong}        //p[text()="Lưu thay đổi thành công"]

*** Keywords ***
Click toggle bật - tắt messenger
    Click element using JS      ${toggle_bat_tat_messenger}

Click toggle bật - tắt zalo
    Click element using JS      ${toggle_bat_tat_zalo}

Click toggle bật - tắt telegram
    Click element using JS      ${toggle_bat_tat_telegram}

Click toggle bật - tắt hotline
    Click element using JS      ${toggle_bat_tat_hotline}

Click vào textfield nhập đường link messenger
    wait element and click      ${input_text_messenger}

Click vào textfield nhập đường link telegram
    wait element and click      ${input_text_telegram}

Click vào textfield nhập đường link zalo
    wait element and click      ${input_text_zalo}

Click lưu thay đổi
    wait element and click    ${button_luu_thay_doi}
    page should contain element    ${popup_luu_thay_doi_thanh_cong}





