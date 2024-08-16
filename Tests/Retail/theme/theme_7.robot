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
${ma_hh_kv}                         coca500
${ten_hh_kv}                        Coca chai 500ml
${ten_danh_muc}                     Nước ngọt
${ma_hh_het_hang}                   pepsi390
${ten_hh_het_hang}                  Pepsi chai 390ml
${ten_hh_km_web}                    Chai nước km web
${ma_hh_km_web}                     chaikmweb
${ma_hh_dich_vu}                    cocadichvu
${ten_hh_dich_vu}                   Coca dịch vụ
${ma_hh_ton_theo_chi_nhanh}         hhtontheochinhanh
${ten_hh_ton_theo_chi_nhanh}        Hàng hóa tồn theo chi nhánh
*** Test Cases ***
Kiểm tra đồng bộ tồn theo chi nhánh
    [Tags]    retail    dev    staging    live     branch_sync     branch_sync_01
    API chọn chi nhánh đồng bộ website

*** Keywords ***
