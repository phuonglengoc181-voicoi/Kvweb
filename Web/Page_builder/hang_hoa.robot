*** Settings ***
Resource    ../../Common/Lib/import.robot
Resource    ../Retail/theme.robot
Resource    ../Retail/kvpos.robot

*** Keywords ***
Click button thay đổi bố cục hiển thị
    wait until page finish loading
    wait element and click    ${button_thay_doi_bo_cuc_hien_thi}
    wait until element is visible    ${title_chon_bo_cuc}

Chọn bố cục hiển thị là nhóm hàng hóa 1
    run keyword and ignore error    Click button thay đổi bố cục hiển thị
    wait element and click    ${nhom_hh_1}

Chọn bố cục hiển thị là nhóm hàng hóa 2
    run keyword and ignore error    Click button thay đổi bố cục hiển thị
    wait element and click    ${nhom_hh_2}

Chọn bố cục hiển thị là nhóm hàng hóa 3
    run keyword and ignore error    Click button thay đổi bố cục hiển thị
    wait element and click    ${nhom_hh_3}

Chọn bố cục hiển thị là nhóm hàng hóa 4
    run keyword and ignore error    Click button thay đổi bố cục hiển thị
    wait element and click    ${nhom_hh_4}

Chọn bố cục hiển thị là nhóm hàng hóa 5
    run keyword and ignore error    Click button thay đổi bố cục hiển thị
    wait element and click    ${nhom_hh_5}

Chọn bố cục hiển thị là nhóm hàng hóa 6
    run keyword and ignore error    Click button thay đổi bố cục hiển thị
    wait element and click    ${nhom_hh_6}

Chọn bố cục hiển thị là nhóm hàng hóa 7
    run keyword and ignore error    Click button thay đổi bố cục hiển thị
    wait element and click    ${nhom_hh_7}

Chọn bố cục hiển thị là nhóm hàng hóa 8
    run keyword and ignore error    Click button thay đổi bố cục hiển thị
    wait element and click    ${nhom_hh_8}

Chọn số lượng nhóm hàng hóa hiển thị
    [Arguments]    ${so_luong}=random
    ${random}    Evaluate          random.sample((5, 10, 15), 1)    random
    ${random}    set variable      ${random}[0]
    ${so_luong}     set variable if    '${so_luong}'=='random'    ${random}     ${so_luong}
    set test variable    ${so_luong}    ${so_luong}
    wait element and click    ${sl_hien_thi}
    mouse over                //li[text()='${so_luong} nhóm hàng']
    wait element and click    //li[text()='${so_luong} nhóm hàng']

Click button thiết lập nhóm hàng hóa
    wait element and click          ${button_thiet_lap_nhom_hang_hoa}

*** Variables ***
${button_pb_productlist_back}                   //*[text()='Hàng hoá']/preceding-sibling::button
${button_thiet_lap_nhom_hang_hoa}               //button[text()=' Thiết lập nhóm hàng hoá']
${button_thay_doi_bo_cuc_hien_thi}              //button[text()='Thay đổi']
${nhom_hh_1}                                    //*[text()='Nhóm hàng hóa 1']
${nhom_hh_2}                                    //*[text()='Nhóm hàng hóa 2']
${nhom_hh_3}                                    //*[text()='Nhóm hàng hóa 3']
${nhom_hh_4}                                    //*[text()='Nhóm hàng hóa 4']
${nhom_hh_5}                                    //*[text()='Nhóm hàng hóa 5']
${nhom_hh_6}                                    //*[text()='Nhóm hàng hóa 6']
${nhom_hh_7}                                    //*[text()='Nhóm hàng hóa 7']
${nhom_hh_8}                                    //*[text()='Nhóm hàng hóa 8']
${sl_hien_thi}                                  //div[contains(text(),'nhóm hàng')]
${title_chon_bo_cuc}                            //p[text()='Chọn bố cục']
