*** Variables ***
${browser}                  headlesschrome
${web_url}                  https://salon-dev.booking.citigo.net/kvwebautosalon1/#/DashBoard
${website}                  https://kvwebautosalon1.dev-kiotvietweb.fun/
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
${BRANCH_ID}                9991
${URL}                      https://salon-dev.booking.citigo.net
${URL_ADMIN_MERCHANT}       https://admin.dev-kiotvietweb.fun

${USER_ADMIN}               admin
${USER_ND}                  admin
${USER_PASSWORD}            123
${RETAILER_NAME}            kvwebautosalon1
${retailer_id}              613506
${api_gateway_url}          https://gateway.dev-kiotvietweb.fun/api
${api_gateway_kvw}          https://gateway.dev-kiotvietweb.fun/api
${merchant_name}            kvwebautosalon1
${platform}                 booking
