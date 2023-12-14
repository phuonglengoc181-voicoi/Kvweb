*** Settings ***
Resource        ../../Common/Lib/common_web_keywords.robot
Resource        ../../Common/Lib/common_kiotviet_keywords.robot
Resource        ../../Resources/Environment_Data/Env_Product/${env}.robot
Resource        ../../Web/Kiot_viet/thiet_lap_website.robot

*** Variables ***
${menu_realtime}                    //span[text()="Realtime"]
${Event count by Event name}        //card-title-concept[@aria-label="Event count"]//following-sibling::card-title-concept[@aria-label="Event name"]
${menu_left_hidden}                 //ga-primary-nav
${menu_report}                      //span[text()="Reports"]
${default_account_for_firebase}     //gmp-universal-picker[@class="ng-star-inserted"]
#${btn_next_table_event_count}       //div[@ng-repeat="columnSetting in $ctrl.columnSettings track by $index" and contains(text(),"Event count")]/ancestor::div[@class="table-header"]/following-sibling::div//*[@class="ga-viz-table-pagenext ga-viz-table-button"]
${btn_next_table_event_count}       //*[contains(text(),"Event count")]/ancestor::table/following-sibling::*[1]//button[@aria-label="Next page"]
#${event count}                      (//*[text()="kvw_setting_product_save"]/parent::*/parent::*/following-sibling::*)[1]/*
#${event name}                       //*[text()="kvw_setting_product_save"]
${menu_left_analytics_firebase}     //div[contains(text(),'Analytics') and contains(@class,'group-title')]
${menu_realtime_firebase}           //div[contains(text(),'Dashboard')]/ancestor::fire-navbar-item/following-sibling::fire-navbar-item//*[text()='Realtime Analytics']
${title_user_in_last_30_minutes}    //div[text()='Users in last 30 minutes']
${popup_5_quick_questions}          //*[text()='Help us improve Google Analytics for Firebase by answering 5 quick questions.']
${button_no_thanks}                 //*[text()='No thanks']
${gafe_ga_reporting}                //*[@class="gafe ga-reporting"]
*** Keywords ***
#Kiểm tra đang ở màn hình analytics theo Properties & App
#    [Arguments]    ${project_name}
#    ${check}    run keyword and return status    page should contain element    //span[text()="${project_name}"]
#    run keyword if    '${check}'=='False'    Select Properties & Apps    ${project_name}
#
#Select Properties & Apps
#    [Arguments]    ${project_name}
#    wait element and click    ${default_account_for_firebase}
#    wait element and click    (//span[text()="${project_name}"])[last()]

Kiểm tra đang ở màn hình analytics theo Properties & App
    [Arguments]    ${project_name}
    ${check}    run keyword and return status    page should contain element    //*[@class="fire-feature-bar-title" and text()='${project_name}']
    run keyword if    '${check}'=='False'    Select Properties & Apps    ${project_name}

