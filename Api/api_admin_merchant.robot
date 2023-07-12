*** Settings ***
Resource    api_access.robot
*** Keywords ***
Get thông tin cửa hàng
    ${header}    Create Dictionary    Authorization=${bearertoken}
    Create Session    lolo    ${api_gateway_url}         verify=True   timeout=${timeout}     max_retries=${max_retries}
    ${resp1}=    RequestsLibrary.Get Request    lolo    /v1/retail/branch/info    headers=${header}
    Log   ${resp1.text}
    Should Be Equal As Strings    ${resp1.status_code}    200
    [Return]    ${resp1}