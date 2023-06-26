*** Settings ***
Suite Setup       Get BearerToken as suite variable    admin
Resource          ../Sources/hanghoa.robot
Resource          ../../../config/env_product/envi.robot
Resource          ../../../../Api/api_access.robot
Resource          ../../../../Api/api_sendo.robot
Resource          ../../../../Api/api_danhmuc_hanghoa.robot

*** Test Cases ***
#Shop Sendo           SKU Sendo                 Mã sp
Lien ket              [Tags]               SDO
                      [Template]           Mapping product with sendo thr API
                      KiotvietTest             SD0508005                        TP022
                      KiotvietTest             IPHH000034                       HKM006
                      KiotvietTest             SKU33142                         TP015
                      KiotvietTest             SKU31020                         KLCB004
                      KiotvietTest             SKU10030                         KLDV004
                      KiotvietTest             SKU54141                         KLQD004
                      KiotvietTest             SKU30234                         KLT0004
                      KiotvietTest             5903416022831                    KLSI0004
                      KiotvietTest             thunhun533                       KLSI0005
                      KiotvietTest             SKU24515                         KLCB005
                      KiotvietTest             SKU20045                         KLDV005
                      KiotvietTest             SKU45410                         KLQD005
                      KiotvietTest             SKU21421                         KLT0005
                      #KiotvietTest             bookvalue1HK431                  SIM002
