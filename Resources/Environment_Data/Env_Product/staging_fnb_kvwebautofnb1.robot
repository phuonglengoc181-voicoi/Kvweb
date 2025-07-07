*** Variables ***
${browser}                  headlesschrome
${web_url}                  https://staging.kvfnb.vip/kvwebautofnb2/#/DashBoard
${website}                  https://kvwebautofnb2.stg-kiotvietweb.fun/
${e_menu}                   https://theme.stg-kiotvietweb.fun/fnb/487247-11969-_all
${retry}                    5
${retry_interval}           25s
${timeout}                  30
${max_retries}              3

#KV
${account}                  0902197710
${password}                 Citigo@123
${iframe_theme_xem_thu}     //iframe[contains(@src,'theme.stg-kiotvietweb.fun')]
#Api
${API_URL}                  https://staging.kvfnb.vip/api
${BRANCH_ID}                11969
${URL}                      https://staging.kvfnb.vip
${URL_ADMIN_MERCHANT}       https://admin.stg-kiotvietweb.fun
${URL_CDN}                  https://kvweb-cdn-stg.citigo.net
${environment}              staging
${USER_ADMIN}               0902197710
${USER_ND}                  0902197710
${USER_PASSWORD}            Citigo@123
${API_PARTNER_FNB}          https://partner-staging.kvfnb.vip
${RETAILER_NAME}            kvwebautofnb2
${retailer_id}              487247
${api_gateway_kvw}          https://gateway.stg-kiotvietweb.fun/api
${api_gateway_url}          https://gateway.stg-kiotvietweb.fun/api
${merchant_id}
#merchant_id lấy trong api by-merchant-id khi load weborder
${branch_id_theme}
#branch_id_theme (ko phải theme_id) lấy trong api by-merchant-id khi load weborder
${id_theme_thuc_don_co_ban_KV}
${platform}                 fnb
${merchant_name}            kvwebautofnb2