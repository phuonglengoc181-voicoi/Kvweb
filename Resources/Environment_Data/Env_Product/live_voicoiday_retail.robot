*** Variables ***
${browser}                  headlesschrome
${web_url}                  https://voicoiday.kiotviet.vn/man/#
${website}                  https://voicoiday.kiotvietweb.vn
${retry}                    5
${retry_interval}           25s
${timeout}                  30
${max_retries}              3

#KV
${account}                  admin
${password}                 Kvweb@2024
${iframe}                   //iframe[contains(@src,"admin")]

#GA
${account_GA}               voicoidayanalytics@gmail.com
${password_GA}              Citigo@123
${time_wait_GA}             25s
#${properties&app_retail}    Retail [Production]
#${properties&app_fnb}       Fnb [Production]

#firebase
${properties&app_retail}    KVW Retail MC
${properties&app_retail_consumer}        KVW Retail Consumer
${properties&app_fnb}       KVW FnB MC
${iframe_GA}                //iframe[@id="iframe-analytics"]
#Api
${API_URL}                  https://api-man1.kiotviet.vn/api
${BRANCH_ID}                141657
${URL}                      https://api-man1.kiotviet.vn
${URL_ADMIN_MERCHANT}       https://admin.kiotvietweb.vn
${URL_CDN}                  https://cdn.kiotvietweb.vn
${environment}              production
${USER_ADMIN}               admin
${USER_ND}                  admin
${USER_PASSWORD}            Kvweb@2024
${RETAILER_NAME}            voicoiday
${retailer_id}              500364057
${mykiot_merchant_id}       6e671ae6b69f3f92bd52d6d90d3f16e5
${api_gateway_url}          https://gateway.kiotvietweb.vn/api
${api_gateway_kvw}          https://gateway.kiotvietweb.vn/api
${location_id_chi_nhanh_trung_tam}              637edc45189d847eb109dd13
${platform}                 retail
${api_sale_url}             https://api-sale.kiotviet.vn/api
#Data
${id_category_nuoc_ngot}    be801e6ac06f6c716fe77da18f47269b

#web
${header_pattern}           //div[@id='header-pattern']

#Domain custom
${ten_mien_so_huu}          trangprod.hoapornhub.site