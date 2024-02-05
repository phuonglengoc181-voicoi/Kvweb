*** Settings ***
Library           Collections
Library           JSONLibrary
Library           RequestsLibrary
Library           String
Library           StringFormat
Library           BuiltIn
Resource          api_merchants.robot

*** Keywords ***
API get danh sách features của merchant
    ${headers}     Create Dictionary        Authorization=${bearer_token}    Accept=application/json
    Create Session    API     ${api_gateway_url}     headers=${headers}    verify=True
    ${response}=     Get Request    API    /v2/merchants/features
    log    ${response.text}
    Should Be Equal As Strings    ${response.status_code}    200
    [Return]      ${response}

API get chi tiết thông tin về feature
    ${headers}     Create Dictionary        Authorization=${bearer_token}    Content-Type=application/json; charset=utf-8
    Create Session    API     ${api_gateway_url}     headers=${headers}    verify=True
    ${response}=     Get Request    API    /v2/merchants/features/social_chat
    log    ${response.text}
    Should Be Equal As Strings    ${response.status_code}    200
    [Return]      ${response}

API update thông tin của feature cửa hàng kvweb
    [Documentation]    chưa nghĩ ra cách tùy biến, tạm thời hardcode
#    [Arguments]    ${type}
    ${headers}     Create Dictionary        Authorization=${bearer_token}    Accept=application/json, text/plain, */*       Content-Type=application/json
    ${body1}    catenate    { "id": "654c5b6f4dfe59ace2d95ca6", "name": "Liên hệ bằng hotline và chat", "merchant_id": "6e671ae6b69f3f92bd52d6d90d3f16e5", "platform": "retail", "settings": [ { "code_name": "messenger", "name": "Messenger", "is_active": false, "value": "", "help_link": "https://www.thegioididong.com/game-app/cach-lay-link-trang-ca-nhan-fanpage-link-bai-viet-tren-1293304" }, { "code_name": "zalo", "name": "Zalo", "is_active": false, "value": "", "help_link": "https://cellphones.com.vn/sforum/luu-ngay-3-cach-lay-link-zalo-cuc-de-duoi-day-chac-chan-ban-se-can" }, { "code_name": "telegram", "name": "Telegram", "is_active": true, "value": "035 577 1199", "help_link": "https://infofinance.vn/cach-lay-link-telegram-ca-nhan-tren-dien-thoai/" }, { "code_name": "hotline", "name": "Hotline", "is_active": true, "value": "0355771199" } ], "type": "social_chat", "enable": true, "branch_id": "8684424a371170f0f775f133512b9095", "updated_at": 1706735205 }
    ${body2}    catenate    {"id":"64dae88e011e8ddc9d2fca26","name":"Liên hệ bằng hotline và chat","merchant_id":"dbb6978d937bcd8b28ad7c8ed5da536d","platform":"retail","settings":[{"code_name":"messenger","name":"Messenger","is_active":false,"value":"","help_link":"https://www.thegioididong.com/game-app/cach-lay-link-trang-ca-nhan-fanpage-link-bai-viet-tren-1293304"},{"code_name":"zalo","name":"Zalo","is_active":false,"value":"0989456123","help_link":"https://cellphones.com.vn/sforum/luu-ngay-3-cach-lay-link-zalo-cuc-de-duoi-day-chac-chan-ban-se-can "},{"code_name":"telegram","name":"Telegram","is_active":false,"value":"","help_link":"https://infofinance.vn/cach-lay-link-telegram-ca-nhan-tren-dien-thoai/ "},{"code_name":"hotline","name":"Hotline","is_active":true,"value":"0355771199"}],"type":"social_chat","enable":true,"branch_id":"d7ca3214f6f72e8c31431e1ac7e6e7f9","updated_at":1707106548}
    ${body}    set variable if    '${RETAILER_NAME}'=='kvweb'    ${body1}      ${body2}
    Create Session    API     ${api_gateway_url}     headers=${headers}    verify=True
    ${response}=     Put Request    API    /v2/merchants/features/social_chat       data=${body}
    log    ${response.text}
    Should Be Equal As Strings    ${response.status_code}    200
    [Return]      ${response}

API lấy thông tin chi tiết feature của merchant cho Theme Retail
    ${merchant_id}    Get merchant id
    ${branch_id_theme}    Get branch id theme
    ${headers}     Create Dictionary        Authorization=${bearer_token}    Accept=application/json
    Create Session    API     ${api_gateway_url}     headers=${headers}    verify=True
    ${response}=     Get Request    API    /v2/merchants/features/by-merchant-id?platform=retail&merchant_id=${merchant_id}&branch_id=${branch_id_theme}&type=social_chat
    log    ${response.text}
    Should Be Equal As Strings    ${response.status_code}    200
    [Return]      ${response}