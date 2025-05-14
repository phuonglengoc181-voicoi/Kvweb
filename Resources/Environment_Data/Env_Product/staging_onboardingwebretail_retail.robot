*** Variables ***
${browser}                  headlesschrome
${web_url}                  https://onboardingwebretail.kvpos.com/man/#
${website}                  https://onboardingwebretail.stg-kiotvietweb.fun/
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
${BRANCH_ID}                100383
${URL}                      https://api-man.kvpos.com
${URL_ADMIN_MERCHANT}       https://admin.stg-kiotvietweb.fun
${ENV_SRC}                  env=staging
${USER_ADMIN}               admin
${USER_ND}                  admin
${USER_PASSWORD}            Kiotviet123456
${RETAILER_NAME}            onboardingwebretail
${retailer_id}              14068
${api_gateway_url}          https://gateway.stg-kiotvietweb.fun/api
${api_gateway_kvw}          https://gateway.stg-kiotvietweb.fun/api
${merchant_name}            onboardingwebretail
${platform}                 retail
#Data
${id_category_nuoc_ngot}    48884cfe40db89cb5ff45f269a6c9556
#web
${header_pattern}           //div[@id='header-pattern']