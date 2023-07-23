*** Settings ***
Resource    ../../Common/Lib/import.robot
Resource    ../../Api/import_api.robot
Resource    ../../Web/Retail/theme.robot
Resource    ../../Web/Retail/gio_hang.robot
Resource    ../../Web/Retail/xac_nhan_don_hang.robot
Resource    ../../Web/Kiot_viet/dang_nhap.robot
Resource    ../../Web/Retail/admin.robot
Suite Setup        run keywords    Get BearerToken as suite variable    admin
...                AND    Kiểm tra hàng hóa KV đã được tạo     ${ma_hh_kv}     ${ten_hh_kv}     Nước ngọt    7000    6500
...                AND    Kiểm tra hàng hóa KV đã được tạo     ${ma_hh_het_hang}     ${ten_hh_het_hang}     Nước ngọt    7000    1000    0
*** Variables ***
${ma_hh_kv}             coca390
${ten_hh_kv}            Coca chai 390ml
${handler_id_coca390}   64b65326a19cb5a7860eacf7
${ten_danh_muc}         Nước ngọt
${ma_hh_het_hang}       pepsi390
${ten_hh_het_hang}      Pepsi chai 390ml
${ten_hh_km_web}        Chai nước km web
${ma_hh_km_web}         chaikmweb
*** Test Cases ***
Check màn home hiển thị đúng UI
    [Tags]    theme     Theme_01    retail    dev    staging    live
    Mở website      ${website}    ${browser}
    Kiểm tra giao diện hiển thị đúng UI
    [Teardown]    close all browsers

Check luồng tìm kiếm - nhập tìm kiếm hàng hóa - Check tìm kiếm gần đây
    [Tags]    theme     Theme_02    Theme_04    retail    dev    staging    live
    Mở website      ${website}    ${browser}
#    Nhập tìm kiếm hàng hóa và kiểm tra hiển thị đúng kết quả             ${ten_hh_kv}
#    Tìm kiếm gần đây và kiểm tra hiển thị đúng kết quả                   ${ten_hh_kv}
    [Teardown]    close all browsers

Check luồng tìm kiếm - CLick Tìm kiếm phổ biến
    [Tags]    theme     Theme_03    retail    dev    staging    live
    Mở website      ${website}    ${browser}
    CLick Tìm kiếm phổ biến và kiểm tra hiển thị danh sách hàng hóa thuộc danh mục đã chọn
    [Teardown]    close all browsers

Check mua hàng từ luồng tìm kiếm > Click btn chọn mua hàng hóa đơn
    [Tags]    theme     Theme_05    retail    dev    staging    live
    Mở website      ${website}    ${browser}
    Chọn mua sản phẩm tìm kiếm và kiểm tra sản phẩm đã được thêm vào giỏ hàng             ${ten_hh_kv}
    [Teardown]    close all browsers

Hiển thị màn detail của sản phẩm tìm kiếm
    [Tags]    theme     Theme_07    retail    dev    staging    live
    Mở website      ${website}    ${browser}
    Nhập tìm kiếm hàng hóa và kiểm tra hiển thị đúng kết quả                ${ten_hh_kv}
    Click sản phẩm tìm kiếm và kiểm tra hiển thị màn detail của sản phẩm    ${ten_hh_kv}
    [Teardown]    close all browsers

Check hiển thị thông tin gian hàng
    [Tags]    theme     Theme_08    retail    dev    staging    live
    Lấy thông tin địa chỉ và sdt của gian hàng
    Mở website      ${website}    ${browser}
    Kiểm tra hiển thị đúng thông tin gian hàng được đồng bộ qua giống với thông tin ở admin merchant
    [Teardown]    close all browsers

Check list danh mục - CLick tên danh mục
    [Tags]    theme     Theme_09    retail    dev    staging    live
    Mở website      ${website}    ${browser}
    Click xem tất cả trong danh mục sản phẩm "nước ngọt"
    [Teardown]    close all browsers

Check sản phẩm ở màn home - hàng hóa còn hàng
    [Tags]    theme     Theme_13    Theme_14    Theme_15        retail    dev    staging    live
    Mở website      ${website}    ${browser}
    Kiểm tra hiển thị đúng UI hàng hóa còn hàng trên màn home                       ${ten_hh_kv}
    Kiểm tra đúng luồng chọn mua khi click chọn mua hàng hóa còn hàng ở màn home    ${ten_hh_kv}
    Kiểm tra hiển thị màn detail khi click card sản phẩm còn hàng ở màn home        ${ten_hh_kv}
    [Teardown]    close all browsers

