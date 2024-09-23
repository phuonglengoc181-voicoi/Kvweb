*** Settings ***
#Resource           ../../../Common/Lib/import.robot
#Resource           ../../../Api/import_api.robot
Resource           ../../../Web/Retail/theme.robot
#Resource           ../../../Web/Retail/gio_hang.robot
#Resource           ../../../Web/Retail/xac_nhan_don_hang.robot
#Resource           ../../../Web/Kiot_viet/dang_nhap.robot
#Resource           ../../../Web/Retail/admin.robot
Resource           ../../../Api/api_thiet_lap_dong_bo_kvw.robot
Resource           ../../../Web/Page_builder/page_builder.robot
#Resource           ../../../Web/Page_builder/cai_dat_chung.robot
Resource           ../../../Web/Page_builder/dau_trang.robot
Suite Setup        run keyword    Get BearerToken as suite variable    admin

*** Variables ***
${ten_hh_ton_theo_chi_nhanh}        Hàng hóa tồn theo chi nhánh
${button_tim_kiem}                  //button[text()="Tìm kiếm"]
*** Test Cases ***
Kiểm tra đồng bộ tồn theo chi nhánh
    [Tags]    retail    dev    staging    live     branch_sync     branch_sync_01
    Mở website      ${website}    ${browser}
    Thiết lập hiển thị hàng hóa và đặt hàng     hien_thi_sl_co_san=true
    Kiểm tra website hiển thị header kiểu 1
    Tìm kiếm sản phẩm theo tên sản phẩm                                             ${ten_hh_ton_theo_chi_nhanh}
    Click sản phẩm tìm kiếm và kiểm tra hiển thị màn detail của sản phẩm            ${ten_hh_ton_theo_chi_nhanh}
    Lấy số lượng hàng hóa có sẵn trong màn chi tiết sản phẩm trước khi đổi chi nhánh
    Get chi nhánh đang đồng bộ website và chọn chi nhánh còn lại để đồng bộ website
    Kiểm tra số lượng tồn thay đổi sau khi đồng bộ sang chi nhánh khác              ${sl_ton_kho}
    [Teardown]    close all browsers

*** Keywords ***
Lấy số lượng hàng hóa có sẵn trong màn chi tiết sản phẩm trước khi đổi chi nhánh
    ${sl_ton_kho}    Lấy số lượng hàng hóa có sẵn trong màn chi tiết sản phẩm
    set test variable    ${sl_ton_kho}    ${sl_ton_kho}

Get chi nhánh đang đồng bộ website và chọn chi nhánh còn lại để đồng bộ website
    ${branch_sync_ref_id}    API get branch id chi nhánh đang đồng bộ website
    run keyword if    '${branch_sync_ref_id}'=='${branch_id_chi_nhanh_trung_tam}'    API chọn chi nhánh đồng bộ website    ${branch_id_chi_nhanh_yet_kieu}
...  ELSE      API chọn chi nhánh đồng bộ website    ${branch_id_chi_nhanh_trung_tam}

Kiểm tra số lượng tồn thay đổi sau khi đồng bộ sang chi nhánh khác
    [Arguments]    ${sl_ton_kho}
    FOR    ${i}    IN RANGE    ${retry}
        sleep    ${retry_interval}
        reload page
        wait until page finish loading
        ${sl_co_san}    Lấy số lượng hàng hóa có sẵn trong màn chi tiết sản phẩm
        ${check}    run keyword and return status    should not be equal    ${sl_ton_kho}    ${sl_co_san}
        exit for loop if    ${check}
        run keyword if     '${i}'=='4'    fail      số lượng sản phẩm tồn kho không thay đổi
    END

Kiểm tra website hiển thị header kiểu 1
    ${check}    run keyword and return status    page should contain element     ${button_tim_kiem}
    run keyword if    '${check}'=='False'    Chọn bố cục và kiểm tra hiển thị header là đầu trang kiểu 1

Chọn bố cục và kiểm tra hiển thị header là đầu trang kiểu 1
    Đi đến page builder
    Click menu đầu trang
    Chọn bố cục hiển thị là đầu trang kiểu 1
    Click button back trong phần chọn bố cục
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    page should contain element                      ${button_tim_kiem}