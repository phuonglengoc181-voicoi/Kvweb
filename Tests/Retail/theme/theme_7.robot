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
@{list_nhom_hh_dien_may}                 Gia dụng      Điện Công Nghiệp   Nhà bếp     Chuột Máy Tính  Tai Nghe    Thiết Bị Mạng   Củ Sạc  Cáp Sạc     Phụ Kiện    Sạc Dự Phòng
...     Thẻ Nhớ     Bộ Sạc    Điện Thoại     Vsmart      Cường Lực   Usb     Loa     Camera      Văn Phòng Phẩm    Cóc Sạc    Máy In    Pin    Bàn Phím    Chuột Không Dây
...     Ốp    Thuốc Lá    Tivi    Sạc Laptop    Máy Xay Sinh Tố    Main    Iphone    Nokia    Cáp    Nồi Cơm Điện    Tủ Lạnh    Cpu    Bộ Nồi    Oppo    Cb    Chuột    Vỏ Case
...    Sạc    Quạt Sưởi    Bóng Đèn    Linh Kiện Máy Tính    Samsung    Panasonic    Mainboard    Máy Tính    Dầu Gội    Lõi Lọc    Apple    Bàn Phím Laptop    Sữa Rửa Mặt
...    Pin Laptop    Bút Trình Chiếu    Dây Sạc    Đồ Gia Dụng    Tủ Đông    Linh Kiện    Mic    Máy Giặt    Bóng Điện    Phụ Kiện Điện Thoại    Ssd    Sữa Tắm    Nồi Áp Suất
...    Nguồn    Đồ Uống    Nồi Chiên Không Dầu    Dây Vga    Tản Nhiệt Cpu    Ốp Điện Thoại    Cốc Sạc Ô Tô    Phụ Kiện Máy Tính    Âm Thanh    Dịch Vụ    Chuột Có Dây
...    Switch    Cable Hdmi    Tẩy Trang    Nồi Cơm    Phụ Kiện Camera    Nước Ngọt    Cáp Sạc Iphone    Bàn Phím Chuột    Bàn Ủi    Vivo    Tai Nghe Bluetooth    Linh Kiện Laptop
...    Mainboard Pc    Loa Vi Tính    Dầu Ăn    Mỹ Phẩm    Ấm Siêu Tốc    Bình Thủy Điện    Phần Mềm    Ipad    Sam Sung    Màn Hình    Ốp Lưng    Đầu Đọc Thẻ Nhớ    Điều Hòa
...    Webcam    Bánh Kẹo    Pin Iphone    Bàn Là    Vật Tư    Laptop    Titan    Quạt Trần    Wide    Phụ Kiện Xiaomi    Xiaomi    Linh Kiện Máy Tính, Phụ Kiện Máy Tính
...    Cáp Lightning    Bình Nóng Lạnh    Realme    Ram    Dây Điện    Giá Đỡ Ôtô    Vpp    Quạt    Nồi Inox    Điện    Phụ Kiện Lọc Nước    Máy Đánh Trứng    Linh Kiện Máy In
...    Phụ Kiện Khác    Sạc - Cáp Điện Thoại    Cáp Sạc Lightning    Cáp Chuyển Đổi    Mouse    Điện Thoại Xiaomi    Pin Dự Phòng    Robot Hút Bụi Lau Nhà    Bosch    Bếp Từ
...    Full    Keo    Phích Nước    Lăn Khử Mùi    Hoco    Tivi Lg    Bàn Phím, Chuột    Siêu Tốc    Chảo    Wifi    Baseus    Máy Sấy Tóc    Quả Lọc    Tạp Hóa    Vga    Máy Lọc Nước
...    Ổ Cứng    Lk Máy Tính    Phần Mềm Diệt Virus    Linh Kiện Pc    Cường Lực Full    Phụ Kiện Ô Tô    Ốp Đt    Dây Hdmi    Phụ Kiện Apple    Router Wifi & Router Usb 3g
...    Tẩu Sạc    Bàn Chải Đánh Răng    Máy Lọc Không Khí    Sinh Tố    Đèn Học    Bình Giữ Nhiệt    Máy Khoan    Xịt Khử Mùi    Tv    Khò Ga    Bếp Ga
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
    [Teardown]    run keywords    run keyword and ignore error    Xóa chi nhánh    ${new_branch_name}
...  AND      run keyword and ignore error    Xóa chi nhánh    ${branch_name}

Case tạo mới 10k hàng hóa
#    [Tags]    test     create_product
    FOR    ${i}    IN RANGE    5000
        ${length}    get length    ${list_nhom_hh_dien_may}
        ${length}    evaluate    ${length}-1
        ${i}    Evaluate    random.sample(range(0, ${length}), 1)    random
        ${i}    set variable    ${i}[0]
        ${nhom_hang}    set variable    ${list_nhom_hh_dien_may}[${i}]
        ${ma_hang}      generate random string     10     [LETTERS][NUMBERS]
        ${ma_hang}    catenate    auto${ma_hang}
        ${ten_hang}    generate random string     10     [LETTERS][NUMBERS]
        ${ten_hang}    catenate    auto${ten_hang}
        Kiểm tra hàng hóa KV đã được tạo     ${ma_hang}     ${ten_hang}     ${nhom_hang}    10000    1000
    END

Case tạo 40 danh mục cấp 1
    [Tags]    test     create_product_00
    FOR    ${i}    IN RANGE    40
            Tạo nhóm hàng   ${list_cap1}[${i}]
        END

