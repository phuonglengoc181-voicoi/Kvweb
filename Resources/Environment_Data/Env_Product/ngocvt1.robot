*** Variables ***
${browser}                  headlesschrome
${web_url}                  https://ngocvt1.kiotonline.shop:9921
${retry}                    4
${retry_interval}           25s
${timeout}                  30
${max_retries}              3

#KV
${account}                  admin
${password}                 123

${shopee_auth_id}           829

${ban_hang_shopee}          https://banhang.shopee.vn/
${shopee_shop}              kiotviet_test2021
${shopee_api_endpoint}      https://partner.shopeemobile.com
${shopee_api_partner_id}    841312
${shopee_api_secret_key}    bd0008a4a86d7d076480ce55ab4a9319493ffb141f150dac5b5b16081d4a5d62
${shopee_api_shop_id}       39732564

#Pos
${endpoint_kvpos_oders}     https://pos-order-service-dev.kiotonline.shop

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
${CHANNEL_API_V2}           https://omni-channel-api-dev.kiotonline.shop
${BRANCH_ID}                12
${LATESTBRANCH}             LatestBranch_384313_140323
${URL}                      https://api-dev.kiotonline.shop
${USER_ADMIN}               admin
${USER_ND}                  admin
${USER_PASSWORD}            123
${RETAILER_NAME}            ngocvt1
${SALE_API_URL}             https://ngocvt1.kiotonline.shop:9921/
${PROMO_API}                https://kvpos.com:3209/api
${WARRANTY_API}             https://kvpos.com:53310/api
${TIMESHEET_API}            https://kvpos.com:55010

#Facebook Pos
${fb_pos_bearertoken}       Bearer eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiIsImtpZCI6InNCeCJ9.eyJpc3MiOiJrdnNzand0Iiwic3ViIjoyMDkwMiwiaWF0IjoxNjY0MjYyMDg0LCJleHAiOjE2NjY4NTQwODQsInByZWZlcnJlZF91c2VybmFtZSI6ImFkbWluIiwicm9sZXMiOlsiVXNlciJdLCJrdnNlcyI6IjdjYTU3ZWZmZTA0YTQ3ZTVhZTNkN2E5ZDgyM2YzNDJkIiwia3Z1aWQiOjIwOTAyLCJrdnV0eXBlIjowLCJrdnVsaW1pdCI6IkZhbHNlIiwia3Z1YWRtaW4iOiJUcnVlIiwia3Z1YWN0IjoiVHJ1ZSIsImt2dWxpbWl0dHJhbnMiOiJGYWxzZSIsImt2dXNob3dzdW0iOiJUcnVlIiwia3ZiaWQiOjI5MTEsImt2cmluZGlkIjo5LCJrdnJjb2RlIjoiYXV0b3RtZHQwMSIsImt2cmlkIjo2NjcxOTgsImt2dXJpZCI6NjY3MTk4LCJrdnJnaWQiOjEsInBlcm1zIjoiIn0.NIx8xAQhbDCDZfBt6JhHoKJS63_H5ni5x-0vdLw6dP0GJgD1CDtLEqo07Gzs1WRoSdTmB0XyNa3Qiwk8iD0LeYNM5Rpegvxa2QrmELTwIgTk9SEpFSxJveKcmUZiWXAROckO_ykSjSSIchGt9uNP1SgetSd2p1ogk6iPgt6z6sVyeHbbKmulert5liNAoJ-LtGohe4djnMA98ZQw5d6U8Ca-2nUn3fOLh6SynsrF2Ts23J3V-wOwtnp0rt6RwZpdoRCTKeXkAUw7OxQDQnr6TaxvFg4ndrItP-lXFk6CU9kiOEvhLwZE9LZwEFJhibSa3feJIApbLIy3cuCzSCru5Q
${fb_pos_retailer_id}       667198
${fb_pos_api_endpoint}      https://fb2.kvpos.com:53123