Check sản phẩm ở màn home - hàng hóa hết hàng
#    [Tags]    theme     Theme_09    retail    dev    staging    live
    Lấy thông tin cấu hình thiết lập quản lý giao dịch
    Tùy chọn cho phép đặt hàng khi hết tồn kho
    [Teardown]    close all browsers

Hiển thị màn giỏ hàng đúng số lượng, thông tin sản phẩm đã được thêm vào
    [Tags]    theme     Theme_18    retail    dev    staging    live
    Mở website      ${website}    ${browser}
    Kiểm tra hiển thị màn giỏ hàng đúng số lượng, thông tin sản phẩm đã được thêm vào    ${ten_hh_kv}
    [Teardown]    close all browsers

Màn category detail - check hiển thị đúng UI
    [Tags]    theme     Theme_20    retail    dev    staging    live
    Mở website      ${website}    ${browser}
    Đi đến màn category theo tên danh mục                   ${ten_danh_muc}
    Check hiển thị đúng UI trong màn category detail        ${ten_hh_kv}
    [Teardown]    close all browsers

#Màn category detail - Check hiển thị hàng hóa thuộc danh mục cấp 1
#    [Tags]    theme     Theme_21    retail    dev    staging    live
#    Mở website      ${website}    ${browser}

Màn category detail - Check đúng luồng chọn mua sản phẩm
    [Tags]    theme     Theme_24    retail    dev    staging    live
    Mở website      ${website}    ${browser}
    Đi đến màn category theo tên danh mục       ${ten_danh_muc}
    Check đúng luồng chọn mua sản phẩm          ${ten_hh_kv}
    [Teardown]    close all browsers

Màn category detail - Hiển thị màn detail sản phẩm được chọn
    [Tags]    theme     Theme_25    retail    dev    staging    live
    Mở website      ${website}    ${browser}
    Đi đến màn category theo tên danh mục               ${ten_danh_muc}
    Click sản phẩm theo tên sản phẩm                    ${ten_hh_kv}
    Check hiển thị màn detail sản phẩm được chọn        ${ten_hh_kv}
    [Teardown]    close all browsers

Màn detail sản phẩm - Check hiển thị đúng UI và thông tin sản phẩm
    [Tags]    theme     Theme_26    Theme_27    Theme_28    Theme_29    Theme_30          retail    dev    staging    live
    Mở website      ${website}    ${browser}
    Click sản phẩm theo tên sản phẩm                    ${ten_hh_kv}
    Check hiển thị màn detail sản phẩm được chọn        ${ten_hh_kv}
    Kiểm tra tăng giảm hoặc nhập số lượng sản phẩm trong màn detail
    Nhập số lượng mua và thêm vào giỏ hàng trong màn detail sản phẩm        1
    Click "Mua ngay" trong màn detail và kiểm tra hiển thị màn xác nhận đơn hàng
    [Teardown]    close all browsers

Màn tìm kiếm sản phẩm - Check hiển thị khi không có kết quả phù hợp
    [Tags]    theme     Theme_35    retail    dev    staging    live
    Mở website      ${website}    ${browser}
    Tìm kiếm sản phẩm theo tên sản phẩm     fgsdagag
    Kiểm tra màn hình tìm kiếm đúng UI khi không có kết quả tìm kiếm phù hợp
    [Teardown]    close all browsers

Màn tìm kiếm sản phẩm - Check hiển thị khi không có kết quả phù hợp
    [Tags]    theme     Theme_36    Theme_37    Theme_38    retail    dev    staging    live
    Mở website      ${website}    ${browser}
    Tìm kiếm sản phẩm theo tên sản phẩm                                             ${ten_hh_kv}
    Click sản phẩm tìm kiếm và kiểm tra hiển thị màn detail của sản phẩm            ${ten_hh_kv}
    go back
    Kiểm tra hiển thị đúng luồng chọn mua khi click chọn mua ở màn hình tìm kiếm    ${ten_hh_kv}
    [Teardown]    close all browsers

