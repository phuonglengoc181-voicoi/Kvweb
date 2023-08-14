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
${password}                 123
${iframe}                   //iframe[contains(@src,"admin.stg")]

#Api
${API_URL}                  https://api-man.kvpos.com/api
${BRANCH_ID}                996
${URL}                      https://api-man.kvpos.com
${URL_ADMIN_MERCHANT}       https://admin.stg-kiotvietweb.fun
${ENV_SRC}                  env=staging
${USER_ADMIN}               admin
${USER_ND}                  admin
${USER_PASSWORD}            123
${RETAILER_NAME}            stagingkvwebretailtestauto
${retailer_id}              2737
${api_gateway_url}          https://gateway-staging.mykiot.vn/api