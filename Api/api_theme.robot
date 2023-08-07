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