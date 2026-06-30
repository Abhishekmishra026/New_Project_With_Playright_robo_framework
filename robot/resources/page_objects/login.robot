*** Keywords ***
Login To Amazon
    Wait Until Element Is Visible    id=nav-link-accountList    20 seconds
    Click Element    id=nav-link-accountList
    Wait Until Element Is Visible    id=ap_email    20 seconds
    Input Text    id=ap_email    ${AMAZON_USERNAME}
    Click Button    id=continue
    Wait Until Element Is Visible    id=ap_password    20 seconds
    Input Password    id=ap_password    ${AMAZON_PASSWORD}
    Click Button    id=signInSubmit
    Wait Until Element Is Visible    id=nav-link-accountList    20 seconds
