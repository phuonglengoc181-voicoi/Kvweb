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
${password}                 Autotest123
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
${ENV_SRC}                  env=staging
${USER_ADMIN}               admin
${USER_ND}                  admin
${USER_PASSWORD}            Autotest123
${RETAILER_NAME}            stagingkvwebretailtestauto
${retailer_id}              2737
${api_gateway_url}          https://gateway-staging.mykiot.vn/api

#Data
${category_order}           "48884cfe40db89cb5ff45f269a6c9556","4738152ad9b6152473cbe7fd25746b78","13292d61612de6c47f23c5e76e5740f3","12f48d3c3ee75ff8dd228e12c243da89","e816243432bd76339953a2a9bf574592","81b41904c59ad6028f50361a2f681983","a1a10ae30e6b0c289e33007e46309ff5"