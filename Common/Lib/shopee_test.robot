*** Settings ***
Library    ./authorize.py
Library    ./number.py
Library    JSONLibrary
Library    RequestsLibrary
Library    StringFormat
Library    String
Resource   common_web_keywords.robot
Resource   ../../Api/api_sendo.robot
Resource   ../../Resources/Environment_Data/Env_Product/default.robot
Library    ImageToTextLibrary

*** Keywords ***
Shopee test
    ${timestamp}=    get timestamp
    ${host}     Catenate    https://partner.test-stable.shopeemobile.com
    ${path}     Catenate    /api/v1/item/get
    ${partner_id}   Catenate    100734
    ${partner_key}  Catenate    1e22f9756a2bc61b87ee3041be757e8c23bee112dae88be47dc00ad837530c55
    ${data}        StringFormat.Format String   {{"item_id":{0},"shopid":{1},"partner_id":{2},"timestamp":{3}}}   992850  2962    ${partner_id}  ${timestamp}
    ${sign}=    get signature    ${host}    ${path}    ${data}   ${partner_key}
    ${headers}=    Create Dictionary    Authorization=${sign}   Content-Type=application/json
    Create Session    API    ${host}   verify=False   timeout=${timeout}     max_retries=${max_retries}
    ${resp1}=    Post Request    API   ${path}   data=${data}    headers=${headers}
    log    ${resp1.status_code}
    Log    ${resp1.request.body}
    Log    ${resp1.json()}
    Should Be Equal As Strings    ${resp1.status_code}    200
    log    test

lazada test
    ${timestamp}        get milli timestamp
    ${host}             catenate    https://api.lazada.vn/rest
    ${path}             catenate    /product/item/get
    ${access_token}     catenate    50000700f32Bk5nraaagYfowgSSi7ijUhKxVGoHOmvlq1eb940eezFlxODB3chy
    ${app_key}          catenate    101343
    ${sign_method}      catenate    sha256
    ${item_id}          catenate    1482976428
    ${seller_sku}       catenate    6183889561
    ${secret_key}       catenate    fq3PbbVkM8dGjPTUewuTBRCWAlO1yuql
    ${param}            catenate    access_token=${access_token}&app_key=${app_key}&item_id=${item_id}&sign_method=${sign_method}&timestamp=${timestamp}
    ${sign}             get signature lazada    ${path}     ${param}    ${secret_key}
    ${param}            create dictionary
    ...     app_key=${app_key}
    ...     access_token=${access_token}
    ...     sign_method=${sign_method}
    ...     timestamp=${timestamp}
    ...     item_id=${item_id}
    ...     sign=${sign}
    log    ${sign}
    ${headers}=    Create Dictionary      Content-Type=application/json
    Create Session    API    ${host}   verify=False   timeout=${timeout}     max_retries=${max_retries}
    log    ${path}
    ${resp1}=    Get Request    API   ${path}   params=${param}     headers=${headers}
    log    ${resp1.status_code}
    Log    ${resp1.request.body}
    Log    ${resp1.json()}

*** Variables ***
&{trang_thai_dic}  1=Chờ xử lý  2=Đang giao hàng  3=Giao thành công
&{dict}     a=1     b=2
@{test}     1   2
${endpoint_product_shopee_sample}       /omnichannel/getproductbychannelid?ChannelId={{channel_id}}&BranchId={{branch_id}}&channelType=2
*** Keywords ***
set new variable
    [Arguments]    ${value}     ${variable}=test1
    set test variable    ${${variable}}     ${value}

Log skip test condition
    ${skip}   ${value}    Run Keyword And Ignore Error    run keywords
    ...     should contain    ${TEST TAGS}   important
    ...     AND
    ...     should be equal   '${TEST STATUS}'    'FAIL'
    set suite variable     ${skip}    ${skip}

Check test run condition
    Run Keyword And Ignore Error     run keyword if    '${skip}'=='PASS'    fail   SKIP TEST

check
    should be equal as numbers    1     3
    close all browsers

*** Test Cases ***
test
    [Tags]    11221
    ${a}    get from dictionary    ${trang_thai_dic}      1