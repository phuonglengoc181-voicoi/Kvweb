*** Variables ***
${browser}                  headlesschrome
${web_url}                  https://50ksp.kvpos.com:8443/man/#
${website}                  https://50ksp.dev-kiotvietweb.fun/
${retry}                    5
${retry_interval}           25s
${timeout}                  30
${max_retries}              3

#KV
${account}                  0902197710
${password}                 12345678
${iframe}                   //iframe[contains(@src,"newadmin")]

#Api
${API_URL}                  https://api-man.kvpos.com:8443/api
${BRANCH_ID}                34793
${URL}                      https://api-man.kvpos.com:8443
${USER_ADMIN}               0902197710
${USER_ND}                  0902197710
${USER_PASSWORD}            12345678
${RETAILER_NAME}            50ksp
${retailer_id}              21901
${api_gateway_url}          https://gateway.dev-kiotvietweb.fun/api
${URL_ADMIN_MERCHANT}       https://admin.dev-kiotvietweb.fun
${merchant_name}            50ksp
${platform}                 retail
${api_gateway_kvw}          https://gateway.dev-kiotvietweb.fun/api
${api_sale_url}             https://api-sale.kvpos.com:8443/api
#web
${header_pattern}                               //div[@id='header-pattern']