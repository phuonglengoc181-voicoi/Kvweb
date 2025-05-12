*** Variables ***
${browser}                  headlesschrome
${web_url}                  https://hotel-dev.booking.citigo.net/kvwebautohotel1/#/DashBoard
${website}                  https://kvwebautohotel1.dev-kiotvietweb.fun/
${retry}                    5
${retry_interval}           25s
${timeout}                  30
${max_retries}              3

#KV
${account}                  admin
${password}                 123
${iframe}                   //iframe[contains(@src,"newadmin")]

#Api
${API_URL}                  https://hotel-dev.booking.citigo.net/api
${BRANCH_ID}                12872
${URL}                      https://hotel-dev.booking.citigo.net
${URL_ADMIN_MERCHANT}       https://admin.dev-kiotvietweb.fun

${USER_ADMIN}               admin
${USER_ND}                  admin
${USER_PASSWORD}            123
${RETAILER_NAME}            kvwebautohotel1
${retailer_id}
${api_gateway_url}          https://gateway.dev-kiotvietweb.fun/api
${api_gateway_kvw}          https://gateway.dev-kiotvietweb.fun/api
${merchant_name}            kvwebautohotel1
${platform}                 hotel

#web
${header_pattern}           //div[@id='section-header']
