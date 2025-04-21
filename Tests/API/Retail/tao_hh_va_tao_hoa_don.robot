*** Settings ***
Resource    ../../../Api/api_video_instruction.robot
Resource    ../../../Api/import_api.robot
Suite Setup        run keyword    Get BearerToken as suite variable    admin
*** Test Cases ***
Lấy danh sách video hướng dẫn theo chủ đề
    [Tags]      api_video_instruction_01      api_video_instruction   api    retail    dev    staging    live
    API lấy danh sách video hướng dẫn theo chủ đề

Lấy thông tin chi tiết một video hướng dẫn
    [Tags]      api_video_instruction_02      api_video_instruction   api    retail    dev    staging    live
    API get thông tin chi tiết một video hướng dẫn