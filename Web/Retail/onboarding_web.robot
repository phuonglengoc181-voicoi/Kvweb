*** Settings ***
Resource    ../../Common/Lib/import.robot
Resource    ../../Api/import_api.robot
Resource    ../../Api/api_onboard_web.robot
Resource    ../../Web/Retail/kvpos.robot
*** Variables ***
@{list_theme_name_retail}      Tạp hóa Hoa Mai     Thực phẩm xanh    Tạp hóa Grown     Tạp hóa thiên nhiên    Tạp hóa MINIMARK    Trang sức KVJ    Men’s Underwear    Fashion-Street
...    PINEAPPLE MOON    Elessi.Kid    Young-Club     KV SPORT        Bikini sweet    Cửa hàng quần áo Beute    Cửa hàng thời trang Shin    Thời trang Shine
...    Thời trang D-Concept    The Faceshop    Beauty Cosmetic    PinkyCosmetic    Nature - Clean    Siêu thị mỹ phẩm Senko    Mỹ phẩm chính hãng Saki
...    Mỹ phẩm Delta    Mỹ phẩm Simpleaf    Bolt    Siêu thị điện máy Xanh    Điện máy Dunk    Điện máy Pro    Siêu thị điện máy FINTEX    BioPharma
@{list_theme_name_salon}       Sofia Spa       Xinh Spa         Spa Khai Tâm        Wellness Spa        Cream Spa       Renata Spa      30’Luxcut       Nails-Mi
@{list_theme_name_hotel}       Sun Pacific       The AURA Hotel     Desert Co       JALCY Hotel         The Filmore Hotel
${button_tao_website}                   (//button[text()='Tạo website'])[1]
${title_ten_cua_hang_cua_ban_la_gi}     //p[text()='Tên cửa hàng của bạn là gì?']
${title_chon_giao_dien_website}         //p[text()='Chọn giao diện website bạn yêu thích']
${title_dang_dong_bo_san_pham}          //p[text()='Đang đồng bộ sản phẩm']
${title_chuc_mung_xuat_ban_website}     //p[text()='Website của bạn đã được xuất bản và đang hoạt động Online']
${title_khoi_tao_website_thanh_cong}    //p[text()='Website cửa hàng của bạn đã khởi tạo thành công']
${popup_nang_cap_website}               //p[text()='Nâng cấp website với 200+ mẫu giao diện mới!']
${checkbox_khong_hien_thi_lai_lan_sau}  //p[text()='Không hiển thị lại lần sau']/preceding-sibling::span
${button_tiep_theo}                     //button[text()='Tiếp theo']
${button_xong}                          //button[text()='Xong']
${button_dong}                          //button[text()='Đóng']
${button_xem_website}                   //button[text()='Xem website']
${button_xuat_ban_website}              //button[text()='Xuất bản website']
${button_thiet_lap_website}             //button[contains(text(),'Thiết lập website')]

*** Keywords ***
Reset merchant về trạng thái chưa onboard
    [Arguments]    ${merchant_name}     ${platform}
    run keyword and ignore error     API reset merchant data    ${merchant_name}     ${platform}

Click button tạo website
    Click element till it disappear    ${button_tao_website}

Click button tiếp theo ở màn hình nhập tên cửa hàng
    Click element till it disappear              ${button_tiep_theo}
    wait until element is visible   ${title_chon_giao_dien_website}

Chọn random tên 1 theme
    ${list_theme_name}    run keyword if    '${platform}'=='retail'     set variable    ${list_theme_name_retail}
    ...  ELSE IF    '${platform}'=='booking'    set variable    ${list_theme_name_salon}
    ...  ELSE IF    '${platform}'=='hotel'      set variable    ${list_theme_name_hotel}
    ${length}    get length    ${list_theme_name}
    ${i}    Evaluate    random.sample(range(0, ${length}), 1)    random
    ${i}    set variable    ${i}[0]
    ${theme_name}    set variable    ${list_theme_name}[${i}]
    [Return]    ${theme_name}

Chọn 1 theme bất kỳ làm giao diện website
    ${theme_name}    Chọn random tên 1 theme
    wait until element is visible    //p[text()='${theme_name}']
    scroll element into view    //p[text()='${theme_name}']
    wait element and click      //p[text()='${theme_name}']
    scroll element into view    ${button_xong}
    wait element and click      ${button_xong}
    page should contain element    ${button_thiet_lap_website}
    wait until element is not visible       ${button_thiet_lap_website}    30s

Kiểm tra hiển thị và tắt popup nâng cấp website với 200 mẫu giao diện mới
    ${check}    run keyword and return status    wait until page contains element    ${popup_nang_cap_website}  10s
    run keyword if    '${check}'=='True'    click element using js    ${checkbox_khong_hien_thi_lai_lan_sau}
    run keyword if    '${check}'=='True'    click element using js    ${button_dong}

Kiểm tra kích hoạt website thành công
    wait until page finish loading
    ${check}    run keyword and return status    page should contain element    ${button_thiet_lap_website}
    run keyword if    '${check}'=='True'    wait element and click    ${button_thiet_lap_website}
    page should contain element      ${button_xem_website}
    Kiểm tra có popup new feature và đóng popup
    wait element and click           ${button_xuat_ban_website}
    wait until element is visible    ${title_chuc_mung_xuat_ban_website}












