*** Variables ***
${browser}                  chrome
${web_url}                  https://xteamtestauto01.kiotviet.vn
${retry}                    5
${retry_interval}           25s
${timeout}                  30
${max_retries}              3
${fb_pos_web_url}           https://xteamtestauto01.kiotviet.vn

#KV
${account}                  admin
${password}                 123

#Shopee Shop
${ban_hang_shopee}          https://banhang.shopee.vn/
${shopee_shop}              kiotviet_test2021
${shopee_api_endpoint}      https://partner.shopeemobile.com
${shopee_api_partner_id}    2002879
${shopee_api_secret_key}    ee722c09999b130b71294cabe9647a1cd79447d1baa72cb5461d6cbe1ee7d676
${shopee_api_shop_id}       39732564
${shopee_auth_id}           474990

#shopee shop 2
${shopee_shope_2}           anzinshop

#Lazada Shop
${lazada_api_endpoint}      https://api.lazada.vn/rest
${lazada_access_token}      50000700f32Bk5nraaagYfowgSSi7ijUhKxVGoHOmvlq1eb940eezFlxODB3chy
${lazada_app_key}           101343
${lazada_sign_method}       sha256
${lazada_secret_key}        fq3PbbVkM8dGjPTUewuTBRCWAlO1yuql
${lazada_shop}              QUẦN ÁO BABY
${lazada_api_shop_id}       200165964007
${lazada_auth_id}           830

#Tiki Shop
${tiki_api_endpoint}        https://api.tiki.vn
${tiki_bearer_token}        mcVDVLNKi3SkQBisgtM7rrFE8m0L22AOJ3_LXyMolDA.Bmwf9ipB7ak3F376xqkxjATgR08lQoywWQvNo1LlIK4
${tiki_shop}                KiotViet
${tiki_auth_id}             828
${tiki_api_shop_id}         110571

#Sendo Shop
${sendo_api_endpoint}       https://open.sendo.vn
${sendo_shop_key}           c052fa45895a468693f90f79cbd3f80e
${sendo_secret_key}         1d16c82e0ad94938ba5f31d2c49ae051
${sendo_shop}               KiotvietTest
${sendo_auth_id}            923
${sendo_api_shop_id}        852139

#Tiktok Shop
${tiktok_shop}              TestBigSeller02
${tiktok_auth_id}           831
${tiktok_app_key}           4i6kpg
${tiktok_app_secret}        491abd465c7fcbd353af8e077a5810db764662fd
${tiktok_bearer_token}      ROW_g-hk6AAAAABStHkgIse9WUFEUs1cF4T71IXrTY11jqU1DifkfgxnG7miGrcnBacaY1n9gFWYVn7Ofde_f-kHJnPhLol5ushn
${tiktok_api_shop_id}       7494530586889194270
${tiktok_host}              https://open-api.tiktokglobalshop.com

#Api
${XTEAM_TOOL_URL}           https://xteam-internal-tools.kiotonline.com
${API_URL}                  https://xteamtestauto01.kiotviet.vn/api     #https://api-man.kiotviet.vn/api
${CHANNEL_API}              https://omni.kiotapi.com
${CHANNEL_API_v2}           https://omni.kiotapi.com
${BRANCH_ID}                1306000
${LATESTBRANCH}             LatestBranch_1139555_1310980
${URL}                      https://xteamtestauto01.kiotviet.vn
${USER_ADMIN}               admin
${USER_ND}                  admin
${USER_PASSWORD}            123
${RETAILER_NAME}            xteamtestauto01
${SALE_API_URL}             https://api-sale2.kiotviet.vn/api
${PROMO_API}                https://kvpos.com:3209/api
${WARRANTY_API}             https://kvpos.com:53310/api
${TIMESHEET_API}            https://kvpos.com:55010
${API_REQUEST_URL}          https://api-man.kiotviet.vn/api
${API_CAMPAIGN}             https://api-promotion1.kiotviet.vn/api

${fb_pos_bearertoken}       Bearer eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiIsImtpZCI6IndYYSJ9.eyJpc3MiOiJrdnNzand0Iiwic3ViIjoxMzEwOTgwLCJpYXQiOjE2Nzc2NTM3OTAsImV4cCI6MTY4MDA3Mjk5MCwicHJlZmVycmVkX3VzZXJuYW1lIjoiQWRtaW4iLCJyb2xlcyI6WyJVc2VyIl0sImt2dXNldGZhIjowLCJrdndhaXRvdHAiOjAsImt2c2VzIjoiZGZjMzhmMTMxZjI0NDljNWFjMmVhYjI0MGQwYWRkZjQiLCJrdnVpZCI6MTMxMDk4MCwia3Z1dHlwZSI6MCwia3Z1bGltaXQiOiJGYWxzZSIsImt2dWFkbWluIjoiVHJ1ZSIsImt2dWFjdCI6IlRydWUiLCJrdnVsaW1pdHRyYW5zIjoiRmFsc2UiLCJrdnVzaG93c3VtIjoiVHJ1ZSIsImt2YmlkIjoxMzA2MDAwLCJrdnJpbmRpZCI6OSwia3ZyY29kZSI6Inh0ZWFtdGVzdGF1dG8wMSIsImt2cmlkIjoxMTM5NTU1LCJrdnVyaWQiOjExMzk1NTUsImt2cmdpZCI6MzYsInBlcm1zIjoiIn0.T-HZxtUD3LihQhNMTE3uk9-amXUdFOZ95ZahFNQQY9Dqt5Jyj1JnXHMQB6c0irDqMmoCq9mOMUOwVsBy1IKOyseeR_ehIPZMK_vOl2-dm_-5lCKXphQY5TL-ph93vkYnm6DkLWeOPyFFvWeVnRIewIKRoubwifkXUZdFVd2QtYhu6zTxWlZgo5ObIfCIN0YJX7bcWYAJXI9x08l47LxcirMuV7Tf4V2gvugIi8DB2J2g4hGFPZqOv-kCF4XTDgGcCnB67lttmgrsjTySBZZN1M1NsueK42t5s6TVxKc9A1UYbCBxUGQdPS8bEkn3C60TTrtZP5WTNL5ssuBrEDvYzg
${fb_extended_token}        EAAGINEDhQzIBADmPqnS3TqWMnVQZAqMD8f3G2U46VIg08sayn8GWDXM2NUksjjnT5i49y9W9lpz6ZCqqKYrdlHIUUZAEZALGzXl36GEU4giqDttt9fEpHt1xZCBdEapSrUIUY4O975HmaeEHjK0qnxdZCp8SlluLvIXeI0fT7nqg0vKlQOeUeiFaw1aCUagaZC1q3n5l0Uvv7ynEwgK9fUQTZC3RP8onPuslaKPFe61D5gZDZD
${fb_pos_retailer_id}       1139555
${fb_pos_api_endpoint}      https://fbc.kiotapi.com
${endpoint_kvpos_oders}     https://kol.kiotonline.com
${endpoint_messenger_fb}    https://graph.facebook.com

