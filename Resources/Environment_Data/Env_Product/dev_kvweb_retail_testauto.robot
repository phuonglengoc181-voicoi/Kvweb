*** Variables ***
${browser}                  headlesschrome
${web_url}                  https://devkvwebretailtestauto.kvpos.com:8443/man/#
${website}                  https://devkvwebretailtestauto.dev-kiotvietweb.fun/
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
${BRANCH_ID}                1404
${URL}                      https://api-man.kvpos.com:8443
${USER_ADMIN}               admin
${USER_ND}                  admin
${USER_PASSWORD}            1
${RETAILER_NAME}            devkvwebretailtestauto
${retailer_id}              2735
${api_gateway_url}          https://gateway.dev-kiotvietweb.fun/api
${URL_ADMIN_MERCHANT}       https://admin.dev-kiotvietweb.fun
${merchant_name}            devkvwebretailtestauto
${platform}                 retail
${api_gateway_kvw}          https://gateway.dev-kiotvietweb.fun/api
#web
${header_pattern}                               //div[@id='header-pattern']