*** Settings ***
Resource    ../../Common/Lib/import.robot
Resource    ../../Api/import_api.robot

*** Test Cases ***
Check màn home hiển thị đúng UI
    [Tags]    theme    retail    dev    staging    live

Check luồng tìm kiếm
    [Tags]    111
    Get BranchID by BranchName      kvwebtestauto