*** Settings ***
Resource    ../../Common/Lib/import.robot
Resource    ../../Api/import_api.robot
*** Keywords ***
Click icon sort tên sản phẩm
    wait element and click          ${icon_sort_ten_san_pham}
    wait until page finish loading

Click textbox search tên sản phẩm
    wait element and click          ${textbox_search_ten_san_pham}
    wait until page finish loading

Click button bộ lọc
    wait element and click          ${button_bo_loc}
    wait until page finish loading

Click chọn dropdown-list chọn nhóm hàng
    wait element and click    ${dropdown_list_nhom_hang}

Click chọn dropdown-list chọn trạng thái
    wait element and click    ${dropdown_list_chon_trang_thai}

Click button close tắt popup bộ lọc
    wait element and click          ${button_close_popup_bo_loc}

Click button hủy trong popup bộ lọc
    wait element and click          ${button_huy_popup_bo_loc}

Click button đặt lại trong popup bộ lọc
    wait element and click          ${button_dat_lai}

Click button áp dụng bộ lọc trong popup bộ lọc
    wait element and click          ${button_ap_dung_bo_loc}

Click button trạng thái của sản phẩm đầu tiên trong bảng danh sách sản phẩm
    wait element and click          ${icon_trang_thai_cua_san_pham_dau_tien}
    wait until page finish loading

Chọn trạng thái Đang hiển thị trên website và click áp dụng bộ lọc
    wait element and click    ${dropdown_list_chon_trang_thai}
    wait element and click    ${option_dang_hien_thi_tren_website}
    wait element and click    ${button_ap_dung_bo_loc}
    wait until page finish loading

Tắt bộ lọc đang áp dụng
    wait element and click    ${button_close_filter}

Click checkbox chọn của nhóm hàng đầu tiên
    click element          ${checkbox_chon_nhom_hang_dau_tien}

Click button thao tác
    wait element and click    ${button_thao_tac}

Click button hiển thị hàng hóa trong dropdown-list thao tác
    wait element and click    ${button_hien_thi_hang_hoa}

Click button ẩn hàng hóa trong dropdown-list thao tác
    wait element and click    ${button_an_hang_hoa}

Click button hiển thị giá bán trong dropdown-list thao tác
    wait element and click    ${button_hien_thi_gia_ban}

Click button hiển thị giá liên hệ trong dropdown-list thao tác
    wait element and click    ${button_hien_thi_gia_lien_he}

Click button hiển thị nhóm hàng được chọn
    wait element and click          ${button_hien_thi}
    wait until element is visible   ${toast_da_hien_thi_1_san_pham}

Click button ẩn nhóm hàng được chọn
    wait element and click          ${button_an}
    wait until element is visible   ${toast_da_an_1_san_pham}

Lấy trạng thái ẩn/hiện của hàng hóa trong bảng danh sách hàng hóa
    [Documentation]    gọi key "Tìm kiếm sản phẩm trong màn hình danh sách sản phẩm" trước
    [Arguments]    ${ten_hh_kv}
    ${status}    wait element and get text    //p[text()='${ten_hh_kv}']//ancestor::td//following-sibling::td[last()]//button/p
    [Return]    ${status}

Kiểm tra hàng hóa đang ẩn trong bảng danh sách hàng hóa
    [Arguments]    ${ten_hh_kv}
    ${status}    Lấy trạng thái ẩn/hiện của hàng hóa trong bảng danh sách hàng hóa    ${ten_hh_kv}
    should be equal as strings    ${status}    Ẩn

Click button "có sẵn" để sort icon up - từ thấp đến cao
    FOR    ${i}    IN RANGE    3
        wait element and click    ${button_co_san}
        ${check}    run keyword and return status    page should contain element    ${co_san_sort_up_icon}
        exit for loop if    ${check}
    END

Click button có sẵn để sort icon down - từ cao đến thấp
    FOR    ${i}    IN RANGE    3
        wait element and click    ${button_co_san}
        ${check}    run keyword and return status    page should contain element    ${co_san_sort_down_icon}
        exit for loop if    ${check}
    END

Chọn hiển thị 100/trang
    scroll down on page
    wait element and click              ${items_per_page_dropdown}
    wait element and click              ${100/trang}
    wait until table finish loading

Kiểm tra cột có sẵn sắp xếp theo thứ tự tăng dần
    ${list}    Create List
    ${elements}    Get WebElements    ${xpath_value_cot_co_san}
    FOR    ${i}    IN    @{elements}
        ${text}    Get Text    ${i}
        ${check}    run keyword and return status    Convert To Integer    ${text}
        ${number}      run keyword if    ${check}    Convert To Integer    ${text}
        run keyword if    ${check}    Append To List    ${list}    ${number}    ELSE    Append To List    ${list}    ${text}
    END
    Remove Values From List    ${list}    ---
    ${sorted_list}    Copy List    ${list}
    Sort List    ${sorted_list}
    Should Be Equal    ${list}    ${sorted_list}

Kiểm tra cột có sẵn sắp xếp theo thứ tự giảm dần
    ${list}    Create List
    ${elements}    Get WebElements    ${xpath_value_cot_co_san}
    FOR    ${i}    IN    @{elements}
        ${text}    Get Text    ${i}
        ${check}    run keyword and return status    Convert To Integer    ${text}
        ${number}      run keyword if    ${check}    Convert To Integer    ${text}
        run keyword if    ${check}    Append To List    ${list}    ${number}    ELSE    Append To List    ${list}    ${text}
    END
    Remove Values From List    ${list}    ---
    ${sorted_list}    Copy List    ${list}
    sort list    ${sorted_list}
    reverse list    ${sorted_list}
    Should Be Equal    ${list}    ${sorted_list}

