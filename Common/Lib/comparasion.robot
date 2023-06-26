*** Keywords ***
Compare Serial-imei
    [Arguments]    ${value}    @{list_serial_number}
    ${im1}    Set Variable    @{list_serial_number}[0]
    ${im2}    Set Variable    @{list_serial_number}[1]
    Log    ${im1}
    Log    ${im2}
    Should Contain Any    ${value}    ${im1}
    Should Contain Any    ${value}    ${im2}
