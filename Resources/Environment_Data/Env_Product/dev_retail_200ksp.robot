*** Variables ***
${browser}                  chrome
${web_url}                  https://200ksp.kvpos.com:8443/man/#
${website}                  https://200ksp.dev-kiotvietweb.fun/
${retry}                    5
${retry_interval}           25s
${timeout}                  30
${max_retries}              3

#KV
${account}                  admin
${password}                 123
${iframe}                   //iframe[contains(@src,"newadmin")]

#Api
${API_URL}                  https://api-man.kvpos.com:8443/api
${BRANCH_ID}                34581
${URL}                      https://api-man.kvpos.com:8443
${USER_ADMIN}               admin
${USER_ND}                  admin
${USER_PASSWORD}            123
${RETAILER_NAME}            200ksp
${retailer_id}              21705
${api_gateway_url}          https://gateway.dev-kiotvietweb.fun/api
${URL_ADMIN_MERCHANT}       https://admin.dev-kiotvietweb.fun
${merchant_name}            200ksp
${platform}                 retail
${api_gateway_kvw}          https://gateway.dev-kiotvietweb.fun/api
${api_sale_url}             https://api-sale.kvpos.com:8443/api
#web
${header_pattern}                               //div[@id='header-pattern']