Màn giỏ hàng - Check hiển thị
    [Tags]    theme     Theme_39    Theme_40    retail    dev    staging    live
    Thiết lập hiển thị hàng hóa và đặt hàng
    Mở website      ${website}    ${browser}
    Kiểm tra đúng luồng chọn mua khi click chọn mua hàng hóa còn hàng ở màn home         ${ten_hh_kv}
    Kiểm tra hiển thị màn giỏ hàng đúng số lượng, thông tin sản phẩm đã được thêm vào    ${ten_hh_kv}
    Đi đến trang chủ
    Kiểm tra đúng luồng chọn mua khi click chọn mua hàng hóa còn hàng ở màn home         ${ten_hh_het_hang}
    Thiết lập hiển thị hàng hóa và đặt hàng    false    false
    reload page
    Kiểm tra hiển thị sản phẩm không có sẵn trong giỏ hàng                               ${ten_hh_het_hang}
    Tích chọn hàng hóa mua trong giỏ hàng theo tên sản phẩm                              ${ten_hh_kv}
    Click mua hàng và kiểm tra hiển thị màn hình xác nhận đơn hàng
    [Teardown]    run keywords    close all browsers
    ...    AND    Thiết lập hiển thị hàng hóa và đặt hàng    false    true

Xóa hàng hóa
    [Tags]    theme     Theme_42    retail    dev    staging    live
    Thiết lập hiển thị hàng hóa và đặt hàng    false    true
    Mở website      ${website}    ${browser}
    Chọn mua sản phẩm tìm kiếm và kiểm tra sản phẩm đã được thêm vào giỏ hàng             ${ten_hh_kv}
    Đi đến trang chủ
    Chọn mua sản phẩm tìm kiếm và kiểm tra sản phẩm đã được thêm vào giỏ hàng             ${ten_hh_het_hang}
    Xóa sản phẩm trong giỏ hàng     ${ten_hh_kv}
    Xóa tất cả sản phẩm trong giỏ hàng
    [Teardown]    close all browsers

Mua hàng khi khi có thay đổi thông tin sản phẩm
    [Tags]    theme     Theme_43    retail    dev    staging    live
    Mở website      ${website}    ${browser}
    Chọn mua sản phẩm tìm kiếm và kiểm tra sản phẩm đã được thêm vào giỏ hàng             ${ten_hh_kv}
    Thay đổi giá sản phẩm KV                                                              ${ma_hh_kv}
    reload page
    Lấy đơn giá của sản phẩm trong giỏ hàng                                               ${ten_hh_kv}
    Kiểm tra update sản phẩm về đúng thông tin đã thay đổi ở màn giỏ hàng    ${gia_ban}   ${gia_sp_trong_gio_hang}
    [Teardown]    close all browsers

Màn xác nhận đơn hàng - nhận tại cửa hàng - check hiển thị
    [Tags]    theme     Theme_44    retail    dev    staging    live
    Mở website      ${website}    ${browser}
    Chọn mua sản phẩm tìm kiếm và kiểm tra sản phẩm đã được thêm vào giỏ hàng             ${ten_hh_kv}
    Tích chọn hàng hóa mua trong giỏ hàng theo tên sản phẩm                               ${ten_hh_kv}
    Click mua hàng và kiểm tra hiển thị màn hình xác nhận đơn hàng
    Kiểm tra hiển thị đúng ui hình thức nhận tại cửa hàng, đúng thông tin sản phẩm chọn mua và hiển thị thông tin địa chỉ cửa hàng    ${ten_hh_kv}
    [Teardown]    close all browsers

Màn xác nhận đơn hàng - nhận tại cửa hàng - check nhập tên khách hàng, sdt và ghi chú
    [Tags]    theme     Theme_45    Theme_46    Theme_47   retail    dev    staging    live
    Mở website      ${website}    ${browser}
    Chọn mua sản phẩm tìm kiếm và kiểm tra sản phẩm đã được thêm vào giỏ hàng             ${ten_hh_kv}
    Tích chọn hàng hóa mua trong giỏ hàng theo tên sản phẩm                               ${ten_hh_kv}
    Click mua hàng và kiểm tra hiển thị màn hình xác nhận đơn hàng
    Kiểm tra hiển thị validate khi không nhập hoặc nhập sai tên khách hàng và sdt
    Kiểm tra hiển thị khi nhập đúng tên khách hàng và sdt, ghi chú
    [Teardown]    close all browsers

