*** Settings ***
Resource    ../../Common/Lib/import.robot
Resource    ../Page_builder/page_builder.robot
*** Variables ***
${quan_ly_trang}                        //p[text()='Quản lý trang']
${button_them_trang_moi}                //p[text()='Quản lý trang']/parent::div/parent::div/following-sibling::div//button[text()='Thêm trang mới']
${button_doi_ten}                       //p[text()='Đổi tên']
${button_xoa_trang}                     //p[text()='Xóa trang']
${popup_xoa_trang}                      //*[text()='Nếu bạn xóa trang này, mọi dữ liệu liên quan sẽ biến mất. Vui lòng cân nhắc trước khi xóa.']
${popup_doi_ten_trang}                  //p[text()='Đổi tên trang']
${input_textbox_doi_ten_trang}          //p[text()='Đổi tên trang']/parent::div/following-sibling::div//input
${button_luu}                           //button[text()='Lưu']
${button_huy}                           //button[text()='Hủy']
${button_xoa}                           //button[text()='Xóa']
${toast_doi_ten_trang_thanh_cong}       //p[text()='Đổi tên trang thành công']
${so_luong_trang_con}                   //p[text()='Quản lý trang']//parent::div/parent::div/following-sibling::div/div
${so_luong_trang_ve_chung_toi}          //p[text()='Quản lý trang']/parent::div/parent::div/following-sibling::div//p[contains(text(),'Về chúng tôi')]
${so_luong_trang_thu_vien_anh}          //p[text()='Quản lý trang']/parent::div/parent::div/following-sibling::div//p[contains(text(),'Thư viện ảnh')]
${button_..._ve_chung_toi_first}        (//p[text()='Quản lý trang']/parent::div/parent::div/following-sibling::div//p[contains(text(),'Về chúng tôi')])[1]/parent::div/following-sibling::button
${button_back_quan_ly_trang}            //p[text()='Quản lý trang']/preceding-sibling::button
*** Keywords ***
Click vào Quản lý trang để sang màn Quản lý trang
    wait element and click    ${quan_ly_trang}
    wait until page contains element    ${button_them_trang_moi}

Click vào dấu ... ứng với tên section
    [Arguments]    ${ten_section}
    wait element and click    //p[text()='${ten_section}']/parent::div/following-sibling::button

Kiểm tra section trang chủ chỉ được đổi tên không được xóa
    page should contain element    ${button_doi_ten}
    page should not contain element    ${button_xoa_trang}

Kiểm tra section ngoài trang chủ hiển thị option đổi tên và xóa trang
    page should contain element    ${button_doi_ten}
    page should contain element    ${button_xoa_trang}

Click button đổi tên, hiển thị popup Đổi tên trang
    wait element and click    ${button_doi_ten}
    wait until page contains element    ${popup_doi_ten_trang}

Đổi tên trang
    [Arguments]    ${value}=random
    ${random}     generate random string     10     [LETTERS][NUMBERS]
    ${value}     set variable if        '${value}'=='random'    ${random}       ${value}
    set test variable    ${ten_trang_moi}    ${value}
    Press Keys      ${input_textbox_doi_ten_trang}      CTRL+a
    sleep    1s
    press keys    None    BACKSPACE
    input text      ${input_textbox_doi_ten_trang}    ${value}
    run keyword and ignore error    wait element and click     ${button_luu}
    run keyword and ignore error    wait until element is visible    ${toast_doi_ten_trang_thanh_cong}

Kiểm tra màn Quản lý trang được cập nhật thông tin
    [Arguments]    ${ten_trang_moi}
    page should contain element    //p[text()='Quản lý trang']/parent::div/parent::div/following-sibling::div//p[text()='${ten_trang_moi}']

Click Hủy hoặc icon X trên popup đổi tên, thoát ra màn Quản lý trang và thông tin vẫn giữ nguyên
    [Arguments]    ${ten_trang}
    wait element and click    ${button_huy}
    wait until page does not contain element    ${popup_doi_ten_trang}
    page should contain element    //p[text()='Quản lý trang']/parent::div/parent::div/following-sibling::div//p[text()='${ten_trang}']

Click button xóa trang, hiển thị popup Xóa trang
    wait element and click    ${button_xoa_trang}
    wait until page contains element    ${popup_xoa_trang}

Click Xóa trên popup xóa trang và kiểm tra thoát popup, trang sẽ mất khỏi màn Quản lý trang
    [Arguments]    ${ten_trang}
    wait element and click    ${button_xoa}
    wait until page does not contain element    ${popup_xoa_trang}
    page should not contain element    //p[text()='Quản lý trang']/parent::div/parent::div/following-sibling::div//p[text()='${ten_trang}']

Kiểm tra hiển thị bản xem trước của Banner theo đúng nội dung đã nhập
    [Arguments]    ${ten_trang}
    page should contain element    //a[@rel="noreferrer"]/p[text()='${ten_trang}']

Xóa trang trong quản lý trang
    [Arguments]    ${ten_trang}
    Click vào dấu ... ứng với tên section    ${ten_trang}
    Click button xóa trang, hiển thị popup Xóa trang
    Click Xóa trên popup xóa trang và kiểm tra thoát popup, trang sẽ mất khỏi màn Quản lý trang    ${ten_trang}

Click button thêm trang mới trong quản lý trang
    wait element and click    ${button_them_trang_moi}

Kiểm tra hiển thị trang vừa thêm mới ở màn quản lý trang
    [Arguments]    ${ten_trang_moi}
    page should contain element     //p[text()='Quản lý trang']/parent::div/parent::div/following-sibling::div//p[text()='${ten_trang_moi}']

Click vào tên trang trong màn hình quản lý trang
    [Arguments]    ${ten_trang}
    wait element and click     //p[text()='Quản lý trang']/parent::div/parent::div/following-sibling::div//p[text()='${ten_trang}']

Lấy số lượng trang con trong Quản lý trang
    ${sl_trang_con}    get element count    ${so_luong_trang_con}
    set test variable    ${sl_trang_con}    ${sl_trang_con}

Xóa hết trang con có chứa text sau trong Quản lý trang
    [Documentation]    keyword này xóa hết trang con có chứa tên theo biến truyền vào
    [Arguments]    ${ten_trang}
    ${count}    get element count    //p[text()='Quản lý trang']/parent::div/parent::div/following-sibling::div//p[contains(text(),'${ten_trang}')]    #so_luong_trang theo ${ten_trang}
    FOR    ${i}    IN RANGE    ${count}
        wait element and click    (//p[text()='Quản lý trang']/parent::div/parent::div/following-sibling::div//p[contains(text(),'${ten_trang}')])[1]/parent::div/following-sibling::button    #button ... của ${ten_trang} đầu tiên
        Click button xóa trang, hiển thị popup Xóa trang
        wait element and click    ${button_xoa}
    END

Xóa hết trang con trong Quản lý trang
    [Documentation]    keyword này xóa hết trang con, trừ Trang chủ
    ${count}    get element count    //p[text()='Quản lý trang']/parent::div/parent::div/following-sibling::div//p
    ${count}    evaluate    ${count}-1
    FOR    ${i}    IN RANGE    ${count}
        wait element and click    (//p[text()='Quản lý trang']/parent::div/parent::div/following-sibling::div//p)[2]/parent::div/following-sibling::button
        Click button xóa trang, hiển thị popup Xóa trang
        wait element and click    ${button_xoa}
    END

Click button back Quản lý trang
    wait element and click      ${button_back_quan_ly_trang}
    wait until element is visible    ${title_cai_dat_chung}