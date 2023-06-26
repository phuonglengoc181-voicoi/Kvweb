*** Variables ***
${browser}                  headlesschrome
${web_url}                  https://annt22.kiotonline.shop:9921
${retry}                    8
${retry_interval}           20s
${timeout}                  30
${max_retries}              3
${fb_pos_web_url}           https://annt22.kiotonline.shop:9921
#KV
${account}                  admin
${password}                 1

#Shopee Shop
#${ban_hang_shopee}          https://banhang.test-stable.shopee.vn/
#${shopee_shop}              Platform SANDBOX 3218 240f8e7da4611a92a8f6
#${shopee_api_endpoint}      https://partner.test-stable.shopeemobile.com
#${shopee_api_partner_id}    1004710
#${shopee_api_secret_key}    c57f4ad73458d5b0ecf006c1847ecb714e4faf45c308602031f430e801c70e09
#${shopee_api_shop_id}       2962
#${shopee_webhook_url}       https://kvpos.com:53922
${shopee_auth_id}           829

${ban_hang_shopee}          https://banhang.shopee.vn/
${shopee_shop}              kiotviet_test2021
${shopee_api_endpoint}      https://partner.shopeemobile.com
${shopee_api_partner_id}    841312
${shopee_api_secret_key}    bd0008a4a86d7d076480ce55ab4a9319493ffb141f150dac5b5b16081d4a5d62
${shopee_api_shop_id}       39732564

#Lazada Shop
${lazada_api_endpoint}      https://api.lazada.vn/rest
${lazada_access_token}      50000700f32Bk5nraaagYfowgSSi7ijUhKxVGoHOmvlq1eb940eezFlxODB3chy
${lazada_app_key}           101343
${lazada_sign_method}       sha256
${lazada_secret_key}        fq3PbbVkM8dGjPTUewuTBRCWAlO1yuql
${lazada_shop}              QUẦN ÁO BABY
${lazada_api_shop_id}       200165964007
${lazada_auth_id}           830
${lazada_shop2}             DauTshop
${lazada_api_shop_id2}      200167026261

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
${tiktok_shop}              SANDBOX_7135792405617772294
${tiktok_auth_id}           831
${tiktok_app_key}           4sse9g
${tiktok_app_secret}        cc8a4ed452ef113fb03955106e90990bd9c22247
${tiktok_bearer_token}      ROW_5zLfPAAAAAD-FkkvC3Jr9hXMshgcbe_I-IRAl5Ycw6BH-rFKn_dTHWGPWi6iIVRHI08SzD_PwbRrLdk8LAvgE1CaBBCWWMiH5zKCrxzbm2RLbLCfc-bOWA
${tiktok_api_shop_id}       7494733401674254577
${tiktok_host}              https://open-api-sandbox.tiktokglobalshop.com/

#Tool
${endpoint_shopee_tool}         https://shopee-tool-dev.kiotonline.shop
${endpoint_webhook_tool}        https://webhook-dev.kiotonline.shop
${endpoint_lazada_tool}         https://lzdtiki-tool-dev.kiotonline.shop
${endpoint_tiki_tool}           https://lzdtiki-tool-dev.kiotonline.shop
${endpoint_sendo_tool}          https://sendo-tool-dev.kiotonline.shop
${endpoint_tiktok_tool}         https://tiktok-tool-dev.kiotonline.shop
${endpoint_lazada_pos_tool}     https://lazada-tool-dev.kiotonline.shop
${endpoint_tiki_pos_tool}       https://tiki-tool-dev.kiotonline.shop
${endpoint_notifiation}         https://pos-notifiation-dev.kiotonline.shop
#Api
${XTEAM_TOOL_URL}           https://kol-xteam-internal-tools-dev.kiotonline.shop
${API_URL}                  https://api-dev.kiotonline.shop/api
${WARRENTY_API_URL}         https://kv-warranty-api-dev.kiotonline.shop
${CHANNEL_API}              https://omni-channel-api-dev.kiotonline.shop
${CHANNEL_API_V2}           https://omni-api-v2-dev.kiotonline.shop
${BRANCH_ID}                9
${LATESTBRANCH}             LatestBranch_384313_140323
${URL}                      https://api-dev.kiotonline.shop
${USER_ADMIN}               admin
${USER_ND}                  admin
${USER_PASSWORD}            1
${RETAILER_NAME}            annt22
${SALE_API_URL}             https://autotmdt01.kvpos.com:59923/api
${PROMO_API}                https://kvpos.com:3209/api
${WARRANTY_API}             https://kvpos.com:53310/api
${TIMESHEET_API}            https://kvpos.com:55010
${API_CAMPAIGN}             https://kvpos.com:53213/api/

