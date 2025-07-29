*** Settings ***
Resource    ../../../Common/Lib/import.robot
Resource    ../../../Api/import_api.robot
Resource    ../../../Web/Retail/kvpos.robot
Resource    ../../../Web/Retail/admin_merchant_danh_muc_san_pham_noi_bat.robot
Suite Setup        run keyword    Get BearerToken as suite variable    admin
*** Variables ***
${ten_nhom_hang_thuoc_la}                   Thuốc lá
${ten_nhom_hang_nuoc_ngot}                  Nước ngọt
${ma_hh_kv}                                 coca390
${ten_hh_kv}                                Coca chai 390ml
${ma_hh_het_hang}                           pepsi390
${ten_hh_het_hang}                          Pepsi chai 390ml
${xpath_value_cot_ten_danh_muc}             //tr/td[1]/p
*** Test Cases ***
Tạo - Sửa - Xóa danh mục nổi bật
    [Tags]    kvpos     Pos_38      retail    dev    staging    live
    Đi đến màn hình admin merchant
    Click menu danh mục nổi bật
    Tạo danh mục nổi bật

Tạo - Sửa - Xóa danh mục nổi bật
    [Tags]    kvpos     Pos_39      retail    dev    staging    live
    Đi đến màn hình admin merchant
    Click menu danh mục nổi bật
    ${list_dmnb}    create list
    Tạo danh mục nổi bật
    Lưu danh mục nổi bật mới tạo vào list    ${list_dmnb}    ${ten_danh_muc}
    Tạo danh mục nổi bật
    Lưu danh mục nổi bật mới tạo vào list    ${list_dmnb}    ${ten_danh_muc}
    Tạo danh mục nổi bật
    Lưu danh mục nổi bật mới tạo vào list    ${list_dmnb}    ${ten_danh_muc}
    Tạo danh mục nổi bật
    Lưu danh mục nổi bật mới tạo vào list    ${list_dmnb}    ${ten_danh_muc}
    Tạo danh mục nổi bật
    Lưu danh mục nổi bật mới tạo vào list    ${list_dmnb}    ${ten_danh_muc}
    Kiểm tra thứ tự các danh mục nổi bật sắp xếp theo thứ tự từ mới đến cũ    ${list_dmnb}
    [Teardown]    run keywords      Xóa danh mục nổi bật trong list    ${list_dmnb}
...    AND    close all browsers

*** Keywords ***
Xóa danh mục nổi bật trong list
    [Arguments]    ${list_dmnb}
    ${length}    get length    ${list_dmnb}
    FOR    ${i}    IN RANGE    ${length}
        API xóa danh mục nổi bật    ${list_dmnb}[${i}]
    END

Lưu danh mục nổi bật mới tạo vào list
    [Arguments]     ${list}    ${ten_danh_muc}
    append to list    ${list}    ${ten_danh_muc}
    log    ${list}

Kiểm tra thứ tự các danh mục nổi bật sắp xếp theo thứ tự từ mới đến cũ
    [Arguments]    ${list_dmnb}
    ${list}    Create List
    ${elements}    Get WebElements    ${xpath_value_cot_ten_danh_muc}
    FOR    ${i}    IN RANGE    5
        ${i}    evaluate    ${i}+1
        ${text}    Get Text    (${xpath_value_cot_ten_danh_muc})[${i}]
        Append To List    ${list}    ${text}
    END
    reverse list    ${list}
    Should Be Equal    ${list}    ${list_dmnb}