Clear tất cả bộ lọc trong màn danh sách hàng hóa
    ${count}    get element count    ${button_cancel_filter}
    FOR    ${i}    IN RANGE    ${count}
        click element    ${button_cancel_filter}
    END

Chọn bộ lọc theo trạng thái
    [Documentation]    có 3 trạng thái : Tất cả, Đang hiển thị trên website, Bị ẩn khỏi website
    [Arguments]    ${trang_thai}=Đang hiển thị trên website
    wait element and click          ${button_bo_loc}
    wait element and click          ${dropdown_list_bo_loc_trang_thai}
    wait element and click          //p[text()="${trang_thai}"]
    wait element and click          ${button_ap_dung_bo_loc}
    wait until element is visible    //span[text()="Trạng thái: ${trang_thai}"]
    wait until page finish loading

Chọn bộ lọc theo loại hàng
    [Documentation]     có 3 option : Hàng hóa, Dịch vụ, Combo - Đóng gói
    [Arguments]    ${loai_hang}=Hàng hóa
    wait element and click          ${button_bo_loc}
    wait element and click          ${dropdown_list_bo_loc_loai_hang}
    wait element and click          //li[text()="${loai_hang}"]
    wait element and click          ${button_ap_dung_bo_loc}
    wait until element is visible   //span[text()="Loại hàng: ${loai_hang}"]

Chọn bộ lọc theo tồn kho
    [Documentation]     có 3 option : Còn hàng trong kho, Hết hàng trong kho, Tất cả
    [Arguments]    ${filter_ton_kho}=Còn hàng trong kho
    wait element and click          ${button_bo_loc}
    click element using js          ${dropdown_list_ton_kho}
    wait element and click          //li[text()="${filter_ton_kho}"]
    wait element and click          ${button_ap_dung_bo_loc}
    wait until element is visible   //span[text()="Tồn kho: ${filter_ton_kho}"]

*** Variables ***
${dropdown_list_bo_loc_trang_thai}                  //p[text()="Bộ lọc"]/parent::div/following-sibling::div//p[text()="Trạng thái"]/following-sibling::div
${dropdown_list_bo_loc_loai_hang}                   //input[@placeholder="Chọn loại hàng"]/following-sibling::div/button
${dropdown_list_ton_kho}                            //p[text()='Chọn trạng thái tồn kho']/parent::div
${button_cancel_filter}                             //*[@data-testid="CancelIcon"]
${xpath_value_cot_co_san}                           //p[text()='Tất cả ']/parent::div/following-sibling::div//tbody/tr/td[5]
${100/trang}                                        //li[@data-value="100"]
${items_per_page_dropdown}                          //p[text()='Hiển thị: ']/following-sibling::div
${icon_sort_ten_san_pham}                           (//*[text()="Tên sản phẩm"]/following-sibling::div)[1]
${textbox_search_ten_san_pham}                      //*[@placeholder="Nhập tên, mã sản phẩm"]
${button_bo_loc}                                    //button[text()="Bộ lọc"]
${button_dat_lai}                                   //button[text()="Đặt lại"]
${button_close_popup_bo_loc}                        //p[text()="Bộ lọc"]/following-sibling::button
${dropdown_list_nhom_hang}                          //*[@placeholder="Chọn nhóm hàng"]
${dropdown_list_chon_trang_thai}                    //*[@placeholder="Chọn trạng thái"]
${option_dang_hien_thi_tren_website}                //*[text()="Đang hiển thị trên website"]
${button_ap_dung_bo_loc}                            //button[text()="Áp dụng bộ lọc"]
${button_close_filter}                              //*[contains(@class,"MuiChip-deleteIcon")]
${button_huy_popup_bo_loc}                          //button[text()="Hủy"]
${icon_trang_thai_cua_san_pham_dau_tien}            (//tbody/tr[1]/td[5]//div)[last()]
${button_hien_thi}                                  //button[text()="Hiển thị"]
${button_an}                                        //button[text()="Ẩn"]
${toast_da_an}                                      //*[contains(text(),"Đã ẩn")]
${toast_da_hien_thi}                                //*[contains(text(),"Đã hiển thị")]
${checkbox_chon_nhom_hang_dau_tien}                 //tbody/tr[1]/td[1]//*[@type="checkbox"]
${toast_da_hien_thi_1_san_pham}                     //*[text()='Đã hiển thị 1 sản phẩm']
${toast_da_an_1_san_pham}                           //*[text()='Đã ẩn 1 sản phẩm']
${button_thao_tac}                                  //button[text()='Thao tác']
${button_hien_thi_hang_hoa}                         //*[text()='Hiển thị hàng hóa']
${button_an_hang_hoa}                               //*[text()='Ẩn hàng hóa']
${button_hien_thi_gia_ban}                          //*[text()='Hiển thị giá bán']
${button_hien_thi_gia_lien_he}                      //*[text()='Hiển thị giá liên hệ']
${co_san_sort_up_icon}                              //p[text()='Có sẵn']/following-sibling::*//*[contains(@d,'M182.6 41.4c')]
${co_san_sort_down_icon}                            //p[text()='Có sẵn']/following-sibling::*//*[contains(@d,'M182.6 470.6c')]
${button_co_san}                                    //p[text()='Có sẵn']