*** Variables ***
${browser}                  headlesschrome
${web_url}                  https://salon-stag.booking.citigo.net/stagkvwebsalonauto/#/DashBoard
${website}                  https://stagkvwebsalonauto.stg-kiotvietweb.fun/
${retry}                    5
${retry_interval}           25s
${timeout}                  30
${max_retries}              3

#KV
${account}                  admin
${password}                 123
${iframe}                   //iframe[contains(@src,"newadmin")]

#Api
${API_URL}                  https://salon-stag.booking.citigo.net/api
${BRANCH_ID}                3247
${URL}                      https://salon-stag.booking.citigo.net
${URL_ADMIN_MERCHANT}       https://admin.stg-kiotvietweb.fun

${USER_ADMIN}               admin
${USER_ND}                  admin
${USER_PASSWORD}            123
${RETAILER_NAME}            stagkvwebsalonauto
${retailer_id}              200004917
${api_gateway_url}          https://gateway.stg-kiotvietweb.fun/api
${api_gateway_kvw}          https://gateway.stg-kiotvietweb.fun/api
${merchant_name}            stagkvwebsalonauto
${platform}                 booking

#web
${header_pattern}           //div[@id='section-header']
