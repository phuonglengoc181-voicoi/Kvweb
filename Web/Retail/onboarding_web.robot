*** Settings ***
Resource    ../../Common/Lib/import.robot
Resource    ../../Api/import_api.robot
Resource    ../../Api/api_onboard_web.robot
Resource    ../../Web/Retail/kvpos.robot
Resource    ../../Web/Kiot_viet/thiet_lap_website.robot
*** Variables ***
@{list_theme_name_retail}   Bệnh viện thú y Pawcare   Tiệm thú cưng Barktreats   Nhà thuốc MediAid   Nước hoa perfomy   Cửa hàng Haircare   Tạp hóa Bacola   Tiệm Pet - Hobber   Tiệm Chocolate   Thời trang Nov-eau       Thời trang Moderno    Thời trang Pickleball      Tạp hóa Hoa Mai     Thực phẩm xanh    Tạp hóa Grown     Tạp hóa thiên nhiên    Tạp hóa MINIMARK    Trang sức KVJ    Men’s Underwear    Fashion-Street
...    PINEAPPLE MOON    Elessi.Kid    Young-Club     KV SPORT        Bikini sweet    Cửa hàng quần áo Beute    Cửa hàng thời trang Shin    Thời trang Shine
...    Thời trang D-Concept    The Faceshop    Beauty Cosmetic    PinkyCosmetic    Nature - Clean    Siêu thị mỹ phẩm Senko    Mỹ phẩm chính hãng Saki
...    Mỹ phẩm Delta    Mỹ phẩm Simpleaf    Bolt    Siêu thị điện máy Xanh    Điện máy Dunk    Điện máy Pro    Siêu thị điện máy FINTEX    BioPharma
@{list_theme_name_salon}       Sofia Spa       Xinh Spa         Spa Khai Tâm        Wellness Spa        Cream Spa       Renata Spa      30’Luxcut       Nails-Mi
@{list_theme_name_hotel}       Sun Pacific       The AURA Hotel     Desert Co       JALCY Hotel         The Filmore Hotel
${button_khoi_tao_ngay}                 //button[text()='Khởi tạo ngay']
${title_ten_cua_hang_cua_ban_la_gi}     //p[text()='Tên cửa hàng của bạn là gì?']
${title_chon_giao_dien_website}         //p[text()='Chọn mẫu giao diện bạn thích']
${title_ban_muon_tao_website_theo_cach_nao}     //*[text()='Bạn muốn tạo website theo cách nào?']
${title_dang_dong_bo_du_lieu}           //p[text()='Đang đồng bộ dữ liệu']
${title_chuc_mung_xuat_ban_website}     //p[text()='Website của bạn đã được xuất bản và đang hoạt động Online']
${title_khoi_tao_website_thanh_cong}    //p[text()='Website cửa hàng của bạn đã khởi tạo thành công']
${title_website_san_sang_xem_thu}       //p[contains(text(),'Website của bạn đã sẵn sàng để xem thử')]
${title_website_dang_o_che_do_xem_thu}  //*[text()='Website đang ở chế độ xem thử']
${popup_nang_cap_website}               //p[text()='Nâng cấp website với 200+ mẫu giao diện mới!']
${checkbox_khong_hien_thi_lai_lan_sau}  //p[text()='Không hiển thị lại lần sau']/preceding-sibling::span
${button_tiep_theo}                     //button[text()='Tiếp theo']
${button_tiep_tuc}                      //button[text()='Tiếp tục']
${button_hoan_thanh}                    //button[text()='Hoàn thành']
${button_dong}                          //button[text()='Đóng']
${button_xem_website}                   //button[text()='Xem website']
${button_xuat_ban_website}              //button[text()='Xuất bản website']
${button_thiet_lap_website}             //button[contains(text(),'Thiết lập website')]
${button_tuy_chinh_tu_mau_co_san}       //button[text()='Tùy chỉnh từ mẫu có sẵn']
${input_textbox_ten_cua_hang*}          //input[@name="name"]
${tablist_theme}                        //div[@role="tablist"]/button
${toast_xuat_ban_website}               //p[text()='Xuất bản website']
${popup_tao_nhieu_trang}                //div[@role='dialog']
${button_close_popup_tao_nhieu_trang}   //div[@role='dialog']/div/button
${popup_94%_shop_co_luot_truy_cap_cap}  //*[@alt="img-feature-release"]
${button_close_popup_94%}               //*[@alt="img-feature-release"]/following-sibling::button

*** Keywords ***
Reset merchant về trạng thái chưa onboard
    [Arguments]    ${merchant_name}     ${platform}
    run keyword and ignore error     API reset merchant data    ${merchant_name}     ${platform}