Màn xác nhận đơn hàng - nhận tại cửa hàng - check đặt hàng thành công
    [Tags]    theme     Theme_48    retail    dev    staging    live
    Mở website      ${website}    ${browser}
    Chọn mua sản phẩm tìm kiếm và kiểm tra sản phẩm đã được thêm vào giỏ hàng             ${ten_hh_kv}
    Tích chọn hàng hóa mua trong giỏ hàng theo tên sản phẩm                               ${ten_hh_kv}
    Click mua hàng và kiểm tra hiển thị màn hình xác nhận đơn hàng
    Điền thông tin khách hàng, chọn hình thức nhận tại cửa hàng
    Click đặt hàng và kiểm tra đặt hàng thành công
    [Teardown]    close all browsers

Màn xác nhận đơn hàng - nhận tại cửa hàng - check đặt hàng khi thay đổi thông tin hàng hóa
    [Tags]    theme     Theme_49    retail    dev    staging    live
    Mở website      ${website}    ${browser}
    Chọn mua sản phẩm tìm kiếm và kiểm tra sản phẩm đã được thêm vào giỏ hàng             ${ten_hh_kv}
    Tích chọn hàng hóa mua trong giỏ hàng theo tên sản phẩm                               ${ten_hh_kv}
    Click mua hàng và kiểm tra hiển thị màn hình xác nhận đơn hàng
    Điền thông tin khách hàng, chọn hình thức nhận tại cửa hàng
    Thay đổi giá sản phẩm KV                                                              ${ma_hh_kv}
    Kiểm tra hiển thị popup thông báo thay đổi và quay trở lại màn giỏ hàng
    [Teardown]    close all browsers

Màn xác nhận đơn hàng - giao hàng tận nơi - check hiển thị và nhập ghi chú, tên, sdt khách hàng
    [Tags]    theme     Theme_50    Theme_51      Theme_52      Theme_56    retail    dev    staging    live
    Mở website      ${website}    ${browser}
    Chọn mua sản phẩm tìm kiếm và kiểm tra sản phẩm đã được thêm vào giỏ hàng             ${ten_hh_kv}
    Tích chọn hàng hóa mua trong giỏ hàng theo tên sản phẩm                               ${ten_hh_kv}
    Click mua hàng và kiểm tra hiển thị màn hình xác nhận đơn hàng
    Kiểm tra hiển thị đúng ui hình thức giao hàng tận nơi, đúng thông tin sản phẩm chọn mua và hiển thị thông tin địa chỉ cửa hàng    ${ten_hh_kv}
    Kiểm tra hiển thị validate khi không nhập hoặc nhập sai tên khách hàng và sdt
    Kiểm tra hiển thị khi nhập đúng tên khách hàng và sdt, ghi chú
    [Teardown]    close all browsers

Màn xác nhận đơn hàng - giao hàng tận nơi - check nhập địa chỉ nhận hàng
    [Tags]    theme     Theme_53    Theme_54    Theme_55    retail    dev    staging    live
    Mở website      ${website}    ${browser}
    Chọn mua sản phẩm tìm kiếm và kiểm tra sản phẩm đã được thêm vào giỏ hàng             ${ten_hh_kv}
    Tích chọn hàng hóa mua trong giỏ hàng theo tên sản phẩm                               ${ten_hh_kv}
    Click mua hàng và kiểm tra hiển thị màn hình xác nhận đơn hàng
    Kiểm tra hiển thị validate khi không nhập địa chỉ
    Kiểm tra hiển thị khi chọn địa chỉ nhận hàng
    [Teardown]    close all browsers

Màn xác nhận đơn hàng - giao hàng tận nơi - click đặt hàng
    [Tags]    theme     Theme_57    retail    dev    staging    live
    Mở website      ${website}    ${browser}
    Chọn mua sản phẩm tìm kiếm và kiểm tra sản phẩm đã được thêm vào giỏ hàng             ${ten_hh_kv}
    Tích chọn hàng hóa mua trong giỏ hàng theo tên sản phẩm                               ${ten_hh_kv}
    Click mua hàng và kiểm tra hiển thị màn hình xác nhận đơn hàng
    Nhập đầy đủ thông tin màn hình thanh toán giao hàng tận nơi
    Click đặt hàng và kiểm tra đặt hàng thành công
    [Teardown]    close all browsers

