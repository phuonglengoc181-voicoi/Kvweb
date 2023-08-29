*** Variables ***
${browser}                  headlesschrome
${web_url}                  https://testz14.kiotviet.vn/man/#
${website}                  https://testz14.kiotvietweb.vn/
${retry}                    5
${retry_interval}           25s
${timeout}                  30
${max_retries}              3

#KV
${account}                  admin
${password}                 123
${iframe}                   //iframe[contains(@src,"newadmin")]

#GA
${account_GA}               kvwebanalytics@gmail.com
${password_GA}              Citigo@123
${time_wait_GA}             25s
${properties&app_retail}    Retail [Production]
${properties&app_fnb}       Fnb [Production]

#Api
${API_URL}                  https://api-man2.kiotviet.vn/api
${BRANCH_ID}                1240903
${URL}                      https://api-man2.kiotviet.vn
${URL_ADMIN_MERCHANT}       https://newadmin.kiotvietweb.vn
${ENV_SRC}
${USER_ADMIN}               admin
${USER_ND}                  admin
${USER_PASSWORD}            123
${RETAILER_NAME}            testz14
${retailer_id}              1451256
#${api_gateway_url}          https://gateway.mykiot.vn/api
${api_gateway_url}          https://gateway.kiotvietweb.vn/api
${api_gateway_kvw}          https://gateway.kiotvietweb.vn/api
${location_id_chi_nhanh_trung_tam}              637edc45189d847eb109dd13

#Data
${id_category_nuoc_ngot}    9b46d4098f2c73ca6bcca6cd1db47e6e