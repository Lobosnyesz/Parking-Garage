*** Settings ***
Library           Selenium2Library

*** Test Cases ***           
#- Sikeres bejelentkezes ervenyes felhasznalonevvel es jelszoval
LOgin with valid credentials
    Open Browser    https://parking-garage-app.netlify.app/    firefox
    Click Element   xpath=/html/body/div/main/div/div[1]/div/a[1]
    Input Text    id=email    bognar.mate.zsolt@diak.szbi-pg.hu
    Input Password    id=password     almaspite
    Click Button    id=login-button
    Sleep    2s
    Page Should Not Contain Element    xpath=//*[@id="login-link"]

#- Sikertelen bejelentkezes hibas jelszo eseten
Login with invalid credentials
    Open Browser    https://parking-garage-app.netlify.app/    firefox
    Click Element   xpath=/html/body/div/main/div/div[1]/div/a[1]
    Wait Until Element Is Visible    id=email    5s
    Input Text    id=email    bognar.mate.zsolt@diak.szbi-pg.hu
    Input Password    id=password     hibasjelszo
    Click Button    id=login-button
    Sleep    2s
    Page Should Contain Element    xpath=/html/body/div/main/div/div/div[1]

#- Sikertelen bejelentkezes nem letezo felhasznaloval
Login with non-existing user
    Open Browser    https://parking-garage-app.netlify.app/    firefox
    Click Element   xpath=/html/body/div/main/div/div[1]/div/a[1]
    Wait Until Element Is Visible    id=email    5s
    Input Text    id=email    asdasd@gmail.com
    Input Password    id=password     hibasjelszo
    Click Button    id=login-button
    Sleep    2s
    Page Should Contain Element    xpath=/html/body/div/main/div/div/div[1]

#- Kotelezo mezok ellenorzese ures bejelentkezesi adatoknal
Login with empty credentials
    Open Browser    https://parking-garage-app.netlify.app/    firefox
    Click Element   xpath=/html/body/div/main/div/div[1]/div/a[1]
    Wait Until Element Is Visible    id=email    5s
    Click Button    id=login-button
    Sleep    2s
    Page Should Contain Element    xpath=/html/body/div/main/div/div/div[1]

#- Hibauzenet helyes megjelenitese sikertelen bejelentkezesnel
Login with invalid credentials and check error message
    Open Browser    https://parking-garage-app.netlify.app/    firefox
    Wait Until Element Is Visible    xpath=/html/body/div/main/div/div[1]/div/a[1]    5s
    Click Element   xpath=/html/body/div/main/div/div[1]/div/a[1]
    Wait Until Element Is Visible    id=email    5s
    Input Text    id=email    bognar.mate.zsolt@diak.szbi-pg.hu
    Input Password    id=password     hibasjelszo
    Click Button    id=login-button
    Sleep    2s
    Page Should Contain Element    xpath=/html/body/div/main/div/div/div[1]

#- Kijelentkezes utan vedett oldalak eleresenek tiltasa
Login and logout, then check access to protected pages
    Open Browser    https://parking-garage-app.netlify.app/    firefox
    Click Element   xpath=/html/body/div/main/div/div[1]/div/a[1]
    Wait Until Element Is Visible    id=email    5s
    Input Text    id=email    bognar.mate.zsolt@diak.szbi-pg.hu
    Input Password    id=password     almaspite
    Click Button    id=login-button
    Sleep    2s
    Page Should Not Contain Element    xpath=//*[@id="login-link"]
    Click Element   xpath=/html/body/div/nav/div[2]/div/button
    Sleep    2s
    Page Should Contain Element    xpath=/html/body/div/main/div/div[1]/div/a[1]
