*** Variables ***
${browser}                  headlesschrome
${web_url}                  https://kvwebconvert.kiotviet.vn/man/#
${website}                  https://kvwebconvert.kiotvietweb.vn/
${retry}                    5
${retry_interval}           25s
${timeout}                  30
${max_retries}              3

#KV
${account}                  0936380937
${password}                 Abc@12345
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
${BRANCH_ID}                155140
${URL}                      https://api-man1.kiotviet.vn
${URL_ADMIN_MERCHANT}       https://admin.kiotvietweb.vn

${USER_ADMIN}               0936380937
${USER_ND}                  0936380937
${USER_PASSWORD}            Abc@12345
${RETAILER_NAME}            kvwebconvert
${retailer_id}              500386685
${api_gateway_url}          https://gateway.kiotvietweb.vn/api
${api_gateway_kvw}          https://gateway.kiotvietweb.vn/api
${merchant_name}            kvwebconvert
${platform}                 retail

#web
${header_pattern}                               //div[@id='header-pattern']
