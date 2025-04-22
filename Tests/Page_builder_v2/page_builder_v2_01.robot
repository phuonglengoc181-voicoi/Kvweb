*** Settings ***
Resource           ../../Web/Page_builder/page_builder.robot
Resource           ../../Web/Page_builder_v2/cai_dat_chung.robot
Resource           ../../Web/Page_builder_v2/cai_dat_trang.robot
Resource           ../../Web/Page_builder_v2/quan_ly_trang.robot
Suite Setup        run keyword    Get BearerToken as suite variable    admin
*** Variables ***

*** Test Cases ***
Kiểm tra màu sắc và font chữ trong cài đặt chung
    [Tags]    page_builder    page_builder_v2     page_builder_v2_02    retail    fnb    salon    hotel    dev    staging    live
    Đi đến page builder
    Chọn random 1 màu sắc trong cài đặt chung và lấy ra mã màu
    Chọn font chữ trong cài đặt chung và lấy ra tên font chữ
    Click button xem trước
    select frame    ${iframe_pb_preview}
    Kiểm tra màu sắc header trên theme giống với màu sắc chủ đề đã chọn    ${background_color}
    Kiểm tra font chữ trên theme giống với font đã chọn                    ${font_name}
    unselect frame
    Click button tiếp tục chỉnh sửa
    Kiểm tra màn hình quay về màn thiết lập ban đầu khi click button tiếp tục chỉnh sửa
    Click button áp dụng trong page builder
    Kiểm tra hiển thị poppup Áp dụng thành công kèm button Xem website
    Kiểm tra hiển thị link website trong popup
    Click button xem website sau khi áp dụng thành công
    Kiểm tra website mở trong tab mới, hiển thị đúng màu sắc và font chữ vừa thiết lập      ${background_color}    ${font_name}
    @{windows}                          get window handles
    switch window                       ${windows}[0]
    Click button sao chép
    Switch Window    NEW
    Kiểm tra link trên popup áp dụng thành công đã được sao chép
    [Teardown]    close all browsers

