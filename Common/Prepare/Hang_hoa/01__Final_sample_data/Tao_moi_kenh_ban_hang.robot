*** Settings ***
Suite Setup       Get BearerToken as suite variable    admin
Resource          ../Sources/giaodich.robot
Resource          ../../../config/env_product/envi.robot
Resource          ../../../../Api/api_mhbh.robot

*** Test Cases ***
CRP
    [Tags]    CRP
    [Template]    Add new sale channel thr API
    Kênh 1
    Kênh 2
    Kênh 3
    Kênh 4
