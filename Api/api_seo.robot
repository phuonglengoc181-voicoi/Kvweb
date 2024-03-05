*** Settings ***
Library           Collections
Library           JSONLibrary
Library           RequestsLibrary
Library           String
Library           StringFormat
Library           BuiltIn

*** Keywords ***
API lấy thông tin seo theo page
    ${headers}     Create Dictionary        Authorization=${bearer_token}    Accept=application/json
    Create Session    API     ${api_gateway_kvw}     headers=${headers}    verify=True
    ${response}=     Get Request    API    /v2/merchants/seo/homepage
    log    ${response.text}
    Should Be Equal As Strings    ${response.status_code}    200
    [Return]      ${response}

API cập nhật thông tin seo theo page
    [Arguments]    ${tieu_de}=random        ${mo_ta}=random         ${link_anh}=random
    ${random1}     generate random string     10     [LETTERS][NUMBERS]
    ${tieu_de}     set variable if        '${tieu_de}'=='random'    ${random1}       ${tieu_de}
    ${random2}     generate random string     10     [LETTERS][NUMBERS]
    ${mo_ta}     set variable if        '${mo_ta}'=='random'    ${random2}       ${mo_ta}
    ${random3}     generate random string     10     [LETTERS][NUMBERS]
    ${link_anh}     set variable if        '${link_anh}'=='random'    ${random3}       ${link_anh}
    ${response}    API lấy thông tin seo theo page
    ${shared_image}    get value from json    ${response.json()}        $..shared_image
    ${shared_image}    set variable    ${shared_image}[0]
    ${description}    get value from json    ${response.json()}        $..description
    ${description}    set variable    ${description}[0]
    ${title}        get value from json    ${response.json()}        $..title
    ${title}    set variable    ${title}[0]
    ${tieu_de}     set variable if        '${tieu_de}'=='${random1}'    ${title}       ${tieu_de}
    ${mo_ta}     set variable if        '${mo_ta}'=='${random2}'    ${description}       ${mo_ta}
    ${link_anh}     set variable if        '${link_anh}'=='${random3}'    ${shared_image}       ${link_anh}
    log    ${tieu_de}
    log    ${mo_ta}
    log    ${link_anh}
    ${headers}     Create Dictionary        Authorization=${bearer_token}    Accept=application/json, text/plain, */*       Content-Type=application/json
    ${body}    set variable    { "title": "${tieu_de}", "description": "${mo_ta}", "metadata": { "shared_image": "${link_anh}" } }
    log    ${body}
    Create Session    API     ${api_gateway_kvw}     headers=${headers}    verify=True
    ${response}=     Put Request    API    /v2/merchants/seo/homepage      data=${body}
    log    ${response.text}
    Should Be Equal As Strings    ${response.status_code}    200
    [Return]      ${response}



