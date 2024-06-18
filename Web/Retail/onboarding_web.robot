*** Settings ***
Resource    ../../Common/Lib/import.robot
Resource    ../../Api/import_api.robot
Resource    ../../Api/api_onboard_web.robot
*** Variables ***
@{list_theme_name}      Tạp hóa Hoa Mai     Thực phẩm xanh    Tạp hóa Grown     Tạp hóa thiên nhiên    Tạp hóa MINIMARK    Trang sức KVJ    Men’s Underwear    Fashion-Street
...    PINEAPPLE MOON    Elessi.Kid    Young-Club     KV SPORT        Bikini sweet    Cửa hàng quần áo Beute    Cửa hàng thời trang Shin    Thời trang Shine
...    Thời trang D-Concept    The Faceshop    Beauty Cosmetic    PinkyCosmetic    Nature - Clean    Siêu thị mỹ phẩm Senko    Mỹ phẩm chính hãng Saki
...    Mỹ phẩm Delta    Mỹ phẩm Simpleaf    Bolt    Siêu thị điện máy Xanh    Điện máy Dunk    Điện máy Pro    Siêu thị điện máy FINTEX    BioPharma
${button_tao_website}                   (//button[text()='Tạo website'])[1]
${title_ten_cua_hang_cua_ban_la_gi}     //p[text()='Tên cửa hàng của bạn là gì?']
${title_chon_giao_dien_website}         //p[text()='Chọn giao diện website bạn yêu thích']
${title_dang_dong_bo_san_pham}          //p[text()='Đang đồng bộ sản phẩm']
${button_tiep_theo}                     //button[text()='Tiếp theo']
${button_xong}                          //button[text()='Xong']
${button_xem_website}                   //button[text()='Xem website']
${button_xuat_ban_website}              //button[text()='Xuất bản website']

*** Keywords ***
Reset merchant về trạng thái chưa onboard
    [Arguments]    ${merchant_name}     ${platform}
    run keyword and ignore error     API reset merchant data    ${merchant_name}     ${platform}

Click button tạo website
    wait element and click          ${button_tao_website}
    wait until element is visible   ${title_ten_cua_hang_cua_ban_la_gi}

Click button tiếp theo ở màn hình nhập tên cửa hàng
    wait element and click          ${button_tiep_theo}
    wait until element is visible   ${title_chon_giao_dien_website}

Chọn random tên 1 theme
    ${length}    get length    ${list_theme_name}
    ${i}    Evaluate    random.sample(range(0, ${length}), 1)    random
    ${i}    set variable    ${i}[0]
    ${theme_name}    set variable    ${list_theme_name}[${i}]
    [Return]    ${theme_name}

Chọn 1 theme bất kỳ làm giao diện website
    ${theme_name}    Chọn random tên 1 theme
    scroll element into view    //p[text()='${theme_name}']
    wait element and click      //p[text()='${theme_name}']
    wait element and click      ${button_xong}
    wait until element is visible       ${button_xem_website}       30s

Kiểm tra kích hoạt website thành công
    page should contain element    ${button_xem_website}
    wait element and click         ${button_xuat_ban_website}