Màn xác nhận đơn hàng - giao hàng tận nơi - check hiển thị thông báo khi thông tin hàng hóa thay đổi
    [Tags]    theme     Theme_58    retail    dev    staging    live
    Mở website      ${website}    ${browser}
    Chọn mua sản phẩm tìm kiếm và kiểm tra sản phẩm đã được thêm vào giỏ hàng             ${ten_hh_kv}
    Tích chọn hàng hóa mua trong giỏ hàng theo tên sản phẩm                               ${ten_hh_kv}
    Click mua hàng và kiểm tra hiển thị màn hình xác nhận đơn hàng
    Thay đổi giá sản phẩm KV                                                              ${ma_hh_kv}
    Nhập đầy đủ thông tin màn hình thanh toán giao hàng tận nơi
    Kiểm tra hiển thị popup thông báo thay đổi và quay trở lại màn giỏ hàng
    [Teardown]    close all browsers

Màn xác nhận đơn hàng - giao hàng tận nơi - Check lưu thông tin của đơn hàng trước
    [Tags]    theme     Theme_59    retail    dev    staging    live
    Mở website      ${website}    ${browser}
    Chọn mua sản phẩm tìm kiếm và kiểm tra sản phẩm đã được thêm vào giỏ hàng             ${ten_hh_kv}
    Tích chọn hàng hóa mua trong giỏ hàng theo tên sản phẩm                               ${ten_hh_kv}
    Click mua hàng và kiểm tra hiển thị màn hình xác nhận đơn hàng
    Nhập đầy đủ thông tin màn hình thanh toán giao hàng tận nơi
    Click đặt hàng và kiểm tra đặt hàng thành công
    Đi đến trang chủ
    Chọn mua sản phẩm tìm kiếm và kiểm tra sản phẩm đã được thêm vào giỏ hàng             ${ten_hh_kv}
    Tích chọn hàng hóa mua trong giỏ hàng theo tên sản phẩm                               ${ten_hh_kv}
    Click mua hàng và kiểm tra hiển thị màn hình xác nhận đơn hàng
    Kiểm tra thông tin đặt hàng sau được tự động fill lại ở màn hình xác nhận đơn hàng    anh quan nguyen   0901231234      1A yet kieu     An Giang - Huyện An Phú     Thị trấn An Phú
    [Teardown]    close all browsers

Thêm, sửa, xóa thông tin hàng hóa
    [Tags]    theme     Theme_70    retail    dev    staging    live
    Mở website      ${website}    ${browser}
    Nhập tìm kiếm hàng hóa và kiểm tra hiển thị đúng kết quả                ${ten_hh_kv}
    Click sản phẩm tìm kiếm và kiểm tra hiển thị màn detail của sản phẩm    ${ten_hh_kv}
    Thay đổi giá sản phẩm KV                                                ${ma_hh_kv}
    Kiểm tra giá hàng hóa đã update                                         ${ten_hh_kv}        ${gia_ban}
    [Teardown]    close all browsers

Sửa trạng thái hàng hóa
    [Tags]    theme     Theme_71    retail    dev    staging    live
    Mở website      ${website}    ${browser}
    Nhập tìm kiếm hàng hóa và kiểm tra hiển thị đúng kết quả                ${ten_hh_kv}
    Sửa trạng thái hàng hóa                                                 ${ma_hh_kv}     false
    Đi đến trang chủ
    Nhập tìm kiếm hàng hóa và kiểm tra không có sản phẩm muốn tìm kiếm được hiển thị     ${ten_hh_kv}
    [Teardown]    run keywords      close all browsers
    ...    AND    Sửa trạng thái hàng hóa                                   ${ma_hh_kv}     true

