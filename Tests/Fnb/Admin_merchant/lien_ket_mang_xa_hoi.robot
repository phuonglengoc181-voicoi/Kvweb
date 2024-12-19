*** Settings ***
Resource    ../../../Common/Lib/import.robot
Resource    ../../../Api/import_api.robot
Resource    ../../../Api/Fnb/api_access_fnb.robot
Resource    ../../../Web/Fnb/Admin_merchant/admin_merchant_fnb.robot
Resource    ../../../Web/Fnb/Admin_merchant/fnb_lien_ket_mang_xa_hoi.robot
Resource    ../../../Web/Fnb/Web_order/web_order.robot
Resource    ../../../Web/Fnb/Emenu/emenu.robot
Suite Setup        run keyword    Get accessToken login by FnB as suite variable    admin

*** Variables ***
${outline_icon}                 //*[@data-testid="CloseOutlinedIcon"]
${hotline}                      //span[text()='Hotline']
*** Test Cases ***
Liên kết mạng xã hội - Bật/tắt + link Messenger - check hướng dẫn lấy liên kết
    [Tags]    admin_fnb     AD_FNB_04.1    FnB    dev    staging    live
    Đi đến màn hình admin merchant FnB
    Click menu cài đặt hiển thị
    Click menu liên kết mạng xã hội
    Bật toggle liên kết messenger
    Nhập link messenger
    Click button lưu thay đổi liên kết mạng xã hội
    Kiểm tra link hướng dẫn lấy liên kết messenger
    Mở web-order    ${website}    ${browser}
    Kiểm tra có liên kết mxh trên website    messenger
    Mở e-menu       ${e_menu}       ${browser}
    Kiểm tra có liên kết mxh trên website    messenger
    [Teardown]    close all browsers

Liên kết mạng xã hội - Bật/tắt + link Zalo - check hướng dẫn lấy liên kết
    [Tags]    admin_fnb     AD_FNB_04.2    FnB    dev    staging    live
    Đi đến màn hình admin merchant FnB
    Click menu cài đặt hiển thị
    Click menu liên kết mạng xã hội
    Bật toggle liên kết zalo
    Nhập link zalo
    Click button lưu thay đổi liên kết mạng xã hội
    Kiểm tra link hướng dẫn lấy liên kết zalo
    Mở web-order    ${website}    ${browser}
    Kiểm tra có liên kết mxh trên website    zalo
    Mở e-menu       ${e_menu}       ${browser}
    Kiểm tra có liên kết mxh trên website    zalo
    [Teardown]    close all browsers

Liên kết mạng xã hội - Bật/tắt + link instagram - check hướng dẫn lấy liên kết
    [Tags]    admin_fnb     AD_FNB_04.3    FnB    dev    staging    live
    Đi đến màn hình admin merchant FnB
    Click menu cài đặt hiển thị
    Click menu liên kết mạng xã hội
    Bật toggle liên kết instagram
    Nhập link zalo
    Click button lưu thay đổi liên kết mạng xã hội
    Kiểm tra link hướng dẫn lấy liên kết instagram
    Mở web-order    ${website}    ${browser}
    Kiểm tra có liên kết mxh trên website    instagram
    Mở e-menu       ${e_menu}       ${browser}
    Kiểm tra có liên kết mxh trên website    instagram
    [Teardown]    close all browsers

Liên kết mạng xã hội - Bật/tắt + link telegram - check hướng dẫn lấy liên kết
    [Documentation]    đang lỗi link liên kết telegram M2-15829
#    [Tags]    admin_fnb     AD_FNB_04.4    FnB    dev    staging    live
    Đi đến màn hình admin merchant FnB
    Click menu cài đặt hiển thị
    Click menu liên kết mạng xã hội
    Bật toggle liên kết telegram
    Nhập link telegram
    Click button lưu thay đổi liên kết mạng xã hội
#    Kiểm tra link hướng dẫn lấy liên kết telegram
    Mở web-order    ${website}    ${browser}
    Kiểm tra có liên kết mxh trên website    telegram
    Mở e-menu       ${e_menu}       ${browser}
    Kiểm tra có liên kết mxh trên website    telegram
    [Teardown]    close all browsers

Liên kết mạng xã hội - Bật/tắt Hotline + Kiểm tra sdt mặc định
    [Tags]    admin_fnb     AD_FNB_04.5    FnB    dev    staging    live
    Đi đến màn hình admin merchant FnB
    Click menu cài đặt hiển thị
    Click menu liên kết mạng xã hội
    Bật toggle liên kết hotline
    Mở web-order    ${website}    ${browser}
    Kiểm tra có liên kết mxh trên website    hotline
    Mở e-menu       ${e_menu}       ${browser}
    Kiểm tra có liên kết mxh trên website    hotline
    [Teardown]    close all browsers

*** Keywords ***
Kiểm tra có liên kết mxh trên website
    [Documentation]    ${mxh} truyền vào messenger, zalo, instagram, telegram, hotline
    [Arguments]    ${mxh}
    FOR    ${i}    IN RANGE    ${retry}
        ${check}    run keyword and return status    wait until page contains element    ${outline_icon}    15s
        exit for loop if    ${check}
        reload page
    END
    mouse over    ${outline_icon}
    run keyword if    '${mxh}'!='hotline'    page should contain element    //*[@alt="${mxh}"]    ELSE    page should contain element    ${hotline}


