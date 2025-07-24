#Gian hàng để test Admin Merchant
*** Variables ***
${browser}                  headlesschrome
${web_url}                  https://kvwebtestchinhanh.kiotviet.vn/man/#
${website}                  https://kvwebtestchinhanh.kiotvietweb.vn/
${retry}                    5
${retry_interval}           25s
${timeout}                  30
${max_retries}              3

#KV
${account}                  admin
${password}                 Citigo@12345
${iframe}                   //iframe[contains(@src,"newadmin")]

#GA
${account_GA}               kvwebanalytics@gmail.com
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
${BRANCH_ID}                302793
${branch_id_chi_nhanh_trung_tam}       302793
${branch_id_chi_nhanh_yet_kieu}        302815
${URL}                      https://api-man1.kiotviet.vn
${URL_ADMIN_MERCHANT}       https://admin.kiotvietweb.vn

${USER_ADMIN}               admin
${USER_ND}                  admin
${USER_PASSWORD}            Citigo@12345
${RETAILER_NAME}            kvwebtestchinhanh
${retailer_id}              500614161
${api_gateway_url}          https://gateway.kiotvietweb.vn/api
${api_gateway_kvw}          https://gateway.kiotvietweb.vn/api
${merchant_name}            kvwebtestchinhanh
${platform}                 retail
${api_sale_url}             https://api-sale.kiotviet.vn/api

#web
${header_pattern}           //div[@id='header-pattern']