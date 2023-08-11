*** Settings ***
Resource    api_access.robot
*** Keywords ***
Áp dụng giao diện Mỹ phẩm chính hãng Saki
    ${headers}     Create Dictionary    Authorization=${bearer_token}    Accept=application/json, text/plain, */*
    Create Session    API     ${api_gateway_url}     headers=${headers}    verify=True
    ${response}=     Post Request    API    /v1/retail/merchant/apply-theme/cosmetic_3
    log    ${response.text}
    Should Be Equal As Strings    ${response.status_code}    200
    [Return]      ${response}

Áp dụng giao diện Tạp hóa MINIMARK
    ${headers}     Create Dictionary    Authorization=${bearer_token}    Accept=application/json, text/plain, */*
    Create Session    API     ${api_gateway_url}     headers=${headers}    verify=True
    ${response}=     Post Request    API    /v1/retail/merchant/apply-theme/grocery_2
    log    ${response.text}
    Should Be Equal As Strings    ${response.status_code}    200
    [Return]      ${response}

Điều chỉnh thứ tự cho bảng giá Nước ngọt lên đầu trang
    ${headers}     Create Dictionary    Authorization=${bearer_token}    Accept=application/json, text/plain, */*   Content-Type=application/json
    ${body}    set variable    {"category_order":["9b46d4098f2c73ca6bcca6cd1db47e6e","7eb00f8327a10ec4d59835dfa0bddf20","8ebbea4826a7e38caf47f0a82d147abc","9a2697c13d8b598c420a1737b9bdfdb6","afcbd4c83b1a573ff0fdd3c0d6d294fa","b8f33d32fbea526e3dd13dac923d40f1","c300c5e6579d17fa32f0c6c9349a965b","85115ddc3931b9515139a1bd30d7ef69","0444b38a306e1b820e1cd426a7a62b55","c432cad99287c1bc02220afdff1c2aa7","3e7bb6a1a922289233b4bdd5102df011","3e3762631cfd96f07fdbd703d6e0c2fe","3a00a3deaa1209ae6338e872199481db","1d9bcc9670d8d29c5124c5e16a669f3d","79c9a9ecc2bd43c73b70e374bb578d64","0da49be4c5234d815bc65c5d293c2c93","4ebcfc0e217b2695df112d9b464341df","40e1f86212a4066f6fdb9f02b9dfdfbe","8ecf8a987027310986a5916a7ddb0209","e11f40ffbc746345bcb80cf99388a89f","50e453013e0aa4de0d0478cff8a1b25e","7191f16ff86a228c222203c9325117da","c1cfb5d6fe32b6a2fc3b576bdb389f09","65af2df1bee1eb82e10a783632365059","e501f4354fa630f8c6ae2a423587a3c4","b7a5193d7d01e45ac0dd0685394532f0","c411bdc6c60c7d5bf00971929cfa3bbc","f407ca8e87018b4b6e69b4a0c98bea1c","ae3b001c344da2c7366d5aca39620994","fcd6f6b3b51210c59d1804b66103f106","b1c6207fbc1dd269ff3481498241adcb","cbcd17aad888817125df5660685b1d59","667f25ddfd183619d2a8104122e3425f","75156bae7242306c0e683be7595bb033","4845cb9a328e2597b600b175756b9891","26a4fa7301d7168592fa615b3f571571","e04c59e2ce74b4abc82c263ad9a7d081","b6621dca86d512f3a818692f282f2bad","190c97cd430f4da4a4dc983dca042e92","5cc94991c2347cb1ad6c06d23e86845a","f82fbecd77ca3bf11e10dae869ae25b1","ec2114dd86e82716c020923f306413d3","0917158d73410af2a6afb5352e2ad400","7214f481ec20811e2063a188e1131e06","223ba9dec058a978ef700a4a0e90a216","27dab5856bafc76ba01edd8eb2711060","1add043cb0d866900910e5d007b3ae10","45969f7dd712fcc6ef3993289fe4a72c","16d8d190eaccd90349080ccbe5894b7b","162b314595a8695ac1a0fff64f61a175","b93ee02a9297d2759202ae12fd679949","361ab1f8d394689739b137e3256c12fc","e3761521de69b63b9e2fe6cc784ccef7","7ea204a4bbfe9747246c0ffa05f81700","d80a60e9eede3c909e1d0ad066bba618","f9cc9c4491f129d59ff2b19c1869787d","16e7b39578de5b1d385bb6b29a7fd5c2","222166b5110677ea4ae03b4622b1c368","feb34e414de7e46fa0be3facace02f2c","53dc8e446665a87a3032002226050ba3","c7f2d53e702c8019db28c6a69b2664d8","3c867579737810a262b9563e6e3d4dac","bdb38e8faafc59459c9757b9d79a8653","12187c016c131a47190094a9cdf5a9ba","045078dde104303cf70bd9842236ba78","659980a3de26ecb066eb34b7be7e1aa1","68756113eade213979e08eba0bc53469","79eadad30041d1eb214fbd5c9c689c08","531b02920da4e24e5b55122ee2bfe76f","5e6de5f6e9371a3348507685c00da4b1","ab080e2871fc81600a91a757ba5d22e3"]}
    Create Session    API     ${api_gateway_url}     headers=${headers}    verify=True
    ${response}=     Put Request    API    /v1/retail/merchant/categories/reorder-category   data=${body}
    log    ${response.text}
    Should Be Equal As Strings    ${response.status_code}    200
    [Return]      ${response}