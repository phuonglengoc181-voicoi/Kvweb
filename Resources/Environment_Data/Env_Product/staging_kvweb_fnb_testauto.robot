*** Variables ***
${browser}                  headlesschrome
${web_url}                  https://staging.kvfnb.vip/stagingkvwebfnbtestauto/#/DashBoard
${website}                  https://theme.stg-kiotvietweb.fun/weborder/stagingkvwebfnbtestauto-484078-9624
${e_menu}                   https://theme.stg-kiotvietweb.fun/fnb/484078-9624-_all
${retry}                    5
${retry_interval}           25s
${timeout}                  30
${max_retries}              3

#KV
${account}                  admin
${password}                 123
${iframe_theme_xem_thu}     //iframe[contains(@src,'theme.stg-kiotvietweb.fun')]
#Api
${API_URL}                  https://staging.kvfnb.vip/api
${BRANCH_ID}                9624
${URL}                      https://staging.kvfnb.vip
${URL_ADMIN_MERCHANT}       https://admin.stg-kiotvietweb.fun
${URL_CDN}                  https://kvweb-cdn-dev.citigo.net
${environment}              staging
${USER_ADMIN}               admin
${USER_ND}                  admin
${USER_PASSWORD}            123
${API_PARTNER_FNB}          https://partner-staging.kvfnb.vip
${RETAILER_NAME}            stagingkvwebfnbtestauto
${retailer_id}              484078
${api_gateway_kvw}          https://gateway.stg-kiotvietweb.fun/api
${api_gateway_url}          https://gateway.stg-kiotvietweb.fun/api
${merchant_id}              db755390620f9756054b974a1063f58a
#merchant_id lấy trong api by-merchant-id khi load weborder
${branch_id_theme}          d9ba014b330181963383a4a695b2e9d6
#branch_id_theme (ko phải theme_id) lấy trong api by-merchant-id khi load weborder
${id_theme_thuc_don_co_ban_KV}          645487cea069291024064da2
${platform}                 fnb
${merchant_name}            stagingkvwebfnbtestauto