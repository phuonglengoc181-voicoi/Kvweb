*** Settings ***
Resource    ../../Common/Lib/import.robot
Resource    ../Retail/theme.robot
Resource    ../Retail/kvpos.robot
Resource    page_builder.robot

*** Keywords ***
Click button thay đổi bố cục hiển thị
    wait until page finish loading
    wait element and click    ${button_thay_doi_bo_cuc_hien_thi}
    wait until element is visible    ${title_chon_bo_cuc}

Click chọn danh mục loại 1
    wait element and click    ${danh_muc_loai_1}

Click chọn danh mục loại 2
    wait element and click    ${danh_muc_loai_2}

Click chọn danh mục loại 3
    wait element and click    ${danh_muc_loai_3}

Click chọn danh mục loại 4
    wait element and click    ${danh_muc_loai_4}

Click chọn danh mục loại 5
    wait element and click    ${danh_muc_loai_5}

Click toggle featured product display
    wait element and click    ${toggle_pb_featured_product_display}

Kiểm tra pattern hàng hóa nổi bật đang bật thì click togger để tắt pattern hàng hóa nổi bật
    ${check}    run keyword and return status    page should contain element    ${button_bat_noi_dung}
    run keyword if    '${check}'=='False'   Click toggle featured product display

Kiểm tra pattern hàng hóa nổi bật đang tắt thì click togger để bật pattern hàng hóa nổi bật
    ${check}    run keyword and return status    page should contain element    ${button_bat_noi_dung}
    run keyword if    '${check}'=='True'   Click button bật nội dung

*** Variables ***
${button_pb_productlist_back}                   //*[text()='Hàng hoá nổi bật']/preceding-sibling::button
#${button_thiet_lap_nhom_hang_hoa}               //button[text()=' Thiết lập nhóm hàng hoá']
${button_thay_doi_bo_cuc_hien_thi}              //button[text()='Thay đổi']
${danh_muc_loai_1}                              //*[text()='Danh mục loại 1']
${danh_muc_loai_2}                              //*[text()='Danh mục loại 2']
${danh_muc_loai_3}                              //*[text()='Danh mục loại 3']
${danh_muc_loai_4}                              //*[text()='Danh mục loại 4']
${danh_muc_loai_5}                              //*[text()='Danh mục loại 5']
${toggle_pb_featured_product_display}           //*[text()='Hàng hóa nổi bật']/parent::div/following-sibling::span/span[1]
#${sl_hien_thi}                                  //div[contains(text(),'nhóm hàng')]
${title_chon_bo_cuc}                            //p[text()='Chọn bố cục']
