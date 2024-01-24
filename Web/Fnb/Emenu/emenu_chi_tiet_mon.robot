*** Settings ***
Resource    ../../../Common/Lib/import.robot
Resource    ../../../Api/Fnb/api_thong_tin_cua_hang_fnb.robot
Resource    ../../../Api/Fnb/api_hang_hoa_fnb.robot
*** Variables ***
${button_them}                              //button[contains(text(),'Thêm')]
${button_giam_so_luong_sp}                  (//*[text()='Chi tiết món']/ancestor::h2/following-sibling::div[last()]//button)[1]
${button_tang_so_luong_sp}                  (//*[text()='Chi tiết món']/ancestor::h2/following-sibling::div[last()]//button)[2]
${element_quantity_number}                  //*[text()='Chi tiết món']/ancestor::h2/following-sibling::div[last()]//p
${textbox_ghi_chu}                          //*[@placeholder='Nhập ghi chú (Nếu có)']
${thuoc_tinh_mau_sac}                       //*[text()='MÀU SẮC']
*** Keywords ***
Kiểm tra hiển thị đúng thông tin sản phẩm trong màn detail sản phẩm còn hàng
    [Arguments]    ${ten_hang_hoa}
    page should contain element    (//*[text()='Chi tiết món']/ancestor::h2/following-sibling::div//*[text()='${ten_hang_hoa}'])[last()]
    page should contain element    ${button_them}
    ${gia_sp}    Lấy giá hàng hóa theo tên hàng hóa     ${ten_hang_hoa}
    ${gia_sp}    remove string    ${gia_sp}    .0
    ${price_detail}    get text    (//*[text()='Chi tiết món']/ancestor::h2/following-sibling::div//*[text()='${ten_hang_hoa}'])[last()]/following-sibling::p/span
    ${price_detail}    remove string    ${price_detail}    .    đ
    should be equal as strings    ${price_detail}    ${gia_sp}
    ${description}    Get mô tả sản phẩm    ${ten_hang_hoa}
    ${mota}    get text     ((//p[text()='${ten_hang_hoa}'])[last()]/parent::div/parent::div/preceding-sibling::div/div[3]//span)[1]
    should be equal as strings     ${mota}       ${description}

Click button giảm số lượng sản phẩm trong popup chi tiết món
    wait element and click    ${button_giam_so_luong_sp}
    sleep    1s

Click button tăng số lượng sản phẩm trong popup chi tiết món
    wait element and click    ${button_tang_so_luong_sp}
    sleep    1s

Lấy số lượng sản phẩm đang chọn ở popup chi tiết món
    ${quantity}  get text     ${element_quantity_number}
    ${quantity}    convert to string    ${quantity}
    [Return]    ${quantity}

Kiểm tra có thể click +, - số lượng sản phẩm trong popup chi tiết món
    ${quantity}    Lấy số lượng sản phẩm đang chọn ở popup chi tiết món
    Click button tăng số lượng sản phẩm trong popup chi tiết món
    capture page screenshot
    ${quantity_last}    Lấy số lượng sản phẩm đang chọn ở popup chi tiết món
    ${total}    evaluate    ${quantity}+1
    should be equal as strings    ${quantity_last}    ${total}
    Click button giảm số lượng sản phẩm trong popup chi tiết món
    ${quantity_last}    Lấy số lượng sản phẩm đang chọn ở popup chi tiết món
    ${total}    evaluate    ${total}-1
    should be equal as strings    ${quantity_last}    ${total}

Click button thêm sản phẩm vào giỏ hàng trong màn chi tiết món
    [Arguments]    ${ten_hang_hoa}
    wait element and click    ${button_them}
    page should contain element        //*[text()='Đã thêm ${ten_hang_hoa}']

Kiểm tra ghi chú cho nhập tối đa 100 ký tự
    ${text}  generate random string    120     [LETTERS][NUMBERS]
    wait element and input text    ${textbox_ghi_chu}      ${text}
    ${ghi_chu}    get text      ${textbox_ghi_chu}
    ${lenght}    get length    ${ghi_chu}
    should be equal as strings    ${lenght}    100

Kiểm tra popup chi tiết món hiển thị thuộc tính sản phẩm màu sắc đỏ và đen
    page should contain element    ${thuoc_tinh_mau_sac}
    page should contain element    //label[@for="đỏ"]
    page should contain element    //label[@for="đen"]

