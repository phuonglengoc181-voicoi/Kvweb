*** Variables ***
${browser}                  headlesschrome
${web_url}                  https://fnb.kiotviet.vn/laviet#/DashBoard
${website}                  https://laviet.kiotvietweb.vn
${e_menu}                   https://theme.kiotvietweb.vn/fnb/1499567-10344-_all
${retry}                    5
${retry_interval}           25s
${timeout}                  30
${max_retries}              3

#KV
${account}                  admin
${password}                 123
${iframe_theme_xem_thu}     //iframe[contains(@src,'theme.kiotvietweb.vn')]
#Api
${API_URL}                  https://fnb.kiotviet.vn/api
#${merchant_id}                253965
${BRANCH_ID}                10344
${URL}                      https://fnb.kiotviet.vn
${URL_ADMIN_MERCHANT}       https://admin-fnb.kiotvietweb.vn
${API_PARTNER_FNB}          https://fnb-partner.kiotviet.vn
${USER_ADMIN}               admin
${USER_ND}                  admin
${USER_PASSWORD}            123
${RETAILER_NAME}            laviet
${retailer_id}              1499567
${api_gateway_kvw}          https://gateway.kiotvietweb.vn/api
${api_gateway_url}          https://gateway.kiotvietweb.vn/api
${URL_CDN}                  https://cdn.kiotvietweb.vn
${platform}                 fnb
${merchant_name}            laviet
#${merchant_id}              2563697c9fd0fb3b83f6e3a23f89de33
#merchant_id lấy trong api by-merchant-id khi load weborder
#${branch_id_theme}          0db58ff16035a3f746b1c372412ae6da
#branch_id_theme (ko phải theme_id) lấy trong api by-merchant-id khi load weborder
#${id_theme_thuc_don_co_ban_KV}          645a1d5da0e9490d7c075912
