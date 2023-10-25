*** Settings ***
Resource    ../../Common/Lib/import.robot
Resource    ../../Api/import_api.robot
*** Keywords ***
Click button xem thử đầu tiên trong chợ giao diện
    wait element and click                  ${button_xem_thu_dau_tien}

Click theme đầu tiên trong chợ giao diện
    wait element and click                  ${theme_dau_tien_trong_cho_giao_dien}

Click theme chưa áp dụng đầu tiên trong chợ giao diện
    wait element and click                  ${theme_chua_ap_dung_dau_tien}

Click button xem thử
    wait element and click                  ${button_xem_thu}

Click button áp dụng giao diện
    wait element and click                  ${button_ap_dung_giao_dien}

Click link breadcrum chợ giao diện
    wait element and click                  ${breadcrum_cho_giao_dien}

Click theme đang áp dụng
    wait element and click                  ${theme_dang_ap_dung}

Click button chỉnh sửa giao diện
    wait element and click                  ${button_chinh_sua_giao_dien}

Click button preview máy tính
    wait element and click                  ${button_preview_may_tinh}

Click button preview điện thoại
    wait element and click                  ${button_preview_dien_thoai}

Click button khám phá thêm
    wait element and click                  ${button_kham_pha_them}

*** Variables ***
${button_xem_thu}                           //button[text()="Xem thử"]
${menu_giao_dien_cua_hang}                  //*[text()="QUẢN LÝ CỬA HÀNG"]/following-sibling::div[1]//*[text()="Giao diện cửa hàng"]
${button_xem_thu_dau_tien}                  (//button[text()="Xem thử"])[1]
${theme_chua_ap_dung_dau_tien}              (//button[text()="Xem thử"])[1]/parent::*/preceding-sibling::*
${theme_dau_tien_trong_cho_giao_dien}       (//*[@alt="theme item"])[1]
${button_ap_dung_giao_dien}                 //button[text()="Áp dụng giao diện"]
${breadcrum_cho_giao_dien}                  //a[text()="Chợ giao diện"]
${theme_dang_ap_dung}                       (//button[text()="Đang áp dụng"])[1]/parent::*/preceding-sibling::*
${button_chinh_sua_giao_dien}               //button[text()="Chỉnh sửa giao diện"]
${button_preview_may_tinh}                  //button[text()="Máy tính"]
${button_preview_dien_thoai}                //button[text()="Máy tính"]
${button_kham_pha_them}                     //button[text()="Khám phá thêm"]