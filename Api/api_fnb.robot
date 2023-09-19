*** Settings ***
Library           Collections
Library           JSONLibrary
Library           RequestsLibrary
Library           String
Library           StringFormat
Library           BuiltIn

*** Variables ***
*** Keywords ***
api tạo bàn
    [Arguments]    ${ten_ban}    ${vi_tri}
    ${headers}     Create Dictionary    Authorization=${bearer_token}    content-type=application/json;charset=utf-8     Retailer=${RETAILER_NAME}    Branchid=${BRANCH_ID}
    ${body}    catenate    {"Table":{"Id":0,"Name":"${ten_ban}","GroupId":101887,"Position":${vi_tri}}}
    log    ${body}
    Create Session    API     https://fnb.kiotviet.vn     headers=${headers}    verify=True
    ${response}=     Post Request    API    /api/tables     data=${body}
    log    ${response.text}
    Should Be Equal As Strings    ${response.status_code}    200
    [Return]      ${response}

tạo bàn
    [Arguments]    ${a}    ${b}
    FOR    ${i}    IN RANGE    100
        api tạo bàn    bàn auto ${a}    ${b}
        ${a}    evaluate    ${a}+1
        ${b}    evaluate    ${b}+1
    END

Gửi yêu cầu gọi món
    [Arguments]     ${merchant_id}=419605    ${table_id}=220337
    ${headers}     Create Dictionary    Authorization=${bearer_token}    content-type=application/json;charset=utf-8     Retailer=${RETAILER_NAME}    Branchid=${BRANCH_ID}
    ${body}    catenate    {"refMerchantId":"${merchant_id}","refBranchId":"${BRANCH_ID}","refTableId":"${table_id}","items":[{"productId":321756,"price":24000,"Quantity":1,"toppings":[]}],"code":"faef4a65-646a-4c64-9df2-6d9b6674e565"}
    log    ${body}
    Create Session    API     https://gateway.kiotvietweb.vn     headers=${headers}    verify=True
    ${response}=     Post Request    API    /api/v1/fnb/consumer/create/order     data=${body}
    log    ${response.text}
    Should Be Equal As Strings    ${response.status_code}    200
    [Return]      ${response}

Get thông tin bàn theo tên
    [Arguments]    ${stt}
    ${path}    set variable    /api/tables?format=json&Includes=TableGroup&%24inlinecount=allpages&%24top=15&%24filter=(IsActive+eq+true+and+substringof(%27b%C3%A0n+auto+${stt}%27%2CName))
    ${headers}     Create Dictionary    Authorization=${bearer_token}    content-type=application/json;charset=utf-8     Retailer=${RETAILER_NAME}    Branchid=${BRANCH_ID}        Referer=https://fnb.kiotviet.vn/testfnbdev41/     X-Retailer-Code=${RETAILER_NAME}    X-Retailer-Id=419605
    Create Session    API     https://fnb.kiotviet.vn         verify=True
    ${response}=     Get Request    API    ${path}    headers=${headers}
    log    ${response.text}
    Should Be Equal As Strings    ${response.status_code}    200
    [Return]      ${response}

get table_id
    @{list_table_id}    create list
    FOR    ${i}    IN RANGE    100
        ${i}    evaluate    ${i}+1
        ${response}    Get thông tin bàn theo tên       ${i}
        ${table_id}    get value from json    ${response.json()}    $..Data[?(@.Name=='bàn auto ${i}')].Id
        ${table_id}    set variable    ${table_id}[0]
        append to list    ${list_table_id}    ${table_id}
        log    ${list_table_id}
    END
    log    ${list_table_id}