Thêm, sửa, xóa danh mục hàng hóa
    [Tags]    theme     Theme_72    retail    dev    staging    live
    Tạo nhóm hàng
    Kiểm tra hàng hóa KV đã được tạo     mahhrandom123     hhkv add category     ${ten_nhom_hang}
    Mở website      ${website}    ${browser}
    Xem tất cả danh mục sản phẩm
    Kiểm tra danh mục sản phẩm hiển thị trên website        ${ten_nhom_hang}
    Sửa nhóm hàng       ${ten_nhom_hang}      ten_nhom_hang_moi
    reload page
    Kiểm tra danh mục sản phẩm hiển thị trên website        ten_nhom_hang_moi
    Delete product thr API    mahhrandom123
    Xóa nhóm hàng       ten_nhom_hang_moi
    reload page
    Kiểm tra danh mục sản phẩm không có trên website        ten_nhom_hang_moi
    [Teardown]    run keywords      close all browsers
    ...    AND    Kiểm tra hàng hóa KV đã xóa    mahhrandom123
    ...    AND    Kiểm tra nhóm hàng đã được xóa      ${ten_nhom_hang}
    ...    AND    Kiểm tra nhóm hàng đã được xóa      ten_nhom_hang_moi

Thêm, sửa, xóa bảng giá
    [Tags]    theme     Theme_73    retail    dev    staging    live
    Tạo bảng giá mới áp dụng toàn bộ hệ thống
    Đi đến màn hình admin merchant
    Kiểm tra hiển thị đúng thông tin bảng giá ở list bảng giá ở màn admin merchant      ${ten_bang_gia}
    Sửa bảng giá    ${ten_bang_gia}    doi_ten_bang_gia
    reload page
    Kiểm tra hiển thị đúng thông tin bảng giá ở list bảng giá ở màn admin merchant      doi_ten_bang_gia
    Xóa bảng giá qua API    doi_ten_bang_gia
    reload page
    Kiểm tra không hiển thị bảng giá ở màn admin merchant       doi_ten_bang_gia
    [Teardown]    run keywords      close all browsers
    ...    AND    Kiểm tra bảng giá đã được xóa    doi_ten_bang_gia

Áp dụng bảng giá km < giá bán
    [Tags]    theme     Theme_74    retail    dev    staging    live
#    [Setup]    Kiểm tra hàng hóa KV đã được tạo     ${ma_hh_km_web}     ${ten_hh_km_web}     ${ten_danh_muc}    7000    1000
    Tạo bảng giá mới áp dụng toàn bộ hệ thống
    Get id hàng hóa theo mã hàng hóa            ${ma_hh_km_web}
    Thêm mới hàng hóa vào bảng giá qua API      ${ten_bang_gia}      ${ma_hh_km_web}
    Đi đến màn hình admin merchant
    Chọn bảng giá khuyến mại                    ${ten_bang_gia}
    Mở website                                  ${website}    ${browser}
    Click xem chi tiết hàng hóa trên trang homepage     ${ten_hh_km_web}
    Kiểm tra hiển thị giá khuyến mại, gạch giá bán      ${ten_hh_km_web}     ${%_khuyen_mai}
    [Teardown]    run keywords      Đi đến màn hình admin merchant
    ...    AND    Không chọn áp dụng bảng giá khuyến mại
    ...    AND    close all browsers
    ...    AND    Xóa bảng giá qua API                      ${ten_bang_gia}

#Cài đặt hiển thị hàng hóa và đặt hàng - hàng hóa dịch vụ
#    [Tags]    theme     Theme_75    retail    dev    staging    live

*** Keywords ***
Lấy thông tin địa chỉ và sdt của gian hàng
    ${response}    Get thông tin cửa hàng
    ${address}    get value from json    ${response.json()}     $.branch.address
    ${phone}    get value from json    ${response.json()}     $.branch.phone
    set test variable   ${address}    ${address}[0]
    set test variable    ${phone}       ${phone}[0]

Thay đổi giá sản phẩm KV
    [Arguments]     ${ma_sp_kv}     ${gia_ban}=random
    ${price}                  generate random string      2    12345
    ${gia_ban}    set variable if     '${gia_ban}'!='random'     ${gia_ban}    ${price}
    set test variable           ${gia_ban}     ${gia_ban}000
    Update product thr API      none  ${ma_sp_kv}  none  ${gia_ban}   none

Sửa trạng thái hàng hóa
    [Documentation]    ${status}=false : không tích chọn bán trực tiếp
    [Arguments]    ${ma_sp_kv}    ${status}
    Update product thr API      none  ${ma_sp_kv}  none  none   none      ban_truc_tiep=${status}