Kiểm tra thêm mới trang trong Cài đặt trang
    [Tags]    page_builder    page_builder_v2     page_builder_v2_03    retail    fnb    salon    hotel    dev    staging    live
    Đi đến page builder
    Click button add thêm trang mới
    Kiểm tra giao diện ban đầu của popup Thêm trang mới
    Click vào trang về chúng tôi
    Kiểm tra Button Thêm và checkbox Thêm vào menu điều hướng ở đầu trang enable
    Click button Thêm
    Kiểm tra hiển thị màn cài đặt trang với tên trang vừa thêm mới      Về chúng tôi
    Kiểm tra hiển thị màn thiết lập trang Về chúng tôi bao gồm 5 nội dung

    Click button add thêm trang mới
    Kiểm tra giao diện ban đầu của popup Thêm trang mới
    Click vào trang về chúng tôi
    Kiểm tra Button Thêm và checkbox Thêm vào menu điều hướng ở đầu trang enable
    Click button Thêm
    Kiểm tra hiển thị màn cài đặt trang với tên trang vừa thêm mới      Về chúng tôi 1
    Kiểm tra hiển thị màn thiết lập trang Về chúng tôi bao gồm 5 nội dung

    Click button add thêm trang mới
    Kiểm tra giao diện ban đầu của popup Thêm trang mới
    Click vào trang thư viện ảnh
    Kiểm tra Button Thêm và checkbox Thêm vào menu điều hướng ở đầu trang enable
    Click button Thêm
    Kiểm tra hiển thị màn cài đặt trang với tên trang vừa thêm mới      Thư viện ảnh
    Kiểm tra hiển thị màn thiết lập trang Thư viện ảnh bao gồm 4 nội dung

    Click button add thêm trang mới
    Kiểm tra giao diện ban đầu của popup Thêm trang mới
    Click vào trang thư viện ảnh
    Kiểm tra Button Thêm và checkbox Thêm vào menu điều hướng ở đầu trang enable
    Click button Thêm
    Kiểm tra hiển thị màn cài đặt trang với tên trang vừa thêm mới      Thư viện ảnh 1
    Kiểm tra hiển thị màn thiết lập trang Thư viện ảnh bao gồm 4 nội dung

    Click dropdown-list quản lý trang
    Kiểm tra hiển thị dropdown-list Quản lý trang và show ra các trang đã thiết lập, trang tạo mới sẽ xuống dưới cùng    Thư viện ảnh 1
    Click vào Quản lý trang để sang màn Quản lý trang
    Click vào dấu ... ứng với tên section    Trang chủ
    Kiểm tra section trang chủ chỉ được đổi tên không được xóa
    Click button đổi tên, hiển thị popup Đổi tên trang
    Click Hủy hoặc icon X trên popup đổi tên, thoát ra màn Quản lý trang và thông tin vẫn giữ nguyên    Trang chủ
    Click vào dấu ... ứng với tên section    Thư viện ảnh 1
    Kiểm tra section ngoài trang chủ hiển thị option đổi tên và xóa trang
    Click button đổi tên, hiển thị popup Đổi tên trang
    Đổi tên trang
    Kiểm tra màn Quản lý trang được cập nhật thông tin    ${ten_trang_moi}
    Click vào dấu ... ứng với tên section    ${ten_trang_moi}
    Click button đổi tên, hiển thị popup Đổi tên trang
    Click Hủy hoặc icon X trên popup đổi tên, thoát ra màn Quản lý trang và thông tin vẫn giữ nguyên    ${ten_trang_moi}
    Click vào dấu ... ứng với tên section    ${ten_trang_moi}
    Click button xóa trang, hiển thị popup Xóa trang
    Click Hủy hoặc icon X trên popup đổi tên, thoát ra màn Quản lý trang và thông tin vẫn giữ nguyên    ${ten_trang_moi}
    Click vào dấu ... ứng với tên section    ${ten_trang_moi}
    Click button xóa trang, hiển thị popup Xóa trang
    Click Xóa trên popup xóa trang và kiểm tra thoát popup, trang sẽ mất khỏi màn Quản lý trang    ${ten_trang_moi}

    Click button xem trước
    select frame    ${iframe_pb_preview}
    Kiểm tra hiển thị bản xem trước của Banner theo đúng nội dung đã nhập    Về chúng tôi
    Kiểm tra hiển thị bản xem trước của Banner theo đúng nội dung đã nhập    Về chúng tôi 1
    Kiểm tra hiển thị bản xem trước của Banner theo đúng nội dung đã nhập    Thư viện ảnh
    unselect frame
    Click button tiếp tục chỉnh sửa
    Kiểm tra màn hình quay về màn thiết lập ban đầu khi click button tiếp tục chỉnh sửa
    Click button áp dụng trong page builder
    Kiểm tra hiển thị poppup Áp dụng thành công kèm button Xem website
    Kiểm tra hiển thị link website trong popup
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    KIểm tra website mở trong tab mới, hiển thị đúng nội dung vừa thiết lập thêm trang con    Về chúng tôi
    KIểm tra website mở trong tab mới, hiển thị đúng nội dung vừa thiết lập thêm trang con    Về chúng tôi 1
    KIểm tra website mở trong tab mới, hiển thị đúng nội dung vừa thiết lập thêm trang con    Thư viện ảnh
    @{windows}                          get window handles
    switch window                       ${windows}[0]
    Click button sao chép
    Switch Window    NEW
    Kiểm tra link trên popup áp dụng thành công đã được sao chép
    @{windows}                          get window handles
    switch window                       ${windows}[0]
    Tắt popup áp dụng thành công
    [Teardown]      run keywords    Đi đến page builder
    ...    AND    Click dropdown-list quản lý trang
    ...    AND    Click vào Quản lý trang để sang màn Quản lý trang
    ...    AND    run keyword and ignore error    Xóa trang trong quản lý trang    Về chúng tôi
    ...    AND    run keyword and ignore error    Xóa trang trong quản lý trang    Về chúng tôi 1
    ...    AND    run keyword and ignore error    Xóa trang trong quản lý trang    Thư viện ảnh
    ...    AND    run keyword and ignore error    Xóa trang trong quản lý trang    Thư viện ảnh 1
    ...    AND    run keyword and ignore error    Xóa trang trong quản lý trang    ${ten_trang_moi}
    ...    AND    close all browsers

