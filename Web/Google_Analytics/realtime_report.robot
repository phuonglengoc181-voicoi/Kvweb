*** Settings ***
Resource        ../../Common/Lib/common_web_keywords.robot
Resource        ../../Common/Lib/common_kiotviet_keywords.robot
Resource        ../../Resources/Environment_Data/Env_Product/${env}.robot

*** Variables ***
${menu_realtime}                    //span[text()="Realtime"]
${Event count by Event name}        //card-title-concept[@aria-label="Event count"]//following-sibling::card-title-concept[@aria-label="Event name"]
${menu_left_hidden}                 //ga-primary-nav
${menu_report}                     //span[text()="Reports"]
${default_account_for_firebase}     //gmp-universal-picker[@class="ng-star-inserted"]
#${event count}                      (//*[text()="kvw_setting_product_save"]/parent::*/parent::*/following-sibling::*)[1]/*
#${event name}                       //*[text()="kvw_setting_product_save"]
*** Keywords ***
Kiểm tra đang ở màn hình analytics theo Properties & App
    [Arguments]    ${project_name}
    ${check}    run keyword and return status    page should contain element    //span[text()="${project_name}"]
    run keyword if    '${check}'=='False'    Select Properties & Apps    ${project_name}

Select Properties & Apps
    [Arguments]    ${project_name}
    wait element and click    ${default_account_for_firebase}
    wait element and click    //span[text()="${project_name}"]

Vào menu Realtime
    ${check}    run keyword and return status    wait element and click    ${menu_realtime}
    run keyword if    ${check}      Wait until Google Analytics page finish loading
    run keyword if    '${check}'=='False'    Vào menu Realtime khi menu bị ẩn

Vào menu Realtime khi menu bị ẩn
    mouse over                ${menu_left_hidden}
    wait element and click    ${menu_report}
    wait element and click    ${menu_realtime}
    Wait until Google Analytics page finish loading

Get event count by event name
    [Arguments]    ${event_name}
    ${check}    run keyword and return status    page should contain element        //*[text()="${event_name}"]
    run keyword if     ${check}                  Get event count with short name    ${event_name}
    ${check}    run keyword and return status    page should contain element        //*[text()="${event_name}"]/parent::*
    run keyword if     ${check}                  Get event count with long name     ${event_name}

Get event count with short name
    [Arguments]    ${event_name}
    wait element and click    //*[text()="${event_name}"]
    ${count}    wait element and get text    //*[text()="${event_name}"]/following-sibling::span

Get event count with long name
    [Arguments]    ${event_name}
    wait element and click    //*[text()="${event_name}"]/parent::*
    ${count}    wait element and get text    //*[text()="${event_name}"]/following-sibling::span