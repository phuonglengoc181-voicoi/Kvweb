*** Variables ***
${browser}                  headlesschrome
${web_url}                  https://salon.kiotviet.vn/kvwebsalon1/#/DashBoard
${website}                  https://kvwebsalon1.kiotvietweb.vn/
${retry}                    5
${retry_interval}           25s
${timeout}                  30
${max_retries}              3

#KV
${account}                  0986879872
${password}                 12345678
${iframe}                   //iframe[contains(@src,"newadmin")]

#Api
${API_URL}                  https://salon.kiotviet.vn/api
${BRANCH_ID}                5484
${URL}                      https://salon.kiotviet.vn
${URL_ADMIN_MERCHANT}       https://admin.kiotvietweb.vn
${URL_CDN}                  https://cdn.kiotvietweb.vn
${USER_ADMIN}               0986879872
${USER_ND}                  0986879872
${USER_PASSWORD}            12345678
${RETAILER_NAME}            kvwebsalon1
${retailer_id}              200105743
${api_gateway_url}          https://gateway.kiotvietweb.vn/api
${api_gateway_kvw}          https://gateway.kiotvietweb.vn/api
${merchant_name}            kvwebsalon1
${platform}                 booking

#web
${header_pattern}           //div[@id='section-header']

#Domain custom
${ten_mien_so_huu}          autotestlive.hoapornhub.site