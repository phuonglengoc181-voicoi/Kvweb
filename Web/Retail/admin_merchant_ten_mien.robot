*** Settings ***
Resource    ../../Common/Lib/import.robot
Resource    ../../Api/import_api.robot
*** Keywords ***
Check hiển thị đúng UI tên miền
    page should contain element     ${title_gioi_thieu_ten_mien}
    page should contain element     ${title_ten_mien_hien_tai}
    page should contain element     ${button_thay_doi_ten_mien_hien_tai}
#    page should contain element     ${anh_quang_cao_ten_mien}

Lấy current URL
    ${current_url}    Get current URL
    set test variable    ${current_url}    ${current_url}

Kiểm tra hiển thị đúng tên miền mặc định
    [Arguments]    ${default_domain}
    ${domain}       get text    ${link_ten_mien}
    should contain    ${default_domain}    ${domain}

Click tên miền hiện tại
    wait element and click      ${link_ten_mien}

Kiểm tra click tên miền hiện tại sẽ mở trên tab mới
    [Arguments]    ${current_url}
    Click tên miền hiện tại
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    ${url}    Get current URL
    should be equal    ${current_url}   ${url}

Random tên miền
    ${random}  generate random string    10    [LETTERS]
    ${ten_mien}    catenate    ${random}.tami.vn
    [Return]    ${ten_mien}

Thay đổi tên miền
    [Arguments]    ${domain}=random
    run keyword and ignore error    wait element and click    ${button_thay_doi_ten_mien_hien_tai}
    ${ten_mien}    Random tên miền
    ${ten_mien_moi}    set variable if     '${domain}'!='random'     ${domain}    ${ten_mien}
    wait element and input text         ${input_nhap_ten_mien_cua_ban}      ${ten_mien_moi}
    wait element and click              ${button_tiep_tuc}

Click button thay đổi tên miền hiện tại và chọn thay đổi tên miền free
    wait element and click         ${button_thay_doi_ten_mien_hien_tai}
    ${check}    run keyword and return status    page should contain element    ${popup_canh_bao_thay_doi_ten_mien}
    run keyword if    ${check}    click element    ${button_thay_doi_tren_popup_doi_ten_mien}
    wait element and click         ${button_thay_doi_ten_mien_free}

Click button thay đổi tên miền hiện tại và chọn thay đổi tên miền bạn đã sở hữu
    wait element and click         ${button_thay_doi_ten_mien_hien_tai}
    ${check}    run keyword and return status    page should contain element    ${popup_canh_bao_thay_doi_ten_mien}
    run keyword if    ${check}    click element    ${button_thay_doi_tren_popup_doi_ten_mien}
    wait element and click         ${button_thay_doi_ten_mien_da_so_huu}

Nhập vào textbox tên miền đã sở hữu và ấn tiếp tục
    [Arguments]    ${ten_mien_da_so_huu}
    wait element and input text     ${input_textbox_ten_mien_da_so_huu}    ${ten_mien_da_so_huu}
    wait element and click    ${button_tiep_tuc}

Kiểm tra đã hiển thị được ip custom ở admin merchant và ấn kết nối
    [Arguments]    ${ip_custom}
    page should contain element    //p[text()='IP hiện tại']/parent::div/following-sibling::div//p[text()='${ip_custom}']
    wait element and click      ${button_ket_noi}

Chờ đến khi hệ thống kết nối xong tên miền mặc định với domain custom
    FOR    ${i}    IN RANGE    ${retry}
        ${check1}    run keyword and return status    wait until page contains element    ${text_kh_co_the_truy_cap_website}    30s
        ${check2}    run keyword and return status    wait until page contains element    ${text_ket_noi_ko_thanh_cong}         10s
        exit for loop if    ${check1}
        run keyword if      ${check2}    fail
    END

Thay đổi tên miền miễn phí gicungban.vn do Kiotviet cung cấp
    wait element and click    ${button_ket_noi_gicungban.vn}
    wait until page contains element    ${popup_ket_noi_thanh_cong}

Get tên miền vừa kết nối trên popup thông báo kết nối thành công
    ${ten_mien}    wait element and get text    ${ten_mien_vua_ket_noi_tren_popup}
    ${ten_mien}    catenate    https://${ten_mien}/
    set test variable    ${ten_mien}    ${ten_mien}
    [Return]    ${ten_mien}

Click button xem website trên popup và Kiểm tra website đã được thay đổi tên miền
    ${ten_mien}     Get tên miền vừa kết nối trên popup thông báo kết nối thành công
    wait element and click    ${button_xem_website}
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    ${url}    Get current URL
    run keyword if    '${environment}'=='production'    should be equal    https://${RETAILER_NAME}.gicungban.vn/   ${url}
    ...    ELSE    should be equal    https://${RETAILER_NAME}.stg.gicungban.vn/   ${url}

Kiểm tra UI tên miền : xuất hiện tên miền hiện tại là tên miền vừa kết nối
    [Arguments]    ${ten_mien}
    @{windows}                          get window handles
    switch window                       ${windows}[0]
    wait element and click              ${button_xong_tren_popup_doi_ten_mien}
    wait until page contains element    ${title_ten_mien_mac_dinh}
    ${domain}    Get Element Attribute    ${ten_mien_hien_tai}    href
    should be equal    ${domain}    ${ten_mien}

Kiểm tra khi thay đổi tên website thì đề xuất tên miền thay đổi theo
    [Arguments]    ${ten_web}=random
    ${random}    generate random string    10     [LETTERS][NUMBERS]
    ${ten_web}    set variable if     '${ten_web}'!='random'     ${ten_web}    ${random}
    Press Keys      ${input_textbox_domain}      CTRL+a
    sleep    1s
    press keys    None    BACKSPACE
    input text      ${input_textbox_domain}    ${ten_web}
    page should contain element     //p[text()="${ten_web}"]/p[contains(normalize-space(),"gicungban.vn")]

