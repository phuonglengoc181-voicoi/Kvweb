*** Settings ***
Resource    ../../Common/Lib/import.robot
Resource    ../../Api/import_api.robot
Resource    ../../Web/Kiot_viet/thiet_lap_website.robot

*** Variables ***
${bai_viet_dau_tien_homepage}           (//*[@alt="blog-post"])[1]
${bai_viet_dau_tien_blog_cate}           (//*[@alt="blog-post"])[1]
${button_chia_se}                       //*[text()='Chia sẻ']
${button_sao_chep_link}                 //*[text()='Sao chép link']
${button_facebook}                      //*[text()='Facebook']
${button_tat_ca_bai_viet}               //*[text()='Tất cả bài viết']
${button_category_tab_last}             (//*[contains(@id,"category-tab")])[last()]
${button_category_tat_ca_bai_viet}      //*[text()='Tất cả bài viết']/parent::button
${button_category_first_in_blogdetail}  (//*[text()='Bài viết liên quan']/parent::div/following-sibling::div//p)[1]
${bai_viet_lien_quan_dau_tien}          (//*[text()='Bài viết liên quan']/following-sibling::*//*[@alt="blog-post"])[1]
*** Keywords ***
Click xem chi tiết bài viết đầu tiên ở homepage
    scroll element into view        ${bai_viet_dau_tien_homepage}
    wait element and click          ${bai_viet_dau_tien_homepage}

Click xem chi tiết bài viết đầu tiên ở trang danh mục tất cả bài viết
    wait element and click          ${bai_viet_dau_tien_blog_cate}

Click xem chi tiết bài viết đầu tiên trong phần bài viết liên quan
    wait element and click          ${bai_viet_lien_quan_dau_tien}

Click button chia sẻ bài viết và sao chép link
    wait element and click      ${button_chia_se}
    wait element and click      ${button_sao_chep_link}

Click button chia sẻ bài viết và click button facebook
    wait element and click      ${button_chia_se}
    wait element and click      ${button_facebook}

Click button tất cả bài viết ở homepage
    scroll element into view        ${button_tat_ca_bai_viet}
    wait element and click          ${button_tat_ca_bai_viet}

Click danh mục bài viết cuối cùng trong chip danh mục (trang danh mục bài viết)
    wait element and click    ${button_category_tab_last}

Click button tất cả bài viết trong chip danh mục (trang danh mục bài viết)
    wait element and click    ${button_category_tat_ca_bai_viet}

Click button danh mục bài viết đầu tiên trong chip danh mục (trang chi tiết bài viết)
    wait element and click    ${button_category_first_in_blogdetail}








