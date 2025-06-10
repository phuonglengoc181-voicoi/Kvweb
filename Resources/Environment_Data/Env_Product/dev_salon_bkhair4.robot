*** Variables ***
${browser}                  headlesschrome
${web_url}                  https://salon-dev.booking.citigo.net/bkhair4/#/DashBoard
${website}                  https://bkhair4.dev-kiotvietweb.fun/
${retry}                    5
${retry_interval}           25s
${timeout}                  30
${max_retries}              3

#KV
${account}                  admin
${password}                 123
${iframe}                   //iframe[contains(@src,"newadmin")]

#Api
${API_URL}                  https://salon-dev.booking.citigo.net/api
${BRANCH_ID}                5853
${URL}                      https://salon-dev.booking.citigo.net
${URL_ADMIN_MERCHANT}       https://admin.dev-kiotvietweb.fun

${USER_ADMIN}               admin
${USER_ND}                  admin
${USER_PASSWORD}            123
${RETAILER_NAME}            bkhair4
${retailer_id}              607069
${api_gateway_url}          https://gateway.dev-kiotvietweb.fun/api
${api_gateway_kvw}          https://gateway.dev-kiotvietweb.fun/api
${merchant_name}            bkhair4
${platform}                 booking
${header_pattern}           //div[@id='section-header']