Check hiển thị đúng UI phần tên miền miễn phí do Kiotviet cung cấp
    page should contain element    ${title_ten_mien_mien_phi_do_kiotviet_cung_cap}
    page should contain element    ${chu_thich_nhap_ten_mien}
    page should contain element    ${title_de_xuat}
    page should contain element    ${title_mien_phi}
    page should contain element    ${anh_minh_hoa_domain_free}
    page should contain element    ${domain_gicungban.vn}
    page should contain element    ${domain_nhathuocchoban.vn}
    page should contain element    ${domain_myphamuytin.vn}
    page should contain element    ${domain_thoitrangonline.vn}
    page should contain element    ${domain_foodtuoi.com}
    page should contain element    ${domain_thucphamtuoisach.com}
    page should contain element    ${domain_danhchobe.vn}
    page should contain element    ${input_textbox_domain}
    page should contain element    ${input_textbox_subdomain_defaut}

Gỡ tên miền
    wait element and click      ${button_go_ten_mien}
    wait until page contains element    ${popup_go_ten_mien}
    wait element and click      ${button_go_ten_mien}
*** Variables ***
${popup_canh_bao_thay_doi_ten_mien}                 //p[contains(text(),"Website của bạn sẽ không thể sử dụng địa chỉ")]
${anh_minh_hoa_domain_free}                         //img[@src="${URL_CDN}/public/${environment}/admin-merchant/static/media/domain-sample.f2a08358d46ff693912f.png"]
${input_textbox_domain}                             //input[@placeholder]
${input_textbox_ten_mien_da_so_huu}                 //input[@name='domain']
${input_textbox_subdomain_defaut}                   //input[@placeholder and @value="${RETAILER_NAME}"]
${title_de_xuat}                                    //p[text()="Đề xuất"]
${title_mien_phi}                                   //p[text()="Miễn phí"]
${title_ten_mien_mien_phi_do_kiotviet_cung_cap}     //p[text()="Tên miền miễn phí do Kiotviet cung cấp" and @texttype="text16S"]
${chu_thich_nhap_ten_mien}                          //p[text()="Tên miền phải từ 3 - 63 ký tự, không chứa dấu, khoảng trắng và ký tự đặc biệt"]
${button_thay_doi_ten_mien_free}                    //*[@alt="Tên miền miễn phí"]
${button_thay_doi_ten_mien_da_so_huu}               //*[@alt="Tên miền tự chọn"]
${title_gioi_thieu_ten_mien}                        //p[text()="Tạo tên miền cá nhân để nâng cao khả năng tìm thấy trang web của bạn với khách hàng"]
${title_ten_mien_hien_tai}                          //p[text()="Tên miền hiện tại:"]
${title_ten_mien_mac_dinh}                          //p[text()="Tên miền mặc định:"]
${input_nhap_ten_mien_cua_ban}                      //input[@placeholder="Ví dụ là: tenmienabc.com"]
${button_thay_doi_ten_mien_hien_tai}                //button[text()="Thay đổi tên miền hiện tại"]
${anh_quang_cao_ten_mien}                           //img[@src="https://cdn.kiotvietweb.vn/public/production/admin-merchant/static/media/contact-banner-pc.67747e6abe03fcd0088c.png"]
${link_ten_mien}                                    //*[text()="Tên miền hiện tại:"]/following-sibling::div//a
${button_tiep_tuc}                                  //button[text()="Tiếp tục"]
${button_ket_noi}                                   //button[text()="Kết nối"]
${button_go_ten_mien}                               (//button[text()="Gỡ tên miền"])[last()]
${domain_gicungban.vn}                              (//p[contains(normalize-space(),"gicungban.vn")])[last()]
${domain_nhathuocchoban.vn}                         (//p[contains(normalize-space(),"nhathuocchoban.vn")])[last()]
${domain_myphamuytin.vn}                            (//p[contains(normalize-space(),"myphamuytin.vn")])[last()]
${domain_thoitrangonline.vn}                        (//p[contains(normalize-space(),"thoitrangonline.vn")])[last()]
${domain_foodtuoi.com}                              (//p[contains(normalize-space(),"foodtuoi.com")])[last()]
${domain_thucphamtuoisach.com}                      (//p[contains(normalize-space(),"thucphamtuoisach.com")])[last()]
${domain_danhchobe.vn}                              (//p[contains(normalize-space(),"danhchobe.vn")])[last()]
${button_ket_noi_gicungban.vn}                      (//p[contains(normalize-space(),"gicungban.vn")])[last()]/parent::*/parent::*/following-sibling::*/button
${popup_ket_noi_thanh_cong}                         //p[text()="Kết nối thành công"]
${button_xem_website}                               //button[text()="Xem website"]
${button_thay_doi_tren_popup_doi_ten_mien}          //button[text()='Thay đổi']
${button_xong_tren_popup_doi_ten_mien}              //button[text()='Xong']
${ten_mien_hien_tai}                                //p[text()='Tên miền hiện tại:']/following-sibling::div/div/a
${ten_mien_vua_ket_noi_tren_popup}                  //button[text()="Xem website"]/preceding-sibling::div/p
${text_kh_co_the_truy_cap_website}                  //p[text()="Khách hàng có thể truy cập website từ “tên miền mặc định” và “tên miền hiện tại”"]
${text_ket_noi_ko_thanh_cong}                       //p[text()='Kết nối tên miền không thành công. Vui lòng liên hệ hotline ']
${popup_go_ten_mien}                                //p[text()="Bạn có chắc muốn gỡ tên miền hiện tại"]
