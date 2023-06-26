*** Settings ***
Library           Collections
Library           RequestsLibrary
Library           SeleniumLibrary
Library           OperatingSystem
Library           String
Library           JSONLibrary
Library           StringFormat

*** Keywords ***
Create receipt category
    [Arguments]    ${name}    ${hach_toan}
    ${data_str}    StringFormat.Format String    {{"Group":{{"FlowType":1,"UsedForFinancialReporting":{1},"Name":"{0}"}}}}    ${name}    ${hach_toan}
    Log    ${data_str}
    ${headers1}=    Create Dictionary    Authorization=${bearertoken}    Content-Type=application/json;charset=utf-8
    Create Session    lolo    ${API_URL}    cookies=${resp.cookies}     verify=True   timeout=${timeout}     max_retries=${max_retries}
    ${resp3}=    Post Request    lolo    /cashflow/groups    data=${data_str}    headers=${headers1}
    Log    ${resp3.request.body}
    Log    ${resp3.json()}
    Log    ${resp3.status_code}
    Should Be Equal As Strings    ${resp3.status_code}    200

Create payment category
    [Arguments]    ${name}    ${hach_toan}
    ${data_str}    StringFormat.Format String    {{"Group":{{"FlowType":2,"UsedForFinancialReporting":{1},"Name":"{0}"}}}}    ${name}    ${hach_toan}
    Log    ${data_str}
    ${headers1}=    Create Dictionary    Authorization=${bearertoken}    Content-Type=application/json;charset=utf-8
    Create Session    lolo    ${API_URL}    cookies=${resp.cookies}     verify=True   timeout=${timeout}     max_retries=${max_retries}
    ${resp3}=    Post Request    lolo    /cashflow/groups    data=${data_str}    headers=${headers1}
    Log    ${resp3.request.body}
    Log    ${resp3.json()}
    Log    ${resp3.status_code}
    Should Be Equal As Strings    ${resp3.status_code}    200

Create bank account
    [Arguments]    ${ten_tk}    ${so_tk}
    ${data_str}    StringFormat.Format String    {{"BankAcc":{{"Bank":"{0}","Account":"{1}","BankCode":"Vietcombank","BankName":"Ngân hàng TMCP Ngoại thương Việt Nam","Branch":"","AccountName":""}}}}    ${ten_tk}    ${so_tk}
    Log    ${data_str}
    ${headers1}=    Create Dictionary    Authorization=${bearertoken}    Content-Type=application/json;charset=utf-8
    Create Session    lolo    ${API_URL}    cookies=${resp.cookies}     verify=True   timeout=${timeout}     max_retries=${max_retries}
    ${resp3}=    Post Request    lolo    //bankaccount    data=${data_str}    headers=${headers1}
    Log    ${resp3.request.body}
    Log    ${resp3.json()}
    Log    ${resp3.status_code}
    Should Be Equal As Strings    ${resp3.status_code}    200

Add partner
    [Arguments]    ${ten}    ${sdt}
    ${data_str}    StringFormat.Format String    {{"Partner":{{"temploc":"","tempw":"","Name":"{0}","ContactNo":"{1}","LocationName":"","WardName":""}}}}    ${ten}    ${sdt}
    Log    ${data_str}
    ${headers1}=    Create Dictionary    Authorization=${bearertoken}    Content-Type=application/json;charset=utf-8
    Create Session    lolo    ${API_URL}    cookies=${resp.cookies}     verify=True   timeout=${timeout}     max_retries=${max_retries}
    ${resp3}=    Post Request    lolo    /partners    data=${data_str}    headers=${headers1}
    Log    ${resp3.request.body}
    Log    ${resp3.json()}
    Log    ${resp3.status_code}
    Should Be Equal As Strings    ${resp3.status_code}    200
