*** Variables ***
${browser}                  headlesschrome
${web_url}                  https://tranght8.kiotonline.shop:9921/man/#
${retry}                    5
${retry_interval}           15s
${timeout}                  30
${max_retries}              3

#KV
${account}                  admin
${password}                 1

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
${tiktok_bearer_token}      ROW_5zLfPAAAAAD-FkkvC3Jr9hXMshgcbe_I-IRAl5Ycw6BH-rFKn_dTHWGPWi6iIVRHI08SzD_PwbRrLdk8LAvgE1CaBBCWWMiH5zKCrxzbm2RLbLCfc-bOWA
${tiktok_api_shop_id}       7494530586889194270

#Tool
${endpoint_shopee_tool}         https://shopee-tool-dev.kiotonline.shop
${endpoint_webhook_tool}        https://webhook-dev.kiotonline.shop
${endpoint_lazada_tool}         https://lzdtiki-tool-dev.kiotonline.shop
${endpoint_tiki_tool}           https://lzdtiki-tool-dev.kiotonline.shop
${endpoint_sendo_tool}          https://sendo-tool-dev.kiotonline.shop
${endpoint_tiktok_tool}         https://tiktok-tool-dev.kiotonline.shop
${endpoint_lazada_pos_tool}     https://lazada-tool-dev.kiotonline.shop
${endpoint_tiki_pos_tool}       https://tiki-tool-dev.kiotonline.shop

#Api
${XTEAM_TOOL_URL}           https://kol-xteam-internal-tools-dev.kiotonline.shop
${API_URL}                  https://api-dev.kiotonline.shop/api
${CHANNEL_API}              https://omni-channel-api-dev.kiotonline.shop
${CHANNEL_API_v2}           https://omni-channel-api-dev.kiotonline.shop
${BRANCH_ID}                3216
${LATESTBRANCH}             LatestBranch_384313_140323
${URL}                      https://api-dev.kiotonline.shop
${USER_ADMIN}               admin
${USER_ND}                  admin
${USER_PASSWORD}            1
${RETAILER_NAME}            tranght8
${SALE_API_URL}             https://autotmdt01.kvpos.com:59923/api
${PROMO_API}                https://kvpos.com:3209/api
${WARRANTY_API}             https://kvpos.com:53310/api
${TIMESHEET_API}            https://kvpos.com:55010

#Pos
${endpoint_kvpos_oders}     https://pos-order-service-dev.kiotonline.shop

#Facebook Pos
${fb_pos_bearertoken}       Bearer eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiIsImtpZCI6InNCeCJ9.eyJpc3MiOiJrdnNzand0Iiwic3ViIjoxMCwiaWF0IjoxNjY5MzQ4NTczLCJleHAiOjE2NzE5NDA1NzMsInByZWZlcnJlZF91c2VybmFtZSI6IkFkbWluIiwicm9sZXMiOlsiVXNlciJdLCJrdnVzZXRmYSI6MCwia3Z3YWl0b3RwIjowLCJrdnNlcyI6IjJiODIzNWJkOGI5YjQ5ZmQ5MDdhYjQ3OTdiN2NmZGI2Iiwia3Z1aWQiOjEwLCJrdmxhbmciOiJ2aS1WTiIsImt2dXR5cGUiOjAsImt2dWxpbWl0IjoiRmFsc2UiLCJrdnVhZG1pbiI6IlRydWUiLCJrdnVhY3QiOiJUcnVlIiwia3Z1bGltaXR0cmFucyI6IkZhbHNlIiwia3Z1c2hvd3N1bSI6IlRydWUiLCJrdmJpZCI6OSwia3ZyaW5kaWQiOjEsImt2cmNvZGUiOiJhbm50MjIiLCJrdnJpZCI6NjYzMDc5LCJrdnVyaWQiOjY2MzA3OSwia3ZyZ2lkIjoxLCJwZXJtcyI6IiJ9.q-sIykctIOcdVTow-QWyKi_1sTMymvI9X4WNn6HwXa9rb4hdXANXlr1zrASrN9v6eMmnOIqB4W4plfCqul7xhSpMye30-AjPRaS2pbAjepJm9rBbVcMAtJe-cZ3_edQd4jaLlOS5zqqEYyHIY5Y4FOkJdC86BSsV8XntKmy5f3Sq1Bmw9Cbc7kSjNACWzMcKutpExFyjwoMLxFUH83Z20N-MRE-yjA019evnNiLNFCVnUlrFRjioICbf1Htvbf8wSnd45bUZLtIILZeuIZ2hhmRU8BuY8EAky0AoT5Nl3rOkGvrJ3WIjqhc9-It0fxlzzC4BRN7UVxrkIO47sS9UCw
${fb_pos_retailer_id}       663079
${fb_pos_api_endpoint}      https://fb-websocket-api-dev.kiotonline.shop
