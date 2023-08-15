*** Settings ***
Resource    api_access.robot
*** Keywords ***
Áp dụng giao diện Mỹ phẩm chính hãng Saki
    ${headers}     Create Dictionary    Authorization=${bearer_token}    Accept=application/json, text/plain, */*
    Create Session    API     ${api_gateway_url}     headers=${headers}    verify=True
    ${response}=     Post Request    API    /v1/retail/merchant/apply-theme/cosmetic_3
    log    ${response.text}
    Should Be Equal As Strings    ${response.status_code}    200
    [Return]      ${response}

Áp dụng giao diện Tạp hóa MINIMARK
    ${headers}     Create Dictionary    Authorization=${bearer_token}    Accept=application/json, text/plain, */*
    Create Session    API     ${api_gateway_url}     headers=${headers}    verify=True
    ${response}=     Post Request    API    /v1/retail/merchant/apply-theme/grocery_2
    log    ${response.text}
    Should Be Equal As Strings    ${response.status_code}    200
    [Return]      ${response}

Điều chỉnh thứ tự cho bảng giá Nước ngọt lên đầu trang
    ${headers}     Create Dictionary    Authorization=${bearer_token}    Accept=application/json, text/plain, */*   Content-Type=application/json
    ${body}    set variable    {"category_order":[${category_order}]}
    Create Session    API     ${api_gateway_url}     headers=${headers}    verify=True
    ${response}=     Put Request    API    /v1/retail/merchant/categories/reorder-category   data=${body}
    log    ${response.text}
    Should Be Equal As Strings    ${response.status_code}    200
    [Return]      ${response}