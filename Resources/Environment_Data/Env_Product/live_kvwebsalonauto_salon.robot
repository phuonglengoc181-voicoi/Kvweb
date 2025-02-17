*** Variables ***
${browser}                  headlesschrome
${web_url}                  https://salon.kiotviet.vn/kvwebsalonauto/#/DashBoard
${website}                  https://kvwebsalonauto.kiotvietweb.vn/
${retry}                    5
${retry_interval}           25s
${timeout}                  30
${max_retries}              3

#KV
${account}                  admin
${password}                 123
${iframe}                   //iframe[contains(@src,"newadmin")]

#Api
${API_URL}                  https://salon.kiotviet.vn/api
${BRANCH_ID}                11632
${URL}                      https://salon.kiotviet.vn
${URL_ADMIN_MERCHANT}       https://admin.kiotvietweb.vn
${URL_CDN}                  https://cdn.kiotvietweb.vn
${USER_ADMIN}               admin
${USER_ND}                  admin
${USER_PASSWORD}            123
${RETAILER_NAME}            kvwebsalonauto
${retailer_id}              200076195
${api_gateway_url}          https://gateway.kiotvietweb.vn/api
${api_gateway_kvw}          https://gateway.kiotvietweb.vn/api
${merchant_name}            kvwebsalonauto
${platform}                 booking

#web
${header_pattern}           //div[@id='section-header']

#Domain custom
${ten_mien_so_huu}          autotestlive.hoapornhub.site