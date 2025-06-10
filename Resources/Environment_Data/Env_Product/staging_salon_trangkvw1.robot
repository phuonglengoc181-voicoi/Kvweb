*** Variables ***
${browser}                  headlesschrome
${web_url}                  https://salon-stag.booking.citigo.net/trangkvw1/#/DashBoard
${website}                  https://trangkvw1.stg-kiotvietweb.fun/
${retry}                    5
${retry_interval}           25s
${timeout}                  30
${max_retries}              3

#KV
${account}                  trangkvw1
${password}                 123
${iframe}                   //iframe[contains(@src,"newadmin")]

#Api
${API_URL}                  https://salon-stag.booking.citigo.net/api
${BRANCH_ID}                1900
${URL}                      https://salon-stag.booking.citigo.net
${URL_ADMIN_MERCHANT}       https://admin.stg-kiotvietweb.fun

${USER_ADMIN}               trangkvw1
${USER_ND}                  trangkvw1
${USER_PASSWORD}            123
${RETAILER_NAME}            trangkvw1
${retailer_id}              200004505
${api_gateway_url}          https://gateway.stg-kiotvietweb.fun/api
${api_gateway_kvw}          https://gateway.stg-kiotvietweb.fun/api
${merchant_name}            trangkvw1
${platform}                 booking

#web
${header_pattern}           //div[@id='section-header']
