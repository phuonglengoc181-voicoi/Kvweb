*** Settings ***
Suite Setup       Get BearerToken as suite variable    admin
Resource          ../Sources/hanghoa.robot
Resource          ../../../config/env_product/envi.robot
Resource          ../../../../Api/api_access.robot
Resource          ../../../../Api/api_shopee.robot
Resource          ../../../../Api/api_danhmuc_hanghoa.robot

*** Test Cases ***
#Shop shopee          SKU shopee             Mã sp
Lien ket              [Tags]               SPE
                      [Template]           Mapping product with shopee thr API
                      Platform SANDBOX 3218 240f8e7da4611a92a8f6            BMD001                 TPC001
                      Platform SANDBOX 3218 240f8e7da4611a92a8f6            TIKKKKKKK              TPC002
                      Platform SANDBOX 3218 240f8e7da4611a92a8f6            CVAT004                TPC003
                      Platform SANDBOX 3218 240f8e7da4611a92a8f6            CA0005                 TPC005
                      Platform SANDBOX 3218 240f8e7da4611a92a8f6            CVAT003                GHIM05
                      Platform SANDBOX 3218 240f8e7da4611a92a8f6            HK000004               GHIM02
                      Platform SANDBOX 3218 240f8e7da4611a92a8f6            SP000065               KLDV004
                      Platform SANDBOX 3218 240f8e7da4611a92a8f6            SP000007               TP231
                      Platform SANDBOX 3218 240f8e7da4611a92a8f6            SP000008               KLDV004
                      Platform SANDBOX 3218 240f8e7da4611a92a8f6            MSNY1                  KLCB004
                      Platform SANDBOX 3218 240f8e7da4611a92a8f6            SPETH221               KLQD004
