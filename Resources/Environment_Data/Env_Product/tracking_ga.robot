# Gian hàng để test Page Builder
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
${password}                 Citigo@123456
${iframe}                   //iframe[contains(@src,"newadmin")]

#Api
${API_URL}                  https://api-man1.kiotviet.vn/api
${BRANCH_ID}                46207
${URL}                      https://api-man1.kiotviet.vn
${URL_ADMIN_MERCHANT}       https://admin.kiotvietweb.vn

${USER_ADMIN}               admin
${USER_ND}                  admin
${USER_PASSWORD}            Citigo@123456
${RETAILER_NAME}            trackingga
${retailer_id}              500298502
${api_gateway_url}          https://gateway.kiotvietweb.vn/api
${platform}                 retail

#web
${header_pattern}           //div[@id='header-pattern']