*** Settings ***
Library           Collections
Library           JSONLibrary
Library           RequestsLibrary
Library           String
Library           StringFormat
Library           BuiltIn

*** Variables ***
#${bearer_token}    Bearer eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiIsImtpZCI6IndYYSJ9.eyJpc3MiOiJrdnNzand0Iiwic3ViIjoxMDAwOCwiaWF0IjoxNjg3ODU3NDQ4LCJleHAiOjE2OTAyNzY2NDgsInByZWZlcnJlZF91c2VybmFtZSI6ImFkbWluIiwicm9sZXMiOlsiVXNlciJdLCJrdnNvdXJjZSI6ImZuYiIsImt2c2VzIjoiMzJjYjc0NTZhNTYyNGMzODkxM2EzYmY1MmQxYzVlMjIiLCJrdnVpZCI6MTAwMDgsImt2dWd2bmFtZSI6InRlc3RmbmJkZXY0MSIsImt2bGFuZyI6InZpLVZOIiwia3Z1dHlwZSI6MCwia3Z1bGltaXQiOiJGYWxzZSIsImt2dWFkbWluIjoiVHJ1ZSIsImt2dWFjdCI6IlRydWUiLCJrdnVsaW1pdHRyYW5zIjoiRmFsc2UiLCJrdnVzaG93c3VtIjoiVHJ1ZSIsImt2YmlkIjoxNzk2LCJrdnJpbmRpZCI6MTUsImt2cmNvZGUiOiJ0ZXN0Zm5iZGV2NDEiLCJrdnJpZCI6NDE5NjA1LCJrdnVyaWQiOjQxOTYwNSwia3ZyZ2lkIjoxNSwicGVybXMiOiIifQ.k7EEl_vq1H4aJ_Ai34ur_kWozXnMxrgunrXcAV142GI8wygwTWUGAL4msy_RpUhgXNiuk3sAMOqJ4bLcNd4Tw3D8tHxv0n1ur0rJTpY3NyGUVPPh9jYloo_hRadDUsJvUp78H7FBPxLZ7VvuIn2YbjchaWisN3Mf-96-ndH137TYlidUFGW1AxsIE6AItsnNfraLRL3yrv3MxBtZS3kdvSnmE7Kp5x_8Jg4rOMKh3BWXK4TEPtCWupAcCyZeU4hXYwQMmxy9NWUyWHybgOIIjD49VQR6AZi4efEv04GhaEESAYdrtwt2nGBTDfa7KLifi2ThWsNPfpPkP8kdSWieew
${RETAILER_NAME}    testfnbdev41
${BRANCH_ID}        1796
${bearer_token}    Bearer eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiIsImtpZCI6IndYYSJ9.eyJpc3MiOiJrdnNzand0Iiwic3ViIjoxMDAwOCwiaWF0IjoxNjg3ODU3NDQ4LCJleHAiOjE2OTAyNzY2NDgsInByZWZlcnJlZF91c2VybmFtZSI6ImFkbWluIiwicm9sZXMiOlsiVXNlciJdLCJrdnNvdXJjZSI6ImZuYiIsImt2c2VzIjoiMzJjYjc0NTZhNTYyNGMzODkxM2EzYmY1MmQxYzVlMjIiLCJrdnVpZCI6MTAwMDgsImt2dWd2bmFtZSI6InRlc3RmbmJkZXY0MSIsImt2bGFuZyI6InZpLVZOIiwia3Z1dHlwZSI6MCwia3Z1bGltaXQiOiJGYWxzZSIsImt2dWFkbWluIjoiVHJ1ZSIsImt2dWFjdCI6IlRydWUiLCJrdnVsaW1pdHRyYW5zIjoiRmFsc2UiLCJrdnVzaG93c3VtIjoiVHJ1ZSIsImt2YmlkIjoxNzk2LCJrdnJpbmRpZCI6MTUsImt2cmNvZGUiOiJ0ZXN0Zm5iZGV2NDEiLCJrdnJpZCI6NDE5NjA1LCJrdnVyaWQiOjQxOTYwNSwia3ZyZ2lkIjoxNSwicGVybXMiOiIifQ.k7EEl_vq1H4aJ_Ai34ur_kWozXnMxrgunrXcAV142GI8wygwTWUGAL4msy_RpUhgXNiuk3sAMOqJ4bLcNd4Tw3D8tHxv0n1ur0rJTpY3NyGUVPPh9jYloo_hRadDUsJvUp78H7FBPxLZ7VvuIn2YbjchaWisN3Mf-96-ndH137TYlidUFGW1AxsIE6AItsnNfraLRL3yrv3MxBtZS3kdvSnmE7Kp5x_8Jg4rOMKh3BWXK4TEPtCWupAcCyZeU4hXYwQMmxy9NWUyWHybgOIIjD49VQR6AZi4efEv04GhaEESAYdrtwt2nGBTDfa7KLifi2ThWsNPfpPkP8kdSWieew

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
    Create Session    API     https://gateway.mykiot.vn     headers=${headers}    verify=True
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