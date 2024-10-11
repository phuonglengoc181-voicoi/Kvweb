*** Settings ***
Resource           ../../../Web/Retail/theme.robot
Resource           ../../../Api/api_thiet_lap_dong_bo_kvw.robot
Resource           ../../../Web/Page_builder/page_builder.robot
Resource           ../../../Web/Page_builder/dau_trang.robot
Resource           ../../../Api/api_branch_retail.robot
Suite Setup        run keyword    Get BearerToken as suite variable    admin

*** Variables ***
${ten_hh_ton_theo_chi_nhanh}        Hàng hóa tồn theo chi nhánh
${button_tim_kiem}                  //button[text()="Tìm kiếm"]
*** Test Cases ***
Kiểm tra đồng bộ tồn theo chi nhánh
    [Tags]    retail    dev    staging    live     branch_sync     branch_sync_01
    [Documentation]    Testcase này trong vòng 2h chỉ chạy đc 1 lần (do mỗi lần đổi chi nhánh đồng bộ phải cách nhau 2h)
    Mở website      ${website}    ${browser}
    Thiết lập hiển thị hàng hóa và đặt hàng     hien_thi_sl_co_san=true
    Kiểm tra website hiển thị header kiểu 1
    Tìm kiếm sản phẩm theo tên sản phẩm                                             ${ten_hh_ton_theo_chi_nhanh}
    Click sản phẩm tìm kiếm và kiểm tra hiển thị màn detail của sản phẩm            ${ten_hh_ton_theo_chi_nhanh}
    Lấy số lượng hàng hóa có sẵn trong màn chi tiết sản phẩm trước khi đổi chi nhánh
    Get chi nhánh đang đồng bộ website và chọn chi nhánh còn lại để đồng bộ website
    Kiểm tra số lượng tồn thay đổi sau khi đồng bộ sang chi nhánh khác              ${sl_ton_kho}
    [Teardown]    close all browsers

Tạo chi nhánh mới và kiếm tra đồng bộ khi sửa, xóa chi nhánh
    [Tags]        retail    dev    staging    live      branch_sync     branch_sync_02
    Tạo chi nhánh mới
    Kiểm tra chi nhánh mới tạo đã được đồng bộ sang phần Thiết lập đồng bộ KVWeb      ${branch_name}
    Đổi tên chi nhánh    ${branch_name}
    Kiểm tra tên chi nhánh mới đổi đã được đồng bộ sang phần Thiết lập đồng bộ KVWeb    ${new_branch_name}
    Xóa chi nhánh    ${new_branch_name}
    Kiểm tra tên chi nhánh đã xóa không còn bên Thiết lập đồng bộ KVWeb    ${new_branch_name}

*** Keywords ***
Tạo chi nhánh mới
    [Arguments]    ${branch_name}=random        ${sdt}=random       ${email}=random     ${address}=1A Yết Kiêu       ${khu_vuc}=Hà Nội - Quận Hoàn Kiếm     ${phuong_xa}=Phường Trần Hưng Đạo
    ${response}    ${branch_name}    API create branch       ${branch_name}        ${sdt}       ${email}     ${address}        ${khu_vuc}     ${phuong_xa}
    set test variable    ${branch_name}    ${branch_name}

Kiểm tra chi nhánh mới tạo đã được đồng bộ sang phần Thiết lập đồng bộ KVWeb
    [Arguments]    ${branch_name}
    FOR    ${i}    IN RANGE    ${retry}
        sleep    ${retry_interval}
        ${response}    API get all branch by merchant KVWeb
        ${check}  run keyword and return status    should contain    ${response.text}    ${branch_name}
        run keyword if     '${i}'=='4'    fail
        exit for loop if    ${check}
    END

Đổi tên chi nhánh
    [Arguments]    ${old_branch_name}       ${new_branch_name}=random
    ${response}    ${new_branch_name}    API update branch name    ${old_branch_name}    ${new_branch_name}
    set test variable    ${new_branch_name}    ${new_branch_name}

Kiểm tra tên chi nhánh mới đổi đã được đồng bộ sang phần Thiết lập đồng bộ KVWeb
    [Arguments]    ${branch_name}
    FOR    ${i}    IN RANGE    ${retry}
        sleep    ${retry_interval}
        ${response}    API get all branch by merchant KVWeb
        ${check}  run keyword and return status    should contain    ${response.text}    ${branch_name}
        run keyword if     '${i}'=='4'    fail
        exit for loop if    ${check}
    END

Xóa chi nhánh
    [Arguments]    ${branch_name}
    API delete branch    ${branch_name}

Kiểm tra tên chi nhánh đã xóa không còn bên Thiết lập đồng bộ KVWeb
    [Arguments]    ${branch_name}
    FOR    ${i}    IN RANGE    ${retry}
        sleep    ${retry_interval}
        ${response}    API get all branch by merchant KVWeb
        ${list_branch_delete}    get value from json    ${response.json()}    $..data[?(@.state=='deleted')].name
        ${check}  run keyword and return status    should contain        ${list_branch_delete}    ${branch_name}
        run keyword if     '${i}'=='4'    fail
        exit for loop if    ${check}
    END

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