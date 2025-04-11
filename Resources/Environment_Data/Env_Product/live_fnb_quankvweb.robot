*** Variables ***
${browser}                  headlesschrome
${web_url}                  https://fnb.kiotviet.vn/quankvweb#/DashBoard
${website}                  https://theme.kiotvietweb.vn/weborder/quankvweb-500410340-253965
${e_menu}                   https://theme.kiotvietweb.vn/fnb/500410340-253965-_all
${retry}                    5
${retry_interval}           25s
${timeout}                  30
${max_retries}              3

#KV
${account}                  0902197710
${password}                 12345678
${iframe_theme_xem_thu}     //iframe[contains(@src,'theme.kiotvietweb.vn')]
#Api
${API_URL}                  https://fnb.kiotviet.vn/api
#${merchant_id}                253965
${BRANCH_ID}                253965
${URL}                      https://fnb.kiotviet.vn
${URL_ADMIN_MERCHANT}       https://admin-fnb.kiotvietweb.vn
${URL_CDN}                  https://cdn.kiotvietweb.vn
${environment}              production
${API_PARTNER_FNB}          https://fnb-partner.kiotviet.vn
${USER_ADMIN}               0902197710
${USER_ND}                  0902197710
${USER_PASSWORD}            12345678
${RETAILER_NAME}            quankvweb
${retailer_id}              500410340
${api_gateway_kvw}          https://gateway.kiotvietweb.vn/api
${api_gateway_url}          https://gateway.kiotvietweb.vn/api
${merchant_id}              2563697c9fd0fb3b83f6e3a23f89de33
#merchant_id lấy trong api by-merchant-id khi load weborder
${branch_id_theme}          0db58ff16035a3f746b1c372412ae6da
#branch_id_theme (ko phải theme_id) lấy trong api by-merchant-id khi load weborder
${id_theme_thuc_don_co_ban_KV}          645a1d5da0e9490d7c075912
${platform}                 fnb
${merchant_name}            quankvweb