#Mobile
${Retailer}                 xteamtestauto01
${retailer_id}              1139555
${API_URL_MOBILE}           https://mobile.kiotapi.com
${URL_register}             https://internal-api.citigo.com.vn

#biến cho tc KOL-16233 kết nối tối đa fanpage facebook
@{access_token_fb_pos_list}     EAAGINEDhQzIBACnv76ZBdDRDiyKcySXMSsaypaO1woGqLiAa7jHOAN2UYKN1hGnprYkBdQCoex8tNY1SkjmXxehukcj8jWNIQML5w4hnbBr3eYqSVPwXZCD3TvSzA5hlSInnfLj5h9PfdCOh20ON4mOIptgTN9YeUDDw0ZBiJneUVcit0in
                    ...         EAAGINEDhQzIBAFts3SGctEjrS3OsBXGeKmqK07znIDqC1s5UZCsbvZAHZCW3JVybE677nVnj88SPImt82ZCAoP3pSAmZASF2Y1JFT1tq2w97ZC5OoqClfnuUdrcnCHAyKH9ExsE44ndz6sReQqNFEQz4XQu4awdnasUgjE9dZAn1EZBIt01YtYKi
                    ...         EAAGINEDhQzIBADfpyz3ZBOhLLzcejZCGRSw68KXnkSx4S7ZBYpGJHurZCkRTzQCYA9MdMdZB78eS3pj5ZCaOUWoxaOZCX3SvZCrcaKyVZC0cu6fi1jgffPAVQKZBvUUiiWgQWSbF4ZCkitp0pIs0tDqZAMjohlIZC4QSGl3ZBZCZAVZBjI12aiiRbN9GZAy1dr
                    ...         EAAGINEDhQzIBAPb7oZBhPkFaUkJKrbythrsj3Sr0UOZCOukcWDFEwZC82sP0wtDjcktJg7ZCDHMrz93ewF6iV3xQJ0idXCulEtEzlfRtQY12e2OcGa3ZAMUUZAuun4A2MiNW5iRFTThsdzV40reFmGPR32ReLZCM9btq8pMawx7bGfPZANInlz1y
                    ...         EAAGINEDhQzIBACZB7njEWUA2bkc86XBZwR13pIC36BV2WFJ1lfHZCIgGTNJnTm5O9wnZCuUAIE5vtsq5iUkx7IjhZCrBxYZBdolXQ3BXCYQiOgNTeuyY42sbvl8VkOFeNi6rOTapvN6sCPuJzLmzl4rpCJxZCG2lKcd6kl1SRMdjuXc1FkSkjfd
@{fanpage_id_fb_pos_list}           102336728901336            205023670352648     103499714808323         171891621602866     111037168466134
@{fanpage_name_fb_pos_list}         U là trời.                 Tracy 90            Thời trang công sở      Page zozobin        Page này dùng để test thôi nhé
${access_token_fb_thuy_minh}    EAAGINEDhQzIBADmPqnS3TqWMnVQZAqMD8f3G2U46VIg08sayn8GWDXM2NUksjjnT5i49y9W9lpz6ZCqqKYrdlHIUUZAEZALGzXl36GEU4giqDttt9fEpHt1xZCBdEapSrUIUY4O975HmaeEHjK0qnxdZCp8SlluLvIXeI0fT7nqg0vKlQOeUeiFaw1aCUagaZC1q3n5l0Uvv7ynEwgK9fUQTZC3RP8onPuslaKPFe61D5gZDZD
${access_token_fb_thien_thien}  EAAGINEDhQzIBAN8lWqZBTmXiS9cTV3xOQGpcUTyxTawhMrK3jpOl9qyVBQ6cmDjB6NnhiQv46CMfBZAzBiKvbzWcalinJYTR8nWi82FO61vI3eRRiZB59UNiZBKCo3WZApcskm2Uo2vome5kVTh4SdRf00tp2ANGQbFdogXgeNbm7a2iVHW70SzLnCQvZBQTKNg0TfXayZB4ZBa94SE6fGmWMerCOAZCmYSY7AazZC1JEomQZDZD