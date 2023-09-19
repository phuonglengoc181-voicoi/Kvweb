*** Variables ***
${browser}                  headlesschrome
${web_url}                  https://trackingga.kiotviet.vn/man/#
${website}                  https://trackingga.kiotvietweb.vn/
${retry}                    5
${retry_interval}           25s
${timeout}                  30
${max_retries}              3

#KV
${account}                  admin
${password}                 123
${iframe}                   //iframe[contains(@src,"newadmin")]

#Api
${API_URL}                  https://api-man2.kiotviet.vn/api
${BRANCH_ID}                1240903
${URL}                      https://api-man2.kiotviet.vn
${USER_ADMIN}               admin
${USER_ND}                  admin
${USER_PASSWORD}            123
${RETAILER_NAME}            trackingga
${retailer_id}              1451256
${api_gateway_url}          https://gateway.kiotvietweb.vn/api