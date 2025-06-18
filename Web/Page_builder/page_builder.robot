*** Settings ***
Resource    ../../Common/Lib/import.robot
Resource    ../Retail/theme.robot
Resource    ../../Api/api_merchants.robot
Resource    ../../Api/Fnb/api_access_fnb.robot

*** Variables ***
${button_bat_noi_dung}                          //*[text()='Bật nội dung']
${title_chon_mau_sac_chu_de}                    //*[text()='Chọn màu sắc chủ đề:']
${title_cai_dat_chung}                          //p[text()='Cài đặt chung']
${mau_chu_de_dau_tien}                          //*[text()='Chọn màu sắc chủ đề:']/following-sibling::*[1]/div[1]
${button_xem_truoc}                             //button[text()='Xem trước']
${button_xuat_ban}                              //button[text()='Xuất bản']
${button_ap_dung}                               //button[text()='Áp dụng']
${button_tiep_tuc_chinh_sua}                    //button[text()='Tiếp tục chỉnh sửa']
${button_PC}                                    //button[text()='Áp dụng']/ancestor::div[3]/preceding-sibling::div//button[1]
${button_mobile}                                //button[text()='Áp dụng']/ancestor::div[3]/preceding-sibling::div//button[2]
${title_chinh_sua_giao_dien}                    //p[text()='Chỉnh sửa giao diện']
${popup_ap_dung_thanh_cong}                     //*[text()='Áp dụng thành công']
${link_xem_website}                             //*[text()='Áp dụng thành công']/parent::*/following-sibling::*//a[@href="${website}"]
${button_close_popup_ap_dung_thanh_cong}        //*[text()='Áp dụng thành công']/parent::div/preceding-sibling::div/button
${menu_banner_top}                              //*[text()='Banner top']
${menu_dau_trang}                               //*[text()='Đầu trang']
${menu_banner_chinh}                            //*[text()='Banner chính']
${menu_dich_vu}                                 //*[text()='Dịch vụ']
${menu_nhom_hang_hoa}                           //*[text()='Nhóm hàng hóa']
${menu_hang_hoa}                                //*[text()='Hàng hóa']
${menu_hang_hoa_noi_bat}                        //*[text()='Hàng hóa nổi bật']
${menu_gioi_thieu}                              //*[text()='Giới thiệu']
${menu_banner_phu}                              //*[text()='Banner phụ']
${menu_logo_thuong_hieu}                        //*[text()='Logo thương hiệu']
${menu_thu_vien_anh}                            //*[text()='Thư viện ảnh']
${menu_danh_gia}                                //*[text()='Đánh giá']
${menu_bai_viet}                                //*[contains(text(),'Nội dung')]/parent::div/following-sibling::*//*[text()='Bài viết']
${menu_chan_trang}                              //*[text()='Chân trang']
${menu_hang_phong_va_phong}                     //*[text()='Hạng phòng & Phòng']
${menu_tien_ich}                                //*[text()='Tiện ích']
${menu_video}                                   //*[text()='Video']
${iframe_pb_preview}                            //iframe[@id='frameEle']
${iframe_pb_preview_fullwidth}                  //iframe[@id='frameEle' and @width="100%"]
${iframe_pb_preview_fixwidth}                   //iframe[@id='frameEle' and @width="98%"]
${button_xem_website}                           //button[text()='Xem Website']
${link_website_tren_popup}                      //p[text()='Áp dụng thành công']/parent::div/following-sibling::div//a[@href]
${button_sao_chep_link_website_tren_popup_ap_dung_thanh_cong}    //div[@aria-label="Sao chép"]
${tab_kho_anh_mau}                              //button[text()='Kho ảnh mẫu']
${tab_anh_cua_toi}                              //button[text()='Ảnh của tôi']
${tab_mau_thiet_ke_banner}                      //button[text()='Mẫu thiết kế Banner']
${button_tai_anh}                               (//div[text()='Tải ảnh'])[1]
${anh_unsplash_1}                               (//div[contains(@id,'unsplash')]//img)[1]
${button_su_dung_anh}                           //button[text()='Sử dụng ảnh']
${title_popup_cat_anh}                          //*[text()='Cắt ảnh']
${button_luu}                                   //*[text()='Lưu']
${button_huy}                                   //*[text()='Hủy']
${background_color_saturation}                  //div[@class="rcp-saturation"]
${mau_nen}                                      //*[text()='Chọn màu']/parent::div/preceding-sibling::div
${input_textbox_nhap_ma_hex}                    //*[text()='HEX']/preceding-sibling::input
${button_chon_mau_nen}                          //button[text()='Chọn màu']
${dropdown_button_mau_nen}                      //p[text()='Màu nền']/following-sibling::div/button
${button_pb_topbanner_back}                     //*[text()='Banner top']/preceding-sibling::button
${button_pb_header_back}                        //*[text()='Đầu trang']/preceding-sibling::button
${button_pb_banner_chinh_back}                  //*[text()='Banner chính']/preceding-sibling::button
${button_pb_subbanner_back}                     //*[text()='Banner phụ']/preceding-sibling::button
${button_pb_chan_trang_back}                    //*[text()='Chân trang']/preceding-sibling::button
${button_pb_dich_vu_back}                       //*[text()='Dịch vụ']/preceding-sibling::button
${button_pb_introduction_back}                  //*[text()='Giới thiệu']/preceding-sibling::button
${button_pb_productlist_back}                   //*[text()='Hàng hóa']/preceding-sibling::button
${button_pb_featuredproduct_back}               //*[text()='Hàng hóa nổi bật']/preceding-sibling::button
${button_pb_thuong_hieu_back}                   //*[text()='Thương hiệu']/preceding-sibling::button
${button_pb_nhom_hang_hoa_back}                 //*[text()='Nhóm hàng hóa']/preceding-sibling::button
${button_luu_nhap}                              //*[text()='Lưu nháp']/parent::button[not(@disabled)]
${toast_luu_nhap_thanh_cong}                    //p[text()='Lưu nháp thành công']
${button_back_chon_bo_cuc}                      //*[text()='Chọn bố cục']/preceding-sibling::button
${button_pb_thu_vien_anh_back}                  //*[text()='Thư viện ảnh']/preceding-sibling::button
${button_pb_danh_gia_back}                      //*[text()='Đánh giá']/preceding-sibling::button
${button_pb_bai_viet_back}                      //*[text()='Bài viết']/preceding-sibling::button
${button_pb_hang_phong_va_phong_back}           //*[text()='Hạng phòng & Phòng']/preceding-sibling::button
${button_pb_tien_ich_back}                      //*[text()='Tiện ích']/preceding-sibling::button
${button_pb_video_back}                         //*[text()='Video']/preceding-sibling::button
${toggle_banner_top}                            //*[text()='Banner top']/ancestor::div[@role="button"]/following-sibling::div//input
${xpath_banner_top_iframe_status_on}            //div[@id="section-banner-top"]/div[2]
${banner_top_in_iframe_pb_preview}              //div[@id="section-banner-top"]
${button_close_popup_chon_hinh_anh}             //*[text()='Chọn hình ảnh']/following-sibling::button
${button_da_hieu_tren_popup_AI}                 //*[text()='Đã hiểu']
${popup_thay_doi_cua_ban_chua_duoc_luu}         //*[text()='Thay đổi của bạn chưa được lưu']
${button_thoat_ma_khong_luu}                    //*[text()='Thoát mà không lưu']
${button_luu_ban_nhap}                          //*[text()='Lưu bản nháp']
${button_X_dong_popup}                          //*[text()='Thay đổi của bạn chưa được lưu']/following-sibling::button
${button_them_noi_dung}                         //button[text()='Thêm nội dung']
${title_chon_noi_dung}                          //*[text()='Chọn nội dung']
${bo_cuc_header_5_on_website}                   //div[@data-section-name="Header9"]
${button_x_header_5_retail_on_website}          (//div[contains(@data-section-name,"Header")]//button)[1]
${button_mau}                                   //p[text()='Màu']
*** Keywords ***
Đi đến page builder
    run keyword if    '${platform}'=='fnb'    Đi đến page builder FnB    ELSE    Đi đến page builder Retail/Hotel/Salon

Đi đến page builder Retail/Hotel/Salon
    ${token}    remove string    ${bearertoken}    Bearer    ${SPACE}
    ${current_theme_id}    Get current theme id
    ${theme_code}    Get current theme code
    ${merchant_id}    Get merchant id
    ${branch_id_theme}    Get branch id theme
    Mở website    ${URL_ADMIN_MERCHANT}/preview-v2/${current_theme_id}?platform=${platform}&preview=false&id=${current_theme_id}&code_theme=${theme_code}&access_token=${token}&merchantId=${merchant_id}&branchId=${branch_id_theme}&is_sample=false    ${browser}
    FOR     ${i}    IN RANGE    ${retry}
        ${check}    run keyword and return status    wait until element is visible    ${menu_dau_trang}
        run keyword if    '${check}'=='False'    reload page
        exit for loop if    ${check}
    END

Đi đến page builder FnB
    Get accessToken login by FnB as suite variable    admin
    ${token}    remove string    ${access_token}    Bearer    ${SPACE}
    ${current_theme_id}    Get current theme id
    ${theme_code}    Get current theme code
    Mở website    ${URL_ADMIN_MERCHANT}/preview-v2/${current_theme_id}?platform=${platform}&preview=false&id=${current_theme_id}&code_theme=${theme_code}&access_token=${token}    ${browser}
    FOR     ${i}    IN RANGE    ${retry}
        ${check}    run keyword and return status    wait until element is visible    ${menu_dau_trang}
        run keyword if    '${check}'=='False'    reload page
        exit for loop if    ${check}
    END

Click button bật nội dung
    wait element and click    ${button_bat_noi_dung}
    wait until element is not visible    ${button_bat_noi_dung}

Click button thêm nội dung
    wait element and click    ${button_them_noi_dung}
    wait until element is visible    ${title_chon_noi_dung}

Click màu sắc chủ đề đầu tiên
    wait element and click    ${mau_chu_de_dau_tien}

Click button xem trước
    wait until page finish loading
    wait element and click    ${button_xem_truoc}

Click button xuất bản
    wait element and click    ${button_xuat_ban}

Click menu banner top
    wait element and click           ${menu_banner_top}
    wait until element is visible    ${button_pb_topbanner_back}        30s

Hover vào banner top hiển thị toggle On/off
    mouse over   ${menu_banner_top}
    page should contain element    ${toggle_banner_top}

Tắt toggle On/off Banner top, kiểm tra màn preview không hiển thị pattern
    select frame    ${iframe_pb_preview}
    ${check}    run keyword and return status    page should contain element    ${xpath_banner_top_iframe_status_on}
    unselect frame
    mouse over    ${menu_banner_top}
    run keyword if    ${check}    click element    ${toggle_banner_top}
    select frame    ${iframe_pb_preview}
    page should not contain element    ${xpath_banner_top_iframe_status_on}
    unselect frame

Bật toggle On/off Banner top, kiểm tra màn preview hiển thị pattern
    select frame    ${iframe_pb_preview}
    ${check}    run keyword and return status    page should not contain element    ${xpath_banner_top_iframe_status_on}
    unselect frame
    mouse over    ${menu_banner_top}
    run keyword if    ${check}    click element    ${toggle_banner_top}
    select frame    ${iframe_pb_preview}
    page should contain element    ${xpath_banner_top_iframe_status_on}
    unselect frame

Kiểm tra màn preview hiển thị khung chứa section
    [Arguments]    ${section_name}
    ${section_name}    convert to upper case    ${section_name}
    select frame    ${iframe_pb_preview}
    ${value}    Get CSS Property Value    //p[text()='${section_name}']/parent::div/parent::div    border
    should not contain    ${value}    0px
    unselect frame

Kiểm tra Màn Xem trước không hiển thị Banner top
    select frame    ${iframe_pb_preview}
    page should not contain element    ${xpath_banner_top_iframe_status_on}
    unselect frame

Kiểm tra Màn Xem trước hiển thị Banner top
    select frame    ${iframe_pb_preview}
    page should contain element    ${xpath_banner_top_iframe_status_on}
    unselect frame

Click button đã hiểu trên popup AI
    run keyword and ignore error    wait element and click    ${button_da_hieu_tren_popup_AI}    5s

Click menu đầu trang
    wait element and click           ${menu_dau_trang}
    wait until element is visible    ${button_pb_header_back}           30s
    wait until page finish loading

Click menu banner chính
    wait element and click           ${menu_banner_chinh}
    wait until element is visible    ${button_pb_banner_chinh_back}     30s
    wait until page finish loading

Click menu nhóm hàng hóa
    wait element and click           ${menu_nhom_hang_hoa}
    wait until element is visible    ${button_pb_nhom_hang_hoa_back}    30s
    wait until page finish loading

Click menu hàng hóa
    wait element and click           ${menu_hang_hoa}
    wait until element is visible    ${button_pb_productlist_back}      30s
    wait until page finish loading

Click menu hàng hóa nổi bật
    wait element and click           ${menu_hang_hoa_noi_bat}
    wait until element is visible    ${button_pb_featuredproduct_back}      30s
    wait until page finish loading

Click menu giới thiệu
    wait element and click           ${menu_gioi_thieu}
    wait until element is visible    ${button_pb_introduction_back}     30s
    Click button đã hiểu trên popup AI
    wait until page finish loading

Click menu dịch vụ
    wait element and click           ${menu_dich_vu}
    wait until element is visible    ${button_pb_dich_vu_back}          30s
    Click button đã hiểu trên popup AI
    wait until page finish loading

Click menu banner phụ
    wait element and click           ${menu_banner_phu}
    wait until element is visible    ${button_pb_subbanner_back}        30s
    wait until page finish loading

Click menu logo thương hiệu
    wait element and click           ${menu_logo_thuong_hieu}
    wait until element is visible    ${button_pb_thuong_hieu_back}      30s
    wait until page finish loading

Click menu thư viện ảnh
    wait element and click           ${menu_thu_vien_anh}
    wait until element is visible    ${button_pb_thu_vien_anh_back}      30s
    wait until page finish loading

Click menu đánh giá
    scroll element into view         ${menu_danh_gia}
    wait element and click           ${menu_danh_gia}
    wait until element is visible    ${button_pb_danh_gia_back}      30s
    Click button đã hiểu trên popup AI
#    wait until page finish loading

Click menu bài viết
    scroll element into view         ${menu_bai_viet}
    wait element and click           ${menu_bai_viet}
    wait until element is visible    ${button_pb_bai_viet_back}      30s
    wait until page finish loading

Click menu chân trang
    scroll element into view         ${menu_chan_trang}
    wait element and click           ${menu_chan_trang}
    wait until element is visible    ${button_pb_chan_trang_back}       30s
    wait until page finish loading

Click menu Hạng phòng và phòng
    wait element and click           ${menu_hang_phong_va_phong}
    wait until element is visible    ${button_pb_hang_phong_va_phong_back}       30s
    wait until page finish loading

Click menu Tiện ích
    wait element and click           ${menu_tien_ich}
    wait until element is visible    ${button_pb_tien_ich_back}       30s
    wait until page finish loading

Click menu Video
    wait element and click           ${menu_video}
    wait until element is visible    ${button_pb_video_back}       30s
    wait until page finish loading
    
Click button back trong phần chọn bố cục
    wait element and click    ${button_back_chon_bo_cuc}

Click button lưu nháp
    ${check}    run keyword and return status    click element using js           ${button_luu_nhap}
    run keyword if    ${check}      wait until element is visible        ${toast_luu_nhap_thanh_cong}    30s
    run keyword if    ${check}      wait until element is visible        ${title_cai_dat_chung}          30s

Click button áp dụng trong page builder
    FOR    ${i}    IN RANGE    ${retry}
        sleep    0.5s
        click element using js    ${button_ap_dung}
        ${check}    run keyword and return status    wait until page contains element    ${popup_ap_dung_thanh_cong}    5s
        exit for loop if    ${check}
        run keyword if     '${i}'=='4'    fail    Không Áp dụng thành công
        reload page
        wait until page finish loading
    END

Kiểm tra hiển thị poppup Áp dụng thành công kèm button Xem website
    page should contain element    ${popup_ap_dung_thanh_cong}
    page should contain element    ${button_xem_website}

Kiểm tra hiển thị link website trong popup
    page should contain element    ${link_website_tren_popup}

Click button xem website sau khi áp dụng thành công
    Wait Element And Click      ${button_xem_website}
    @{windows}                          get window handles
    ${new_window}    Get From List    ${windows}    -1
    Switch Window    ${new_window}
    Kiểm tra website load giao diện thành công
    ${check}    run keyword and return status    element should be visible    ${bo_cuc_header_5_on_website}
    run keyword if    ${check}    wait element and click    ${button_x_header_5_retail_on_website}

Click button sao chép
    wait element and click    ${button_sao_chep_link_website_tren_popup_ap_dung_thanh_cong}

Tắt popup áp dụng thành công
    Wait Element And Click      ${button_close_popup_ap_dung_thanh_cong}
    wait until element is not visible    ${popup_ap_dung_thanh_cong}

Kiểm tra đang ở giao diện Page Builder
    page should contain element    ${title_cai_dat_chung}
    page should contain element    ${button_xem_truoc}
    page should contain element    ${button_ap_dung}
    wait until page contains element    ${iframe_pb_preview}    30s

Kiểm tra tính năng xem trước có hoạt động
    page should contain element     ${button_tiep_tuc_chinh_sua}
    page should not contain element    ${title_chinh_sua_giao_dien}

Click button tiếp tục chỉnh sửa
    wait element and click    ${button_tiep_tuc_chinh_sua}

Kiểm tra màn hình preview hiển thị fullwidth
    page should contain element    ${iframe_pb_preview_fullwidth}

Kiểm tra màn hình quay về màn thiết lập ban đầu khi click button tiếp tục chỉnh sửa
    page should contain element    ${iframe_pb_preview_fixwidth}

Kiểm tra tính năng button preview page builder giao diện PC
    unselect frame
    wait element and click    ${button_PC}
    select frame    ${iframe_pb_preview}
    wait until page contains element    ${header_pattern}
    ${width_pc}    Get CSS Property Value      ${header_pattern}      width
    ${check1}    run keyword and return status    should contain    ${width_pc}    1550px
    ${check2}    run keyword and return status    should contain    ${width_pc}    1566px
    run keyword if    '${check1}'=='Fasle'    AND    '${check2}'=='Fasle'    fail    Lỗi - kiểm tra lại width màn preview PC

Kiểm tra tính năng button preview page builder giao diện Mobile
    unselect frame
    wait element and click    ${button_mobile}
    select frame    ${iframe_pb_preview}
    wait until page contains element    ${header_pattern}
    ${width_mobile}    Get CSS Property Value      ${header_pattern}      width
    should contain    ${width_mobile}    426px

Kiểm tra hiển thị popup Chọn hình ảnh có đủ các tab và button Tải ảnh
    page should contain element    ${tab_kho_anh_mau}
    page should contain element    ${tab_anh_cua_toi}
    page should contain element    ${tab_mau_thiet_ke_banner}
    page should contain element    ${button_tai_anh}

Tắt popup Chọn hình ảnh
    wait element and click    ${button_close_popup_chon_hinh_anh}

Chọn và sử dụng ảnh unsplash 1 trong kho ảnh mẫu
    wait element and click               ${tab_kho_anh_mau}
    wait element and click               ${anh_unsplash_1}      60s
    wait until element is enabled        ${button_su_dung_anh}
    wait element and click               ${button_su_dung_anh}
    wait until element is visible        ${title_popup_cat_anh}
    sleep    5s
    wait element and click               ${button_luu}
    FOR    ${i}    IN RANGE    ${retry}
        ${check}    run keyword and return status    wait until element is not visible    ${title_popup_cat_anh}    30s
        exit for loop if    ${check}
        wait element and click    ${button_huy}
        wait element and click               ${anh_unsplash_1}
        wait element and click               ${button_su_dung_anh}
        wait element and click               ${button_luu}
    END

Random Hex Color
    ${hex}=    Evaluate    "#{:06x}".format(__import__('random').randint(0, 0xFFFFFF))
    [Return]   ${hex}

Chuyển mã HEX sang RGB
    [Arguments]    ${hex}
    ${hex}=    Evaluate    '${hex}'.replace('#', '')
    log    ${hex}
    ${r}=      Evaluate    int("${hex}"[0:2], 16)
    ${g}=      Evaluate    int("${hex}"[2:4], 16)
    ${b}=      Evaluate    int("${hex}"[4:6], 16)
    ${rgb}=    Set Variable    rgb(${r}, ${g}, ${b})
    [Return]   ${rgb}

Click button Màu
    wait element and click    ${button_mau}

Đổi màu nền
    ${check}    run keyword and return status    page should contain element    ${dropdown_button_mau_nen}
    ${value}    run keyword if    '${check}'    Get CSS Property Value      ${button_chon_mau_nen}    visibility
    run keyword if    '${value}'=='hidden'    wait element and click    ${dropdown_button_mau_nen}
    wait element and click    ${button_chon_mau_nen}
#    ${x}    Evaluate    random.sample(range(10, 30), 1)    random
#    ${y}    Evaluate    random.sample(range(10, 30), 1)    random
#    click element at coordinates    ${background_color_saturation}    ${x}[0]    ${y}[0]
    ${hex}    Random Hex Color
    ${rgb}    Chuyển mã HEX sang RGB    ${hex}
    Double Click Element    ${input_textbox_nhap_ma_hex}
    Press Keys      ${input_textbox_nhap_ma_hex}      CTRL+a
    sleep    1s
    press keys    None    BACKSPACE
    capture page screenshot
    wait element and input text    ${input_textbox_nhap_ma_hex}     ${hex}
    capture page screenshot
    Sleep         1s
    Double Click Element    ${input_textbox_nhap_ma_hex}
    capture page screenshot
    press keys      ${input_textbox_nhap_ma_hex}    ENTER
    capture page screenshot
    ${background_color_pb}    Get CSS Property Value       ${mau_nen}       background-color
    ${rgb_new}    remove string    ${rgb}    rgba  rgb    (    )
    ${background_color_pb_new}    remove string    ${background_color_pb}    rgba  rgb    (    )
    should contains    ${background_color_pb_new}    ${rgb_new}
    set test variable    ${background_color_pb}    ${background_color_pb}
    Press Keys    None   ESC

Kiểm tra ở màn preview màu sắc thay đổi theo màu đã chọn
    [Arguments]     ${location}   ${attribute}    ${mau_nen_trong_pb}
    select frame    ${iframe_pb_preview}
    ${color}     Get CSS Property Value       ${location}       ${attribute}    background-color
    should be equal    ${color}    ${mau_nen_trong_pb}
    unselect frame

Click Toggle bật/tắt menu điều hướng
    wait element and click    ${toggle_menu_dieu_huong}

Kiểm tra Toggle menu điều hướng đang bật thì click togger để tắt menu điều hướng
    ${check}    run keyword and return status    page should contain element    ${menu_dieu_huong_status_on}
    run keyword if    ${check}    Click Toggle bật/tắt menu điều hướng
    run keyword if    ${check}    wait until element is visible    ${menu_dieu_huong_status_off}

Kiểm tra Toggle menu điều hướng đang tắt thì click togger để bật menu điều hướng
    ${check}    run keyword and return status    page should contain element    ${menu_dieu_huong_status_off}
    run keyword if    ${check}    Click Toggle bật/tắt menu điều hướng
    run keyword if    ${check}    wait until element is visible    ${menu_dieu_huong_status_on}

Click button thêm điều hướng
    wait element and click              ${button_them_dieu_huong}
    wait until element is visible       ${title_popup_them_dieu_huong}

Nhập đường dẫn liên kết thêm điều hướng mới
    [Arguments]    ${link}
    Press Keys      ${input_textbox_duong_dan_lien_ket_menu_dieu_huong}      CTRL+a
    sleep    0.5s
    press keys    None    BACKSPACE
    wait element and input text    ${input_textbox_duong_dan_lien_ket_menu_dieu_huong}    ${link}

Nhập tên điều hướng mới
    [Arguments]    ${ten_dieu_huong}
    ${text}        generate random string      20    [LETTERS][NUMBERS]
    ${ten_dieu_huong}    set variable if     '${ten_dieu_huong}'!='random'      ${ten_dieu_huong}     ${text}
    Press Keys      ${input_textbox_ten_dieu_huong}      CTRL+a
    sleep    0.5s
    press keys    None    BACKSPACE
    wait element and input text    ${input_textbox_ten_dieu_huong}    ${ten_dieu_huong}
    [Return]     ${ten_dieu_huong}

Tick checkbox mở liên kết ở trang mới trong popup thêm liên kết điều hướng
    click element    ${checkbox_mo_lien_ket_o_trang_moi}
    page should contain element    ${checkbox_mo_lien_ket_o_trang_moi_checked}

Thêm điều hướng
    [Arguments]    ${ten_dieu_huong}=random     ${link}=https://dantri.com.vn/        ${open_new_tab}=true
    Scroll To Element By Xpath      ${button_them_dieu_huong}
    Click button thêm điều hướng
    Nhập đường dẫn liên kết thêm điều hướng mới    ${link}
    ${ten_dieu_huong}   Nhập tên điều hướng mới    ${ten_dieu_huong}
    run keyword if    '${open_new_tab}'=='true'    Tick checkbox mở liên kết ở trang mới trong popup thêm liên kết điều hướng
    wait element and click                         ${button_xong}
    wait until element is visible                  //p[text()='Menu điều hướng']/parent::div/parent::div/following-sibling::div//p[text()='${ten_dieu_huong}']
    set test variable    ${ten_dieu_huong}    ${ten_dieu_huong}
    set test variable    ${link}              ${link}

Sửa liên kết điều hướng
    [Arguments]    ${ten_dieu_huong_cu}      ${ten_dieu_huong_moi}=random        ${link}=https://kiotvietweb.vn/
    scroll element into view    ${button_them_dieu_huong}
    mouse over     //p[text()='Menu điều hướng']/parent::div/parent::div/following-sibling::div//p[text()='${ten_dieu_huong_cu}']
    wait element and click                         ${button_sua_dieu_huong}
    wait until element is visible                  ${popup_sua_dieu_huong}
    Nhập đường dẫn liên kết thêm điều hướng mới    ${link}
    ${ten_dieu_huong}   Nhập tên điều hướng mới    ${ten_dieu_huong_moi}
    wait element and click                         ${button_xong}
    wait until element is visible                  //p[text()='Menu điều hướng']/parent::div/parent::div/following-sibling::div//p[text()='${ten_dieu_huong}']
    set test variable    ${ten_dieu_huong}    ${ten_dieu_huong}
    set test variable    ${link}              ${link}

Xóa điều hướng
    [Arguments]    ${ten_dieu_huong}
    scroll element into view    ${button_them_dieu_huong}
    mouse over     //p[text()='Menu điều hướng']/parent::div/parent::div/following-sibling::div//p[text()='${ten_dieu_huong}']
    wait element and click              ${button_xoa_dieu_huong}
    wait until element is visible       ${popup_xoa_dieu_huong}
    wait element and click              ${button_xoa_tren_popup_dieu_huong}
    wait until element is not visible   //p[text()='Menu điều hướng']/parent::div/parent::div/following-sibling::div//p[text()='${ten_dieu_huong}']

Kiểm tra hiển thị popup "Thay đổi của bạn chưa được lưu" khi click button back
    page should contain element    ${popup_thay_doi_cua_ban_chua_duoc_luu}
    page should contain element    ${button_thoat_ma_khong_luu}
    page should contain element    ${button_luu_ban_nhap}

Ấn button X đóng popup và kiểm tra Popup sẽ đóng lại, các thiết lập được giữ nguyên
    wait element and click    ${button_X_dong_popup}
    wait until element is not visible    ${popup_thay_doi_cua_ban_chua_duoc_luu}

Ấn button Thoát mà không lưu và kiểm tra các thiết lập được hủy bỏ
    wait element and click    ${button_thoat_ma_khong_luu}
    wait until element is not visible    ${popup_thay_doi_cua_ban_chua_duoc_luu}
    wait until element is visible    ${title_cai_dat_chung}

Ấn vào Button Lưu nháp và kiểm tra hiển thị toast Lưu Nháp thành công
    wait element and click    ${button_luu_ban_nhap}
    wait until element is visible        ${toast_luu_nhap_thanh_cong}    30s
    wait until element is visible        ${title_cai_dat_chung}          30s

Kiểm tra link trên popup áp dụng thành công đã được sao chép
    #Paste URL in Address Bar
    Press Keys    NONE    CTRL+L    # Chọn thanh địa chỉ
    Press Keys    NONE    CTRL+V    # Dán URL từ clipboard
    Press Keys    NONE    ENTER     # Nhấn Enter để truy cập
    wait until page finish loading
    ${current_url}    get current url
    should contain    ${current_url}    ${website}

*** Variables ***
${title_menu_dieu_huong}                                    //p[text()='Menu điều hướng']
${toggle_menu_dieu_huong}                                   //div[contains(@aria-label,"menu điều hướng")]
${menu_dieu_huong_status_on}                                //div[@aria-label="Ẩn menu điều hướng"]
${menu_dieu_huong_status_off}                               //div[@aria-label="Hiển thị menu điều hướng"]
${button_them_dieu_huong}                                   //button[text()='Thêm điều hướng']
${title_popup_them_dieu_huong}                              //p[text()='Thêm liên kết điều hướng']
${input_textbox_duong_dan_lien_ket_menu_dieu_huong}         //input[@placeholder="Nhập đường dẫn liên kết (URL)"]
${input_textbox_ten_dieu_huong}                             //input[@placeholder="Nhập tên điều hướng hiển thị lên website"]
${checkbox_mo_lien_ket_o_trang_moi}                         //input[@name="open_new_tab"]
${checkbox_mo_lien_ket_o_trang_moi_checked}                 //input[@name="open_new_tab" and @checked]
${button_xong}                                              //button[text()='Xong']
${button_sua_dieu_huong}                                    //div[@aria-label="Sửa điều hướng"]
${button_xoa_dieu_huong}                                    //div[@aria-label="Xóa điều hướng"]
${popup_xoa_dieu_huong}                                     //p[text()='Xóa điều hướng']
${popup_sua_dieu_huong}                                     //p[text()='Sửa liên kết điều hướng']
${button_xoa_tren_popup_dieu_huong}                         //button[text()='Xóa']