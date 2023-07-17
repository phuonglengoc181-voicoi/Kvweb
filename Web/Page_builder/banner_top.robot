*** Settings ***
Resource    ../../Common/Lib/import.robot
*** Keywords ***
*** Variables ***
${button_doi_mau_mau_nen}       //p[text()="Màu nền"]/parent::div//button[text()="Đổi màu"]
${thanh_doi_mau}                //div[@class="rcp-hue-cursor"]