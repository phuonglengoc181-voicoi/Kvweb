*** Settings ***
Resource    ../../../Common/Lib/import.robot
Resource    ../../../Api/import_api.robot
Resource    ../../../Web/Retail/theme.robot
Resource    ../../../Web/Retail/gio_hang.robot
Resource    ../../../Web/Retail/xac_nhan_don_hang.robot
Resource    ../../../Web/Kiot_viet/dang_nhap.robot
Resource    ../../../Web/Retail/admin.robot
Resource    ../../../Api/api_thiet_lap_dong_bo_kvw.robot
Suite Setup        run keyword    Get BearerToken as suite variable    admin

*** Variables ***
${ten_hh_ton_theo_chi_nhanh}        Hàng hóa tồn theo chi nhánh
*** Test Cases ***
Kiểm tra đồng bộ tồn theo chi nhánh
    [Tags]    retail    dev    staging    live     branch_sync     branch_sync_01
    Mở website      ${website}    ${browser}
    Tìm kiếm sản phẩm theo tên sản phẩm                                             ${ten_hh_ton_theo_chi_nhanh}
    Click sản phẩm tìm kiếm và kiểm tra hiển thị màn detail của sản phẩm            ${ten_hh_ton_theo_chi_nhanh}
    Lấy số lượng hàng hóa có sẵn trong màn chi tiết sản phẩm
    Get chi nhánh đang đồng bộ website và chọn chi nhánh còn lại để đồng bộ website
    Kiểm tra số lượng tồn thay đổi sau khi đồng bộ sang chi nhánh khác              ${sl_ton_kho}
    [Teardown]    close all browsers

*** Keywords ***
Get chi nhánh đang đồng bộ website và chọn chi nhánh còn lại để đồng bộ website
    ${branch_sync_ref_id}    API get branch id chi nhánh đang đồng bộ website
    run keyword if    '${branch_sync_ref_id}'=='${branch_id_chi_nhanh_trung_tam}'    API chọn chi nhánh đồng bộ website    ${branch_id_chi_nhanh_yet_kieu}
...  ELSE      API chọn chi nhánh đồng bộ website    ${branch_id_chi_nhanh_trung_tam}

Kiểm tra số lượng tồn thay đổi sau khi đồng bộ sang chi nhánh khác
    [Arguments]    ${sl_ton_kho}
    FOR    ${i}    IN RANGE    ${retry}
        reload page
        sleep    5s
        ${sl_co_san}    Lấy số lượng hàng hóa có sẵn trong màn chi tiết sản phẩm
        ${check}    run keyword and return status    should not be equal    ${sl_ton_kho}    ${sl_co_san}
        exit for loop if    ${check}
        run keyword if     '${i}'=='4'    fail      số lượng sản phẩm tồn kho không thay đổi
    END