#Pos
${endpoint_kvpos_oders}     https://pos-order-service-dev.kiotonline.shop

#Facebook Pos
${fb_pos_bearertoken}       Bearer eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiIsImtpZCI6InNCeCJ9.eyJpc3MiOiJrdnNzand0Iiwic3ViIjoxMCwiaWF0IjoxNjc2Mjc0Mzc4LCJleHAiOjE2Nzg4NjYzNzgsInByZWZlcnJlZF91c2VybmFtZSI6IkFkbWluIiwicm9sZXMiOlsiVXNlciJdLCJrdnVzZXRmYSI6MCwia3Z3YWl0b3RwIjowLCJrdnNlcyI6ImJlZjU2MTYzNmU0ODRhNjM5MGEzYjc3YWZhNWU3ZGJhIiwia3Z1aWQiOjEwLCJrdmxhbmciOiJ2aS1WTiIsImt2dXR5cGUiOjAsImt2dWxpbWl0IjoiRmFsc2UiLCJrdnVhZG1pbiI6IlRydWUiLCJrdnVhY3QiOiJUcnVlIiwia3Z1bGltaXR0cmFucyI6IkZhbHNlIiwia3Z1c2hvd3N1bSI6IlRydWUiLCJrdmJpZCI6OSwia3ZyaW5kaWQiOjEsImt2cmNvZGUiOiJhbm50MjIiLCJrdnJpZCI6NjYzMDc5LCJrdnVyaWQiOjY2MzA3OSwia3ZyZ2lkIjoxLCJwZXJtcyI6IiJ9.Qsx9Ps1Z5dAfd5KSr3Ud5BRpDrob8mXgVPbmRJ73Jj2_4AOVVvAK5NcJI2cH2NwCoVEzK7CNZfmapw_Li7b0Cym7tdFhhrV-kd04_E7hC620XZ9_khf2ewiSmnjMpvIs4QmlRkv6NZKkWJHqn59lw0t0GGM9_YCw3rY_g9_lk8kwKy2Bo6q5HQjU_BV29rcH-cda9-OJlyWQld55DyhxGxcdZEIngs3qEyksSyknLIQZAvdbhopBkxHWH85b40FU8jgHsf9sDlOLN_f7xyiPgm9WYb19zJQ5gQriK1k6vu4v51U83yIaFtG6NrKcmaTcPGruLeKVTdFNcqe0SQQ4bw
${fb_pos_retailer_id}       663079
${fb_pos_api_endpoint}      https://fb-websocket-api-dev.kiotonline.shop
${fb_extended_token}        EAAGINEDhQzIBADmPqnS3TqWMnVQZAqMD8f3G2U46VIg08sayn8GWDXM2NUksjjnT5i49y9W9lpz6ZCqqKYrdlHIUUZAEZALGzXl36GEU4giqDttt9fEpHt1xZCBdEapSrUIUY4O975HmaeEHjK0qnxdZCp8SlluLvIXeI0fT7nqg0vKlQOeUeiFaw1aCUagaZC1q3n5l0Uvv7ynEwgK9fUQTZC3RP8onPuslaKPFe61D5gZDZD
${endpoint_messenger_fb}    https://graph.facebook.com