Select Properties & Apps
    [Arguments]    ${project_name}
    wait element and click    (//*[contains(text(),"${project_name}")])[1]    15s
    wait until page contains element    //*[@class="fire-feature-bar-title" and text()='${project_name}']       15s

Vào menu Realtime
    wait element and click    ${menu_left_analytics_firebase}    15s
    wait element and click    ${menu_realtime_firebase}    15s
    Select iframe       ${iframe_GA}
#    Kiểm tra đã load xong giao diện ga-reporting
#    Kiểm tra xuất hiện popup và click tắt popup

Kiểm tra xuất hiện popup và click tắt popup
    run keyword and ignore error    wait until page contains element    ${popup_5_quick_questions}
    run keyword and ignore error    wait element and click    ${button_no_thanks}

Kiểm tra đã load xong giao diện ga-reporting
    FOR    ${i}    IN RANGE    ${retry}
#        ${check}    run keyword and return status    wait until page contains element    ${gafe_ga_reporting}    30s
#        run keyword if    '${check}'=='False'    reload page
        ${check}    run keyword and return status    wait until page contains element    ${btn_next_table_event_count}    30s
        run keyword if    '${check}'=='False'    reload page
        exit for loop if    ${check}
    END

#Vào menu Realtime
#    ${check}    run keyword and return status    wait element and click    ${menu_realtime}
#    run keyword if    ${check}      Wait until Google Analytics page finish loading
#    run keyword if    '${check}'=='False'    Vào menu Realtime khi menu bị ẩn

Vào menu Realtime khi menu bị ẩn
    mouse over                ${menu_left_hidden}
    wait element and click    ${menu_report}
    wait element and click    ${menu_realtime}
    Wait until Google Analytics page finish loading

#Get event count by event name
#    [Arguments]    ${event_name}
#    FOR    ${i}    IN RANGE    10
#        scroll down on page
#        ${check}    run keyword and return status    page should contain element        //*[text()="${event_name}"]
#        run keyword if     ${check}                  Get event count with short name    ${event_name}
#        exit for loop if    ${check}
#        ${check}    run keyword and return status    page should contain element        //*[text()=" ${event_name} "]/parent::*
#        run keyword if     ${check}                  Get event count with long name     ${event_name}
#        exit for loop if    ${check}
#        ${status}    run keyword if     '${check}'=='False'     run keyword and return status       wait element and click             ${btn_next_table_event_count}
#        run keyword if    '${status}'=='False'    capture page screenshot
#        ${event_count}    set variable
#        run keyword if    '${status}'=='False'    set test variable    ${event_count}     0
#        exit for loop if    '${status}'=='False'
#    END

Get event count by event name
    [Arguments]    ${event_name}
    FOR    ${i}    IN RANGE    100
        Kiểm tra đã load xong giao diện ga-reporting
        scroll element into view            ${btn_next_table_event_count}
        ${check}    run keyword and return status    page should contain element        (//*[contains(text(),"${event_name}")])[last()]
        run keyword if     ${check}                  Get event count by click event name    ${event_name}
        exit for loop if    ${check}
        ${status}    run keyword if     '${check}'=='False'     run keyword and return status       wait element and click             ${btn_next_table_event_count}
        run keyword if    '${status}'=='False'    capture page screenshot
        ${event_count}    set variable
        run keyword if    '${status}'=='False'    set test variable    ${event_count}     0
        log    ${event_count}
        exit for loop if    '${status}'=='False'
    END

Get event count by click event name
    [Arguments]    ${event_name}
    wait element and click    (//*[contains(text(),"${event_name}")])[last()]
    ${count}    wait element and get text    //*[contains(text(),"${event_name}")]/following-sibling::span
    log to console  ${event_name} = ${count}
    set test variable    ${event_count}     ${count}

Get event count with short name
    [Arguments]    ${event_name}
    wait element and click    //*[text()="${event_name}"]
    ${count}    wait element and get text    //*[contains(text(),"${event_name}")]/following-sibling::span
    log to console  ${event_name} = ${count}
    set test variable    ${event_count}     ${count}

Get event count with long name
    [Arguments]    ${event_name}
    wait element and click    //*[text()="${event_name}"]/parent::*
    ${count}    wait element and get text    //*[contains(text(),"${event_name}")]/following-sibling::span
    log to console  ${event_name} = ${count}
    set test variable    ${event_count}     ${count}

Tạo biến thứ tự cho event count
    [Documentation]    gán biến thứ tự cho event count
    [Arguments]    ${event_count}       ${number}
    set test variable    ${event_count_${number}}      ${event_count}

Kiểm tra số event count thay đổi
    [Arguments]    ${event_count_1}     ${event_count_2}
    should be true    ${event_count_1}!=${event_count_2}

Get event count và kiểm tra số event count thay đổi
    [Arguments]    ${event_name}    ${event_count_1}        ${time}=${time_wait_GA}
    FOR    ${i}    IN RANGE    3
        Get event count by event name       ${event_name}
        Tạo biến thứ tự cho event count     ${event_count}      2
        ${check}    run keyword and return status    Kiểm tra số event count thay đổi    ${event_count_1}    ${event_count_2}
        exit for loop if    ${check}
        run keyword if     '${i}'=='2'    fail
        sleep    ${time}
        reload page
        wait until google analytics page finish loading
        Select iframe       ${iframe_GA}
    END

Set testcase pass nếu event count khác 0
    [Arguments]    ${event_count}
    Pass Execution If	'${event_count}'!='0'   Tồn lại Event Count theo Event Name