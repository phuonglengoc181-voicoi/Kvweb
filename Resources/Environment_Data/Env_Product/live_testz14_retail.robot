*** Variables ***
${browser}                  chrome
${web_url}                  https://testz14.kiotviet.vn/man/#
${website}                  https://testz14.kiotvietweb.vn/
${admin_merchant_url}       https://newadmin.kiotvietweb.vn/retail/sso?code=eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiIsImtpZCI6IndYYSJ9.eyJpc3MiOiJrdnNzand0Iiwic3ViIjoxMzg0MjM0LCJpYXQiOjE2ODk2NzAyODEsImV4cCI6MTY5MjA4OTQ4MSwicHJlZmVycmVkX3VzZXJuYW1lIjoiYWRtaW4iLCJyb2xlcyI6WyJVc2VyIl0sImt2c291cmNlIjoiUmV0YWlsIiwia3Z1c2V0ZmEiOjAsImt2d2FpdG90cCI6MCwia3ZzZXMiOiJhYWYyNzA2ZDc2ZGY0ODliYTQxMWQ0N2ZmMDNmM2ZjYyIsImt2dWlkIjoxMzg0MjM0LCJrdmxhbmciOiJ2aS1WTiIsImt2dXR5cGUiOjAsImt2dWxpbWl0IjoiRmFsc2UiLCJrdnVhZG1pbiI6IlRydWUiLCJrdnVhY3QiOiJUcnVlIiwia3Z1bGltaXR0cmFucyI6IkZhbHNlIiwia3Z1c2hvd3N1bSI6IlRydWUiLCJrdmN0eXBlIjozLCJ1c2VCSSI6eyJDdXN0b21lckJJUmVwb3J0X1JlYWQiOltdLCJTYWxlQklSZXBvcnRfUmVhZCI6W10sIlByb2R1Y3RCSVJlcG9ydF9SZWFkIjpbXSwiRmluYW5jZUJJUmVwb3J0X1JlYWQiOltdfSwia3ZiaWQiOjEyNDA5MDMsImt2cmluZGlkIjo5LCJrdnJjb2RlIjoidGVzdHoxNCIsImt2cmlkIjoxNDUxMjU2LCJrdnVyaWQiOjE0NTEyNTYsImt2cmdpZCI6MTQsInBlcm1zIjoiIn0.kUeHZsIaPYbWuaawOYRiqKcQakjDk_Dbbtvseqe8TWoR-oqDX4sEY149bUHj0jF9yylhsd1vil6k08088cXrllcjtWHhEbjt8etmX0GteZNTZ1p6xiABomkOgtqlf_05u3OpyrvmQFEHKIN4xUDFMNYhWkNIRa7WglQvzNoyP0lf9mbFmKZ5ez7EgfRrZED0NKERMlhIDoOb1gFEowuCZw8t0u8M1VJVlsHod0iKSS-Huf2On4jhSvjUPq6QbiCxNrSjUnDcwUswHzLd82qfSK_9-0cUO770HPd9Uj2q73Djk_wEHvmKE4D02WYUgWWKh-yoVb4luLV0P0egCoCNdw&website_url=admin-merchant/theme/store
${retry}                    5
${retry_interval}           25s
${timeout}                  30
${max_retries}              3

#KV
${account}                  admin
${password}                 123
${iframe}                   //iframe[contains(@src,"newadmin")]

#Api
${API_URL}                  https://api-man2.kiotviet.vn/api
${BRANCH_ID}                1240903
${URL}                      https://api-man2.kiotviet.vn
${USER_ADMIN}               admin
${USER_ND}                  admin
${USER_PASSWORD}            123
${RETAILER_NAME}            testz14
${retailer_id}              1451256
${api_gateway_url}          https://gateway.mykiot.vn/api
${location_id_chi_nhanh_trung_tam}              637edc45189d847eb109dd13