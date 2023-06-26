*** Variables ***
${browser}                  headlesschrome
${web_url}                  https://testz1.kiotviet.vn
${retry}                    5
${retry_interval}           25s
${timeout}                  30
${max_retries}              3

#KV
${account}                  admin
${password}                 Kiotviet123456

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

#Api
${XTEAM_TOOL_URL}           https://xteam-internal-tools.kiotonline.com
${API_URL}                  https://testz1.kiotviet.vn/api     #https://api-man.kiotviet.vn/api
${CHANNEL_API}              https://omni.kiotapi.com
${CHANNEL_API_v2}           https://omni.kiotapi.com
${BRANCH_ID}                6983
${LATESTBRANCH}             LatestBranch_1139555_1310980
${URL}                      https://testz1.kiotviet.vn
${USER_ADMIN}               admin
${USER_ND}                  admin
${USER_PASSWORD}            Kiotviet123456
${RETAILER_NAME}            testz1
${SALE_API_URL}             https://sale.kiotapi.com/api
${PROMO_API}                https://kvpos.com:3209/api
${WARRANTY_API}             https://kvpos.com:53310/api
${TIMESHEET_API}            https://kvpos.com:55010
${API_REQUEST_URL}          https://api-man.kiotviet.vn/api

${fb_pos_bearertoken}       Bearer eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiIsImtpZCI6IndYYSJ9.eyJpc3MiOiJrdnNzand0Iiwic3ViIjoxMzEwOTgwLCJpYXQiOjE2NTk1MjU3MTksImV4cCI6MTY2MTk0NDkxOSwicHJlZmVycmVkX3VzZXJuYW1lIjoiYWRtaW4iLCJyb2xlcyI6WyJVc2VyIl0sImt2c2VzIjoiNGZkODkwYmY0NjhmNGQxMThhMmU2OGFiMDkyM2RjN2EiLCJrdnVpZCI6MTMxMDk4MCwia3Z1dHlwZSI6MCwia3Z1bGltaXQiOiJGYWxzZSIsImt2dWFkbWluIjoiVHJ1ZSIsImt2dWFjdCI6IlRydWUiLCJrdnVsaW1pdHRyYW5zIjoiRmFsc2UiLCJrdnVzaG93c3VtIjoiVHJ1ZSIsImt2YmlkIjoxMzA2MDAwLCJrdnJpbmRpZCI6OSwia3ZyY29kZSI6Inh0ZWFtdGVzdGF1dG8wMSIsImt2cmlkIjoxMTM5NTU1LCJrdnVyaWQiOjExMzk1NTUsImt2cmdpZCI6MzYsInBlcm1zIjoiIn0.KA3brDzgRPgGhVYT1qkSjkQwdtcfia979wtnp_6nhS6l5_MChdLyV5LhhDV-eE_544jcohqZYa1_T2-N00DJf2laFxF49ZtgBptB7Ca3_zd-EgmVzM2CveYIYVHLLXzypI6lXSY1RqMCg7tg4jwk34e-MkfmOgIGUtgccu644W-hU4EPfsE5R0zVi8_hJ-mWszviDGD3ySFduH4Y0m-va5UtfS1n_dAH81OUNAIdL35vWNPZTDxTzeudP6D61pSD57YpWCeyNnJM2t9JQ_2fzpkjJP-GzajXw3D5jhZf0AVwG43NTIG7mAP-Iz4k2OkM4kuc9TBh8pxFfXFbMMXgbg
${fb_pos_retailer_id}       1139555
${fb_pos_api_endpoint}      https://fbc.kiotapi.com
${endpoint_kvpos_oders}     https://kol.kiotonline.com