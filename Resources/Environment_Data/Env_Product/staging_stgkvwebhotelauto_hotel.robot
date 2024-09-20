*** Variables ***
${browser}                  headlesschrome
${web_url}                  https://hotel-stag.booking.citigo.net/stgkvwebhotelauto/#/DashBoard
${website}                  https://stgkvwebhotelauto.stg-kiotvietweb.fun/
${retry}                    5
${retry_interval}           25s
${timeout}                  30
${max_retries}              3

#KV
${account}                  admin
${password}                 123
${iframe}                   //iframe[contains(@src,"newadmin")]

#Api
${API_URL}                  https://hotel-stag.booking.citigo.net/api
${BRANCH_ID}                12872
${URL}                      https://hotel-stag.booking.citigo.net
${URL_ADMIN_MERCHANT}       https://admin.stg-kiotvietweb.fun

${USER_ADMIN}               admin
${USER_ND}                  admin
${USER_PASSWORD}            123
${RETAILER_NAME}            stgkvwebhotelauto
${retailer_id}
${api_gateway_url}          https://gateway.stg-kiotvietweb.fun/api
${api_gateway_kvw}          https://gateway.stg-kiotvietweb.fun/api
${merchant_name}            stgkvwebhotelauto
${platform}                 hotel

#web
${header_pattern}           //div[@id='section-header']
