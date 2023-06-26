*** Settings ***
Suite Setup       Get BearerToken as suite variable    admin
Resource          ../Sources/hanghoa.robot
Resource          ../../../config/env_product/envi.robot
Resource          ../../../../Api/api_access.robot
Resource          ../../../../Api/api_lazada.robot
Resource          ../../../../Api/api_danhmuc_hanghoa.robot

*** Test Cases ***
#Shop Lazada       SKU Lazada                Mã sp
Lien ket              [Tags]              LZD
                      [Template]          Mapping product with Lazada thr API
                      TEST SELLER 3           410E                    GHDCB003
                      TEST SELLER 3           410F                    GHDDV003
                      TEST SELLER 3           SP000110                GHDU004
                      TEST SELLER 3           Otek M437RB             GHDT001
                      TEST SELLER 3           ​FWPR/S-RDN              GHDCB004
                      TEST SELLER 3           SP000124                GHDDV004
                      TEST SELLER 3           LPQ80                   GHDU005
                      TEST SELLER 3           SP000136                GHDT002
                      TEST SELLER 3           Otek M437RC             GHDI005
                      TEST SELLER 3           Otek M437RD             GHDI006
                      TEST SELLER 3           1108191                 TPG05

Lien ket              [Tags]               LZD
                      [Template]          Mapping product with Lazada thr API
                      TEST SELLER 3           1108191                    TPG05
                      TEST SELLER 3           RT-410                     HTKM01
                      TEST SELLER 3           KV_LZD_240                 TP232
                      TEST SELLER 3           t630                       GHDCB003
                      TEST SELLER 3           278484                     GHDDV003
                      TEST SELLER 3           piano1211                  GHDU004
                      TEST SELLER 3           GHDT0011                   GHDT001
                      TEST SELLER 3           1162509                    GHDCB004
                      TEST SELLER 3           bepnuong31171              GHDDV004
                      TEST SELLER 3           Trang-Trang                GHDU005
                      TEST SELLER 3           ketsatx                    GHDT002
                      TEST SELLER 3           410F                       GHDI005
                      TEST SELLER 3           1841747                    GHDI006