Case tạo 3 danh mục cấp 2 trong 40 danh mục cấp 1
    [Tags]    test     create_product_01
    FOR    ${i}    IN RANGE    40
        FOR    ${a}    IN RANGE    3
            ${a}    evaluate    ${a}+1
            ${ten_nhom_cap_2}       catenate    ${list_cap1}[${i}].${a}
            run keyword and ignore error     Tạo nhóm hàng cấp 2    ${list_cap1}[${i}]    ${ten_nhom_cap_2}
        END
    END

Case tạo khoảng hơn 16.000 danh mục cấp 3
    [Tags]    test    create_product_02
    FOR    ${i}    IN RANGE    10
        FOR    ${a}    IN RANGE    10
            ${a}    evaluate    ${a}+1
            FOR    ${n}    IN RANGE    160
                ${n}    evaluate    ${n}+1
                ${ten_nhom_cap_3}       catenate    ${list_cap1}[${i}]${a}.${n}
                ${ten_nhom_cap_2}    set variable    ${list_cap1}[${i}]${a}
                log    ${ten_nhom_cap_2}
                log    ${ten_nhom_cap_3}
                run keyword and ignore error     Tạo nhóm hàng cấp 3    ${ten_nhom_cap_2}    ${ten_nhom_cap_3}
                ${ui_product_code}    generate random string     10     [LETTERS][NUMBERS]
                ${ten_sp}    catenate    spauto${ui_product_code}
                run keyword and ignore error     Tạo hàng hoá KV trên trang Danh mục qua API    ${ui_product_code}    ${ten_sp}    ${ten_nhom_cap_3}    1000    100    1000
            END
        END
    END

Case tạo khoảng hơn 16.000 danh mục cấp 3
#    [Tags]    test    create_product_03
    FOR    ${i}    IN RANGE    2
        FOR    ${a}    IN RANGE    160
            ${a}  evaluate    ${a}+1
            ${ten_nhom_cap_3}       catenate    ${list_cap2}[${i}].${a}
            log    ${ten_nhom_cap_3}
            FOR    ${n}    IN RANGE    100
                    ${ui_product_code}    generate random string     10     [LETTERS][NUMBERS]
                    ${ten_sp}    catenate    spauto${ui_product_code}
                    run keyword and ignore error     Tạo hàng hoá KV trên trang Danh mục qua API    ${ui_product_code}    ${ten_sp}    ${ten_nhom_cap_3}    1000    100    1000
            END
        END
    END

*** Variables ***
@{list_cap2}    B1    B2
@{list_cap1}              A1      A2      A3      A4      A5      A6      A7      A8      A9      A10      A11      A12      A13      A14      A15      A16      A17      A18      A19      A20      A21      A22      A23      A24      A25      A26      A27      A28      A29      A30      A31      A32      A33      A34      A35      A36      A37      A38      A39      A40
#Case đổi tên sản phẩm
#    [Tags]    retail    dev    staging    live     job_sync_01
#    ${list_ma_hh}    Get toàn bộ sản phẩm và lấy ra list mã hàng hóa    10
#    ${list_ma_hh_thay_doi}    create list
#    ${list_gia_hh_thay_doi}    create list
#    ${length}    get length    ${list_ma_hh}
#    FOR    ${i}    IN RANGE    ${length}
#        ${gia_ban}    Thay đổi giá sản phẩm KV       ${list_ma_hh}[${i}]
#        append to list    ${list_ma_hh_thay_doi}    ${list_ma_hh}[${i}]
#        append to list    ${list_gia_hh_thay_doi}   ${gia_ban}
#    END
#    log    ${list_ma_hh_thay_doi}
#    log    ${list_gia_hh_thay_doi}
#    ${response}    API get danh sách hàng hóa kvweb

*** Keywords ***
API get danh sách hàng hóa kvweb
    [Arguments]    ${perPage}=10000
    ${headers}     Create Dictionary        Authorization=${bearer_token}    Content-Type=application/json
    ${body}    set variable    {"filters":{},"perPage":${perPage}}
    Create Session    API     ${api_gateway_url}     headers=${headers}    verify=True
    ${response}=     Post Request    API    /v2/merchants/retail/products    data=${body}
    log    ${response.text}
    Should Be Equal As Strings    ${response.status_code}    201
    [Return]      ${response}

Get toàn bộ sản phẩm và lấy ra list mã hàng hóa
    [Arguments]    ${so_luong_hh}=1000
    ${response}    Lấy toàn bộ thông tin sản phẩm trong phần danh mục hàng hóa Retail    ${so_luong_hh}
    ${list_ma_hh}    get value from json    ${response.json()}    $..Code
    log    ${list_ma_hh}
    [Return]    ${list_ma_hh}

Thay đổi giá sản phẩm KV
    [Arguments]     ${ma_sp_kv}     ${gia_ban}=random
    ${price}                  generate random string      2    12345
    ${gia_ban}    set variable if     '${gia_ban}'!='random'     ${gia_ban}    ${price}
    set test variable           ${gia_ban}     ${gia_ban}000
    Update product thr API      none  ${ma_sp_kv}  none  ${gia_ban}   none
    [Return]    ${gia_ban}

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
    Click button thay đổi bố cục hiển thị
    Chọn bố cục hiển thị là đầu trang kiểu 1
    Click button back trong phần chọn bố cục
    Click button lưu nháp
    Click button áp dụng trong page builder
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    reload page
    wait until page finish loading
    page should contain element                      ${button_tim_kiem}