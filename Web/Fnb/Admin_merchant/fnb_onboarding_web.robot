*** Settings ***
Resource    ../../../Common/Lib/import.robot
Resource    ../../../Api/import_api.robot
Resource    ../../../Api/api_onboard_web.robot
Resource    admin_merchant_fnb.robot
*** Variables ***
@{list_theme_name_fnb}                              Nhà hàng Pizza      Quán bánh CookieLab     Quán cafe MOCHA     Quán nhậu chất      Nhà hàng Frittenwerk
${button_khoi_tao_ngay}                             //button[text()='Khởi tạo ngay']
${tour_guide_thiet_lap_chung}                       //p[text()='Tùy chỉnh thông tin hiển thị trên website của bạn: Liên hệ, tên miền, Bàn và mã QR, đơn vị tiền tệ, đa ngôn ngữ,...']
${button_tiep_tuc}                                  //button[text()='Tiếp tục']
${button_bo_qua}                                    //p[text()='Bỏ qua']
${popup_chuc_mung_website_khoi_tao_thanh_cong}      //p[text()='Website cửa hàng của bạn đã khởi tạo thành công']
${title_dang_dong_bo_du_lieu}                       //*[contains(text(),'Đang đồng bộ dữ liệu')]
${title_ban_dang_kinh_doanh_gi}                     //*[contains(text(),'Bạn đang kinh doanh gì?')]
${button_xem_website}                               //button[text()='Xem website']
${button_thiet_lap_website}                         //button[contains(text(),'Thiết lập website')]
${button_tiep_theo}                                 //button[text()='Tiếp theo']
${button_tiep_tuc}                                  //button[text()='Tiếp tục']
${title_chon_mau_giao_dien_ban_thich}               //*[contains(text(),'Chọn mẫu giao diện bạn thích')]
${button_tuy_chinh_tu_mau_co_san}                   //button[text()='Tùy chỉnh từ mẫu có sẵn']
${button_hoan_thanh}                                //button[text()='Hoàn thành']
*** Keywords ***
Reset merchant fnb về trạng thái chưa onboard
    [Arguments]    ${merchant_name}     ${platform}
    run keyword and ignore error     API reset merchant data    ${merchant_name}     ${platform}

Đi đến màn hình admin merchant FnB khi chưa onboard website
    [Arguments]    ${token}=${access_token}
    ${token}    remove string    ${token}    Bearer    ${SPACE}
    Open browser url       ${URL_ADMIN_MERCHANT}/fnb/sso?platform=fnb&code=${token}&website_url=null    ${browser}
    wait until page finish loading

Click button khởi tạo ngay
    Click element till it disappear    ${button_khoi_tao_ngay}

Click button tiếp theo ở màn hình 'Bạn đang kinh doanh gì?'
    wait until element is visible    ${title_ban_dang_kinh_doanh_gi}
    Click element till it disappear              ${button_tiep_tuc}
    wait until element is visible   ${button_tuy_chinh_tu_mau_co_san}

Click button tùy chỉnh từ mẫu có sẵn
    wait element and click    ${button_tuy_chinh_tu_mau_co_san}

Click button Hoàn thành
    wait element and click    ${button_hoan_thanh}

Click button tiếp theo ở màn hình nhập tên cửa hàng
    Click element till it disappear              ${button_tiep_theo}
    wait until element is visible   ${title_chon_mau_giao_dien_ban_thich}

Chọn random tên 1 theme fnb
    ${length}    get length    ${list_theme_name_fnb}
    ${i}    Evaluate    random.sample(range(0, ${length}), 1)    random
    ${i}    set variable    ${i}[0]
    ${theme_name}    set variable    ${list_theme_name_fnb}[${i}]
    [Return]    ${theme_name}

Chọn 1 theme fnb bất kỳ làm giao diện website
    ${theme_name}    Chọn random tên 1 theme fnb
    wait until element is visible    //p[text()='${theme_name}']
    wait element and click      //p[text()='${theme_name}']
    wait element and click    ${button_tiep_tuc}

Kiểm tra pass qua màn đồng bộ dữ liệu
    page should contain element       ${title_dang_dong_bo_du_lieu}
    wait until element is not visible       ${title_dang_dong_bo_du_lieu}    30s

Kiểm tra pass qua màn chúc mừng khởi tạo website thành công
    page should contain element             ${popup_chuc_mung_website_khoi_tao_thanh_cong}
    wait until element is not visible       ${popup_chuc_mung_website_khoi_tao_thanh_cong}    30s

Kiểm tra hiển thị popup website khởi tạo thành công
    ${check}    run keyword and return status    page should contain element        ${button_xem_website}
    run keyword if    '${check}'=='True'    wait element and click                  ${button_thiet_lap_website}

Kiểm tra hiển thị và bỏ qua hướng dẫn thiết lập chung
    ${check}    run keyword and return status    page should contain element     ${tour_guide_thiet_lap_chung}
    run keyword if    '${check}'=='True'    click element using js    ${button_bo_qua}

Kiểm tra kích hoạt website thành công
    wait until page finish loading
    wait until page does not contain element    ${button_thiet_lap_website}
    Click menu website của tôi
    Kiểm tra có popup new feature và đóng popup
    Click xem website trực tuyến
    Kiểm tra hiển thị sang màn website trực tuyến











