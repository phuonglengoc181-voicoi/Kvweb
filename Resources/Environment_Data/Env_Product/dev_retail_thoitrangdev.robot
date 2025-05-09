*** Variables ***
${browser}                  headlesschrome
${web_url}                  https://thoitrangdev.kvpos.com:8443/man/#
${website}                  https://thoitrangdev.dev-kiotvietweb.fun/
${retry}                    5
${retry_interval}           25s
${timeout}                  30
${max_retries}              3

#KV
${account}                  admin
${password}                 1
${iframe}                   //iframe[contains(@src,"newadmin")]

#Api
${API_URL}                  https://api-man.kvpos.com:8443/api
${BRANCH_ID}                1389
${URL}                      https://api-man.kvpos.com:8443
${USER_ADMIN}               admin
${USER_ND}                  admin
${USER_PASSWORD}            1
${RETAILER_NAME}            thoitrangdev
${retailer_id}              2716
${api_gateway_url}          https://gateway.dev-kiotvietweb.fun/api
${URL_ADMIN_MERCHANT}       https://admin.dev-kiotvietweb.fun
${merchant_name}            thoitrangdev
${platform}                 retail
${api_gateway_kvw}          https://gateway.dev-kiotvietweb.fun/api
${api_sale_url}             https://api-sale.kvpos.com:8443/api
#web
${header_pattern}                               //div[@id='header-pattern']