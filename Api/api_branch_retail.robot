*** Settings ***
Library           DateTime
Library           Collections
Library           JSONLibrary
Library           RequestsLibrary
Library           String
Library           StringFormat
Library           BuiltIn
Resource          api_merchants.robot
Resource          api_access.robot

*** Keywords ***
API create branch
    [Arguments]    ${branch_name}=random        ${sdt}=random       ${email}=random     ${address}=1A Yết Kiêu       ${khu_vuc}=Hà Nội - Quận Hoàn Kiếm     ${phuong_xa}=Phường Trần Hưng Đạo
    ${random}     generate random string     7     [NUMBERS]
    ${sdt}     set variable if        '${sdt}'=='random'    ${random}       ${sdt}
    ${sdt}    run keyword if    '${sdt}'=='${random}'    catenate    098${random}    ELSE    catenate    ${sdt}

    ${text}                  generate random string      20    [LETTERS][NUMBERS]
    ${email}    set variable if     '${email}'!='random'      ${email}     ${text}
    ${email}    run keyword if    '${email}'=='${text}'    catenate    ${email}@gmail.com    ELSE    catenate    ${email}

    ${name}                  generate random string      5    [LETTERS][NUMBERS]
    ${branch_name}    set variable if     '${branch_name}'!='random'      ${branch_name}     ${name}
    ${branch_name}    run keyword if    '${branch_name}'=='${name}'    catenate    chi nhánh ${branch_name}    ELSE    catenate    ${branch_name}

    ${headers}     Create Dictionary        Authorization=${bearer_token}    Content-Type=application/json    retailer=${RETAILER_NAME}         branchid=${BRANCH_ID}
    ${body}    catenate    { "Branch": { "timeSheetBranchSetting": { "workingDays": [ 1, 2, 3, 4, 5, 6, 0 ] }, "temploc": "${khu_vuc}", "tempw": "${phuong_xa}", "ContactNumber": "${sdt}", "SubContactNumber": "", "Name": "${branch_name}", "Email": "${email}", "Address": "1A Yết Kiêu", "LocationName": "${khu_vuc}", "WardName": "${phuong_xa}", "LocationId": 243, "WardId": 30, "AdministrativeAreaId": null }, "BranchSetting": { "workingDays": [ 1, 2, 3, 4, 5, 6, 0 ] }, "IsAddMore": false, "IsRemove": false, "ApplyFrom": null }
    Create Session    API     ${API_URL}     headers=${headers}    verify=True
    ${response}=     Post Request    API    /branchs        data=${body}
    log    ${response.text}
    Should Be Equal As Strings    ${response.status_code}    200
    [Return]      ${response}     ${branch_name}

API delete branch
    [Arguments]    ${branch_name}
    ${id}    Get branch id theo branch name      ${branch_name}
    # Mã hóa tên chi nhánh tiếng Việt
#    ${encoded_branch_name}=    Evaluate    urllib.parse.quote("${branch_name}")    modules=urllib.parse
#    ${encoded_branch_name}    convert to string    ${encoded_branch_name}
    ${headers}     Create Dictionary        Authorization=${bearer_token}    Content-Type=application/json      Accept=application/json, text/plain, */*     accept-language=vi     retailer=${RETAILER_NAME}         branchid=${BRANCH_ID}
    ${body}    catenate    { "Id": "${id}", "CompareBranchName": "${branch_name}" }
    Create Session    API     ${API_URL}     headers=${headers}    verify=True
    ${response}=     Delete Request    API    /branchs      data=${body}
    log    ${response.text}
    Should Be Equal As Strings    ${response.status_code}    200
    [Return]      ${response}

API get branch info
    [Arguments]    ${branch_name}
    ${id}    Get branch id theo branch name      ${branch_name}
    ${headers}     Create Dictionary        Authorization=${bearer_token}    Content-Type=application/json        retailer=${RETAILER_NAME}         branchid=${BRANCH_ID}
    Create Session    API     ${API_URL}     headers=${headers}    verify=True
    ${response}=     Get Request    API    /branchs/${id}
    log    ${response.text}
    Should Be Equal As Strings    ${response.status_code}    200
    [Return]      ${response}

API update branch name
    [Arguments]    ${old_branch_name}       ${new_branch_name}=random
    ${id}    Get branch id theo branch name      ${old_branch_name}
    ${name}                  generate random string      5    [LETTERS][NUMBERS]
    ${new_branch_name}    set variable if     '${new_branch_name}'!='random'      ${new_branch_name}     ${name}
    ${new_branch_name}    run keyword if    '${new_branch_name}'=='${name}'    catenate    chi nhánh ${new_branch_name}    ELSE    catenate    ${new_branch_name}
    ${resp}    API get branch info    ${old_branch_name}
    ${body}      replace string    ${resp.text}    ${old_branch_name}   ${new_branch_name}
    ${headers}     Create Dictionary        Authorization=${bearer_token}    Content-Type=application/json    retailer=${RETAILER_NAME}         branchid=${BRANCH_ID}
    ${data}    catenate      {"Branch": ${body}, "BranchSetting": { "workingDays": [ 1, 2, 3, 4, 5, 6, 0 ] }, "IsAddMore": false, "IsRemove": false, "ApplyFrom": null }
    Create Session    API     ${API_URL}     headers=${headers}    verify=True
    ${response}=     Post Request    API    /branchs        data=${data}
    log    ${response.text}
    Should Be Equal As Strings    ${response.status_code}    200
    [Return]      ${response}     ${new_branch_name}
