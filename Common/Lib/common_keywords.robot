*** Settings ***
Library      String
*** Keywords ***
should not contain regexp matches in string
    [Documentation]    Kiểm tra regexp truyền vào có bị trống trong đoạn string không
    [Arguments]      ${text_input}     @{regexp_list}    # ${regexp}    = regular expression
    ${text_input}    convert to string     ${text_input}
    FOR    ${i}    IN   @{regexp_list}
        ${check_list}    get regexp matches     ${text_input}    ${i}
        log    ${check_list}
        ${check}    set variable if     ${check_list}     1    0     # check=1 tồn tại regexp     check = 0 regexp không tồn tại
        should be equal as strings     0    ${check}
    END

should contain regexp matches in string
    [Documentation]    Kiểm tra regexp truyền vào có bị trống trong đoạn string không
    [Arguments]      ${text_input}     @{regexp_list}    # ${regexp}    = regular expression
    ${text_input}    convert to string     ${text_input}
    FOR    ${i}    IN   @{regexp_list}
        ${check_list}    get regexp matches     ${text_input}    ${i}
        log    ${check_list}
        ${check}    set variable if     ${check_list}     1    0     # check=1 tồn tại regexp     check = 0 regexp không tồn tại
        should be equal as strings     1    ${check}
    END

Should contains
    [Documentation]     cho phép kiểm tra list danh sách có tồn tại trong 1 text hay không
    ...    ex:    CHECK    abcghdk jjfdfl    a    c    b    f    f4    56
    [Arguments]      ${text_input}     @{varargs}
    ${text_input}    convert to string     ${text_input}
    FOR    ${i}    IN   @{varargs}
        ${i}    convert to string    ${i}
        should contain     ${text_input}     ${i}
    END

Should not contains
    [Documentation]     cho phép kiểm tra list danh sách có tồn tại trong 1 text hay không
    ...    ex:    CHECK    abcghdk jjfdfl    a    c    b    f    f4    56
    [Arguments]      ${text_input}     @{varargs}
    ${text_input}    convert to string     ${text_input}
    FOR    ${i}    IN   @{varargs}
        should not contain    ${text_input}     ${i}
    END

Log skip test condition
    ${skip}   ${value}    run keyword and ignore error     should be equal   '${TEST STATUS}'    'FAIL'
    ${is_important}       run keyword and return status    should contain    ${TEST TAGS}        important
    run keyword if    '${is_important}'=='True'     set suite variable     ${skip}    ${skip}

Check test run condition
    ${status}   ${value}    Run Keyword And Ignore Error    variable should exist   ${skip}
    run keyword if    '${status}'=='FAIL'                   set suite variable      ${skip}         FAIL
    ${is_important}    run keyword and return status        should contain          ${TEST TAGS}    important
    run keyword if    '${is_important}'=='True'             set suite variable      ${skip}         FAIL
    run keyword if    '${skip}'=='PASS'    fail   SKIP TEST

Get First Character And Capitalize
    [Documentation]    lấy ký tự đầu tiên và chuyển thành viết hoa
    [Arguments]    ${input_text}
    ${first_char}    Evaluate    '${input_text}'[0].upper()
    ${rest}    Evaluate    '${input_text}'[1:]
    ${capitalized_string}    Set Variable    ${first_char}${rest}
    Log    Capitalized String: ${capitalized_string}
    [Return]    ${capitalized_string}