Click button khởi tạo ngay
    Click element till it disappear    ${button_khoi_tao_ngay}

Click button tiếp theo ở màn hình nhập tên cửa hàng
    Click element till it disappear              ${button_tiep_theo}
    wait until element is visible   ${title_chon_giao_dien_website}

Click button tiếp tục ở màn hình Bạn kinh doanh mặt hàng gì?
    Click element till it disappear              ${button_tiep_tuc}
    wait until element is visible   ${title_ban_muon_tao_website_theo_cach_nao}

Click button tùy chỉnh từ mẫu có sẵn
    Click element till it disappear              ${button_tuy_chinh_tu_mau_co_san}
    wait until element is visible   ${title_ten_cua_hang_cua_ban_la_gi}

Nhập tên cửa hàng
    [Arguments]    ${ten_cua_hang}=${RETAILER_NAME}
    clear element text    ${input_textbox_ten_cua_hang*}
    wait element and input text    ${input_textbox_ten_cua_hang*}    ${ten_cua_hang}

Chọn random tên 1 theme
    ${list_theme_name}    run keyword if    '${platform}'=='retail'     set variable    ${list_theme_name_retail}
    ...  ELSE IF    '${platform}'=='booking'    set variable    ${list_theme_name_salon}
    ...  ELSE IF    '${platform}'=='hotel'      set variable    ${list_theme_name_hotel}
    ${length}    get length    ${list_theme_name}
    ${i}    Evaluate    random.sample(range(0, ${length}), 1)    random
    ${i}    set variable    ${i}[0]
    ${theme_name}    set variable    ${list_theme_name}[${i}]
    [Return]    ${theme_name}

Chọn 1 theme bất kỳ làm giao diện website và click button hoàn thành
    [Arguments]    ${theme_name}=random
    ${theme_name}    run keyword if    '${theme_name}'=='random'     Chọn random tên 1 theme
    ${count}    get element count    ${tablist_theme}
    ${last}    evaluate    ${count}-1
    FOR    ${i}    IN RANGE    ${count}
        ${n}    evaluate    ${i} + 1
        log    (${tablist_theme})[${n}]
        wait element and click    (${tablist_theme})[${n}]
        ${check}    run keyword and return status    Scroll và click chọn mẫu giao diện    ${theme_name}
        exit for loop if    ${check}
        run keyword if     '${i}'=='${last}'    fail
    END
    scroll element into view    ${button_hoan_thanh}
    wait element and click      ${button_hoan_thanh}

Chờ load xong màn đồng bộ dữ liệu
    wait until element is not visible    ${title_dang_dong_bo_du_lieu}

Kiểm tra bắn ra newtab hiển thị toast website của bạn đã sẵn sàng
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    wait until element is visible       ${title_website_san_sang_xem_thu}

Scroll và click chọn mẫu giao diện
    [Arguments]    ${theme_name}
    wait until page contains element    //p[text()='${theme_name}']
    scroll element into view    //p[text()='${theme_name}']
    wait element and click    //p[text()='${theme_name}']

Kiểm tra hiển thị và tắt popup nâng cấp website với 200 mẫu giao diện mới
    ${check}    run keyword and return status    page should contain element    ${popup_nang_cap_website}
    run keyword if    '${check}'=='True'    click element using js    ${checkbox_khong_hien_thi_lai_lan_sau}
    run keyword if    '${check}'=='True'    click element using js    ${button_dong}

Kiểm tra hiển thị và tắt popup tạo nhiều trang & sắp xếp nội dung dễ dàng
    ${check}    run keyword and return status    page should contain element    ${popup_tao_nhieu_trang}
    run keyword if    '${check}'=='True'    click element using js    ${button_close_popup_tao_nhieu_trang}

Kiểm tra hiển thị và tắt popup 94% shop có lượt truy cập cao
    ${check}    run keyword and return status    page should contain element    ${popup_94%_shop_co_luot_truy_cap_cap}
    run keyword if    '${check}'=='True'    click element using js    ${button_close_popup_94%}

Click button xem website và kiểm tra kích hoạt website thành công
    Kiểm tra có popup new feature và đóng popup
    reload page
    wait until page finish loading
    Kiểm tra hiển thị và tắt popup tạo nhiều trang & sắp xếp nội dung dễ dàng
    wait element and click    ${button_xem_website}
    Switch sang tab trình duyệt vừa mở
    page should not contain element    ${title_website_dang_o_che_do_xem_thu}
    wait until element is visible    ${section_header_tren_theme}













