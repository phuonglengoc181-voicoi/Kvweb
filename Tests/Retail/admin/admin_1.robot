*** Settings ***
Resource    ../../../Common/Lib/import.robot
Resource    ../../../Api/import_api.robot
Resource    ../../../Web/Retail/admin.robot
Resource    ../../../Web/Kiot_viet/dang_nhap.robot
Resource    ../../../Web/Kiot_viet/thiet_lap_website.robot
Resource    ../../../Web/Retail/gio_hang.robot
Suite Setup        run keywords    Get BearerToken as suite variable    admin
...                AND    Áp dụng giao diện Tạp hóa MINIMARK
...                AND    Kiểm tra hàng hóa KV đã được tạo     ${ma_hh_het_hang}     ${ten_hh_het_hang}     Nước ngọt    7000    1000    0
*** Variables ***
${ten_hh_dich_vu}       Coca dịch vụ
${ten_hh_het_hang}      Pepsi chai 390ml
${ma_hh_het_hang}       pepsi390
${ten_hh_km_web}        Chai nước km web
${ma_hh_km_web}         chaikmweb
*** Test Cases ***
Check gian hàng đã xuất bản - Check hiển thị
    [Tags]    admin     AD_18    retail    dev    staging    live
    Mở website      ${website}    ${browser}
    Kiểm tra giao diện hiển thị đúng UI
    [Teardown]  run keyword if test failed    capture page screenshot
    [Teardown]  close all browsers

Check gian hàng đã xuất bản - click btn Ngừng xuất bản
#    [Tags]    admin     AD_19    retail    dev    staging    live
    Đi đến iframe 'Thiết lập website'    ${RETAILER_NAME}     ${retailer_id}     ${bearertoken}
    Ngừng xuất bản website
    Kiểm tra đúng luồng ngừng xuất bản, website không hoạt động nữa    ${website}    ${browser}
    [Teardown]    run keywords   Đi đến iframe 'Thiết lập website'     ${RETAILER_NAME}     ${retailer_id}     ${bearertoken}
    ...           AND       Xuất bản website
    ...           AND       close all browsers

Check gian hàng đã xuất bản - click kết nối tên miền
    [Tags]    admin     AD_20    retail    dev    staging    live    test
    Đi đến iframe 'Thiết lập website'    ${RETAILER_NAME}     ${retailer_id}     ${bearertoken}
    Kết nối tên miền và kiểm tra hiển thị màn kvpos tên miền
    capture page screenshot
    [Teardown]    close all browsers

Check gian hàng đã xuất bản - click Chỉnh sửa thông tin
    [Tags]    admin     AD_21    retail    dev    staging    live
    Đi đến iframe 'Thiết lập website'    ${RETAILER_NAME}     ${retailer_id}     ${bearertoken}
    Click chỉnh sửa thông tin website và kiểm tra hiển thị màn kvpos thông tin cửa hàng
    [Teardown]    close all browsers