#Mobile
${Retailer}                 annt22
${retailer_id}              663079
${API_URL_MOBILE}           https://mobile-api-dev.kiotonline.shop
${URL_register}             https://internal-api.citigo.com.vn
#biến cho tc KOL-16233 kết nối tối đa fanpage facebook
@{access_token_fb_pos_list}     EAAGINEDhQzIBACmTDK0kj0A5rHDCgEITxZBctk5s9cZBtGuSBuwkzpMrZCggj3i9ZBcLoZAqC3EpzAasNPXzuhZANZCQGzFCEqbMVPOZAD2m9bpffRnvDp8oaASuHsGd7tsKItvQMFVLwkeViHshpLwkU2AT9ZAeakY4HU0IjR3KZBp2rYcrUdpkZCZA
                    ...         EAAGINEDhQzIBAFts3SGctEjrS3OsBXGeKmqK07znIDqC1s5UZCsbvZAHZCW3JVybE677nVnj88SPImt82ZCAoP3pSAmZASF2Y1JFT1tq2w97ZC5OoqClfnuUdrcnCHAyKH9ExsE44ndz6sReQqNFEQz4XQu4awdnasUgjE9dZAn1EZBIt01YtYKi
                    ...         EAAGINEDhQzIBADfpyz3ZBOhLLzcejZCGRSw68KXnkSx4S7ZBYpGJHurZCkRTzQCYA9MdMdZB78eS3pj5ZCaOUWoxaOZCX3SvZCrcaKyVZC0cu6fi1jgffPAVQKZBvUUiiWgQWSbF4ZCkitp0pIs0tDqZAMjohlIZC4QSGl3ZBZCZAVZBjI12aiiRbN9GZAy1dr
                    ...         EAAGINEDhQzIBAPb7oZBhPkFaUkJKrbythrsj3Sr0UOZCOukcWDFEwZC82sP0wtDjcktJg7ZCDHMrz93ewF6iV3xQJ0idXCulEtEzlfRtQY12e2OcGa3ZAMUUZAuun4A2MiNW5iRFTThsdzV40reFmGPR32ReLZCM9btq8pMawx7bGfPZANInlz1y
#                    ...         EAAGINEDhQzIBACZB7njEWUA2bkc86XBZwR13pIC36BV2WFJ1lfHZCIgGTNJnTm5O9wnZCuUAIE5vtsq5iUkx7IjhZCrBxYZBdolXQ3BXCYQiOgNTeuyY42sbvl8VkOFeNi6rOTapvN6sCPuJzLmzl4rpCJxZCG2lKcd6kl1SRMdjuXc1FkSkjfd
@{fanpage_id_fb_pos_list}           102336728901336            205023670352648     103499714808323         171891621602866     111037168466134
@{fanpage_name_fb_pos_list}         U là trời.                 Tracy 90            Thời trang công sở      Page zozobin        Page này dùng để test thôi nhé
${access_token_fb_thuy_minh}    EAAGINEDhQzIBADmPqnS3TqWMnVQZAqMD8f3G2U46VIg08sayn8GWDXM2NUksjjnT5i49y9W9lpz6ZCqqKYrdlHIUUZAEZALGzXl36GEU4giqDttt9fEpHt1xZCBdEapSrUIUY4O975HmaeEHjK0qnxdZCp8SlluLvIXeI0fT7nqg0vKlQOeUeiFaw1aCUagaZC1q3n5l0Uvv7ynEwgK9fUQTZC3RP8onPuslaKPFe61D5gZDZD
${access_token_fb_thien_thien}  EAAFuyBcZAz88BAJA4pil5nquzoeLeIgy3ecbOvAPUzHXvjfsZCLa7iN7VvJogbntJZAxmfZCfo3e7YxiPseecOyCSHvZBMAZAMul9i7iEmUUpGZA6HOSZBVn016R1pZCod0wQMm0dDcvzWuDQs9QPLbzWGWYD6vZBxGV7XDrvkCovh8V52MQGgdgABrLWORCCHNTp2lewokKlBzozP9xbNe6wqwzDqks0ZA8hXo0yPEkVACJwZDZD