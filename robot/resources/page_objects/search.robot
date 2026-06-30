*** Keywords ***
Search For Product
    [Arguments]    ${product}
    Wait Until Element Is Visible    id=twotabsearchtextbox    20 seconds
    Wait Until Element Is Enabled    id=twotabsearchtextbox    20 seconds
    Input Text    id=twotabsearchtextbox    ${product}
    Wait Until Element Is Visible    id=nav-search-submit-button    20 seconds
    Click Button    id=nav-search-submit-button
    Wait Until Page Contains Element    xpath=//span[contains(text(), '${product}')]    30 seconds
