*** Variables ***
${browser}                  headlesschrome
${web_url}                  https://stagingkvwebretailtestauto.kvpos.com/man/#
${website}                  https://stagingkvwebretailtestauto.stg-kiotvietweb.fun/
${retry}                    5
${retry_interval}           25s
${timeout}                  30
${max_retries}              3

#KV
${account}                  admin
${password}                 Kiotviet123456
${iframe}                   //iframe[contains(@src,"admin.stg")]

#GA
${account_GA}               kvwebanalytics@gmail.com
${password_GA}              Citigo@123
${time_wait_GA}             25s
${properties&app_retail}    [Retail - Fnb] Staging (staging-mykiot)
${properties&app_fnb}       [Retail - Fnb] Staging (staging-mykiot)

#Api
${API_URL}                  https://api-man.kvpos.com/api
${BRANCH_ID}                996
${URL}                      https://api-man.kvpos.com
${URL_ADMIN_MERCHANT}       https://admin.stg-kiotvietweb.fun
${URL_CDN}                  https://kvweb-cdn-stg.citigo.net
${environment}              staging
${ENV_SRC}                  env=staging
${USER_ADMIN}               admin
${USER_ND}                  admin
${USER_PASSWORD}            Kiotviet123456
${RETAILER_NAME}            stagingkvwebretailtestauto
${retailer_id}              2737
${api_gateway_url}          https://gateway.stg-kiotvietweb.fun/api
${api_gateway_kvw}          https://gateway.stg-kiotvietweb.fun/api
${platform}                 retail
${merchant_name}            stagingkvwebretailtestauto
#Data
${id_category_nuoc_ngot}    48884cfe40db89cb5ff45f269a6c9556
#web
${header_pattern}           //div[@id='header-pattern']