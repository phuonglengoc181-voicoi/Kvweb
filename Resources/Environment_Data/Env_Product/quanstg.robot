*** Variables ***
${browser}                  headlesschrome
${web_url}                  https://questg99.kvpos.com/man/#
${website}                  https://questg99.stg-kiotvietweb.fun/
${retry}                    5
${retry_interval}           25s
${timeout}                  30
${max_retries}              3

#KV
${account}                  admin
${password}                 kiotviet123456
${iframe}                   //iframe[contains(@src,"admin.stg")]

#GA
${account_GA}               kvwebanalytics@gmail.com
${password_GA}              Citigo@123
${time_wait_GA}             25s
${properties&app_retail}    [Retail - Fnb] Staging (staging-mykiot)
${properties&app_fnb}       [Retail - Fnb] Staging (staging-mykiot)

#Api
${API_URL}                  https://api-man.kvpos.com/api
${BRANCH_ID}                100319
${URL}                      https://api-man.kvpos.com
${URL_ADMIN_MERCHANT}       https://admin.stg-kiotvietweb.fun
${ENV_SRC}                  env=staging
${USER_ADMIN}               admin
${USER_ND}                  admin
${USER_PASSWORD}            kiotviet123456
${RETAILER_NAME}            questg99
${retailer_id}              13895
${api_gateway_url}          https://gateway.stg-kiotvietweb.fun/api
${api_gateway_kvw}          https://gateway.stg-kiotvietweb.fun/api
${platform}                 retail
#Data
${id_category_nuoc_ngot}    48884cfe40db89cb5ff45f269a6c9556
${api_sale_url}             https://api-sale.kvpos.com/api
#web
${header_pattern}           //div[@id='header-pattern']