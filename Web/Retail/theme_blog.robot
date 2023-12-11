*** Settings ***
Resource    ../../Common/Lib/import.robot
Resource    ../../Api/import_api.robot
Resource    ../../Web/Kiot_viet/thiet_lap_website.robot

*** Variables ***
${bai_viet_dau_tien_homepage}           (//*[@alt="blog-post"])[1]
${button_chia_se}                       //*[text()='Chia sẻ']
${button_sao_chep_link}                 //*[text()='Sao chép link']
${button_tat_ca_bai_viet}               //*[text()='Tất cả bài viết']
*** Keywords ***
Click xem chi tiết bài viết đầu tiên ở homepage
    scroll element into view        ${bai_viet_dau_tien_homepage}
    wait element and click          ${bai_viet_dau_tien_homepage}

Click button chia sẻ bài viết và sao chép link
    wait element and click      ${button_chia_se}
    wait element and click      ${button_sao_chep_link}

Click button tất cả bài viết ở homepage
    scroll element into view        ${button_tat_ca_bai_viet}
    wait element and click          ${button_tat_ca_bai_viet}











