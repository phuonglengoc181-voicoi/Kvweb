*** Settings ***
Resource    ../../../Common/Lib/import.robot
Resource    ../../../Api/Fnb/api_thong_tin_cua_hang_fnb.robot
*** Variables ***
${textbox_tim_kiem}                         (//input[@placeholder='Bạn đang cần tìm kiếm gì?'])[last()]
${text_khong_co_ket_qua_phu_hop}            //*[text()='Không có kết quả phù hợp']
${title_chi_tiet_mon}                       //*[text()='Chi tiết món']
${button_them}                              //button[contains(text(),'Thêm')]
${button_don_hang}                          (//*[text()='Đơn hàng'])[last()]
${button_xac_nhan_don}                      //button[contains(text(),'Xác nhận đơn')]
${button_back_tim_kiem}                     (//input[@placeholder='Bạn đang cần tìm kiếm gì?'])[last()]/parent::div/parent::div/preceding-sibling::button
${thuoc_tinh_mau_sac}                       //*[text()='MÀU SẮC']
*** Keywords ***
Tìm kiếm sản phẩm trên weborder
    [Arguments]    ${ten_sp}
    wait element and click    ${textbox_tim_kiem}
    sleep    2s
    wait element and input text    ${textbox_tim_kiem}     ${ten_sp}
    press keys    ${textbox_tim_kiem}    SPACE
    sleep    1s

Tìm kiếm sản phẩm không tồn tại và kiểm tra hiển thị đúng UI
    Tìm kiếm sản phẩm trên weborder    23525323525
    page should contain element    ${text_khong_co_ket_qua_phu_hop}

Tìm kiếm sản phẩm và kiểm tra hiển thị đúng kết quả
    [Arguments]    ${ten_sp_tim_kiem}
    Tìm kiếm sản phẩm trên weborder     ${ten_sp_tim_kiem}
    wait until page contains element    //*[text()='Tìm thấy']
    wait until page contains element    //*[text()='${ten_sp_tim_kiem}']

Tìm kiếm sản phẩm theo tên danh mục và kiểm tra hiển thị đúng kết quả
    [Arguments]    ${ten_danh_muc}      ${ten_hh_kv}
    Tìm kiếm sản phẩm trên weborder     ${ten_danh_muc}
    wait until page contains element    //*[text()='Tìm thấy']
    wait until page contains element    //*[text()='${ten_hh_kv}']

Click card sản phẩm tìm kiếm và kiểm tra hiển thị popup chi tiết món
    [Arguments]    ${ten_sp_tim_kiem}
    wait element and click    //*[text()='${ten_sp_tim_kiem}']
    wait until page contains element    ${title_chi_tiet_mon}
    wait until page contains element    ${button_them}

Kiểm tra hiển thị popup cho phép chọn thuộc tính màu sắc
    page should contain element     ${thuoc_tinh_mau_sac}

Click thêm món tại popup chi tiết món và kiểm tra hiển thị toast đã thêm thành công, quay trở lại trang chủ
    [Arguments]    ${ten_hh_kv}
    wait element and click         ${button_them}
    wait until page contains element    //*[text()='Đã thêm ${ten_hh_kv}']
    page should contain element    ${button_don_hang}
    page should contain element    ${button_xac_nhan_don}

Click button back màn tìm kiếm
    wait element and click    ${button_back_tim_kiem}

Click textbox tìm kiếm sản phẩm
    wait element and click    ${textbox_tim_kiem}

Kiểm tra tồn tại sản phẩm vừa tìm kiếm trong 'Tìm kiếm gần đây'
    [Arguments]    ${ten_sp_tim_kiem}
    page should contain element    //*[text()='Tìm kiếm gần đây']/parent::div/following-sibling::div//*[contains(text(),'${ten_sp_tim_kiem}')]