Kiểm tra Thêm trang mới trong Quản lý trang
    [Tags]    page_builder    page_builder_v2     page_builder_v2_04    retail    fnb    salon    hotel    dev    staging    live
    Đi đến page builder
    Click dropdown-list quản lý trang
    Click vào Quản lý trang để sang màn Quản lý trang
    Click button thêm trang mới trong quản lý trang
    Kiểm tra giao diện ban đầu của popup Thêm trang mới
    Click vào trang về chúng tôi
    Kiểm tra Button Thêm và checkbox Thêm vào menu điều hướng ở đầu trang enable
    Click button Thêm
    Kiểm tra hiển thị trang vừa thêm mới ở màn quản lý trang      Về chúng tôi
    Click vào tên trang trong màn hình quản lý trang              Về chúng tôi
    Kiểm tra hiển thị màn thiết lập trang Về chúng tôi bao gồm 5 nội dung

    Click dropdown-list quản lý trang
    Click vào Quản lý trang để sang màn Quản lý trang
    Click button thêm trang mới trong quản lý trang
    Click vào trang về chúng tôi
    Click button Thêm
    Kiểm tra hiển thị trang vừa thêm mới ở màn quản lý trang      Về chúng tôi 1
    Click vào tên trang trong màn hình quản lý trang              Về chúng tôi 1
    Kiểm tra hiển thị màn thiết lập trang Về chúng tôi bao gồm 5 nội dung

    Click dropdown-list quản lý trang
    Click vào Quản lý trang để sang màn Quản lý trang
    Click button thêm trang mới trong quản lý trang
    Click vào trang thư viện ảnh
    Kiểm tra Button Thêm và checkbox Thêm vào menu điều hướng ở đầu trang enable
    Click button Thêm
    Kiểm tra hiển thị trang vừa thêm mới ở màn quản lý trang      Thư viện ảnh
    Click vào tên trang trong màn hình quản lý trang              Thư viện ảnh
    Kiểm tra hiển thị màn thiết lập trang Thư viện ảnh bao gồm 4 nội dung

    Click dropdown-list quản lý trang
    Click vào Quản lý trang để sang màn Quản lý trang
    Click button thêm trang mới trong quản lý trang
    Click vào trang thư viện ảnh
    Click button Thêm
    Kiểm tra hiển thị trang vừa thêm mới ở màn quản lý trang      Thư viện ảnh 1
    Click vào tên trang trong màn hình quản lý trang              Thư viện ảnh 1
    Kiểm tra hiển thị màn thiết lập trang Thư viện ảnh bao gồm 4 nội dung

    Click button xem trước
    select frame    ${iframe_pb_preview}
    Kiểm tra hiển thị bản xem trước của Banner theo đúng nội dung đã nhập    Về chúng tôi
    Kiểm tra hiển thị bản xem trước của Banner theo đúng nội dung đã nhập    Về chúng tôi 1
    Kiểm tra hiển thị bản xem trước của Banner theo đúng nội dung đã nhập    Thư viện ảnh
    Kiểm tra hiển thị bản xem trước của Banner theo đúng nội dung đã nhập    Thư viện ảnh 1
    unselect frame
    Click button tiếp tục chỉnh sửa
    Kiểm tra màn hình quay về màn thiết lập ban đầu khi click button tiếp tục chỉnh sửa
    Click button áp dụng trong page builder
    Kiểm tra hiển thị poppup Áp dụng thành công kèm button Xem website
    Kiểm tra hiển thị link website trong popup
    Click button xem website sau khi áp dụng thành công
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    KIểm tra website mở trong tab mới, hiển thị đúng nội dung vừa thiết lập thêm trang con    Về chúng tôi
    KIểm tra website mở trong tab mới, hiển thị đúng nội dung vừa thiết lập thêm trang con    Về chúng tôi 1
    KIểm tra website mở trong tab mới, hiển thị đúng nội dung vừa thiết lập thêm trang con    Thư viện ảnh
    KIểm tra website mở trong tab mới, hiển thị đúng nội dung vừa thiết lập thêm trang con    Thư viện ảnh 1
    @{windows}                          get window handles
    switch window                       ${windows}[0]
    Click button sao chép
    Switch Window    NEW
    Kiểm tra link trên popup áp dụng thành công đã được sao chép
    @{windows}                          get window handles
    switch window                       ${windows}[0]
    Tắt popup áp dụng thành công
    [Teardown]      run keywords    Đi đến page builder
    ...    AND    Click dropdown-list quản lý trang
    ...    AND    Click vào Quản lý trang để sang màn Quản lý trang
    ...    AND    run keyword and ignore error    Xóa trang trong quản lý trang    Về chúng tôi
    ...    AND    run keyword and ignore error    Xóa trang trong quản lý trang    Về chúng tôi 1
    ...    AND    run keyword and ignore error    Xóa trang trong quản lý trang    Thư viện ảnh
    ...    AND    run keyword and ignore error    Xóa trang trong quản lý trang    Thư viện ảnh 1
    ...    AND    close all browsers
*** Keywords ***
Kiểm tra website mở trong tab mới, hiển thị đúng màu sắc và font chữ vừa thiết lập
    [Arguments]    ${background_color}    ${font_name}
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    Kiểm tra màu sắc header trên theme giống với màu sắc chủ đề đã chọn    ${background_color}
    Kiểm tra font chữ trên theme giống với font đã chọn                    ${font_name}

Kiểm tra link trên popup áp dụng thành công đã được sao chép
    #Paste URL in Address Bar
    Press Keys    NONE    CTRL+L    # Chọn thanh địa chỉ
    Press Keys    NONE    CTRL+V    # Dán URL từ clipboard
    Press Keys    NONE    ENTER     # Nhấn Enter để truy cập
    wait until page finish loading
    ${current_url}    get current url
    should contain    ${current_url}    ${website}

KIểm tra website mở trong tab mới, hiển thị đúng nội dung vừa thiết lập thêm trang con
    [Arguments]    ${ten_trang}
    page should contain element    //a[@rel="noreferrer"]/p[text()='${ten_trang}']

