*** Keywords ***
Open Browser To Home Page
    Delete Old Reports And Screenshots
    Open Browser    ${BASE_URL}    ${BROWSER}
    Maximize Browser Window
    Set Selenium Implicit Wait    0 seconds
    Set Selenium Timeout          20 seconds

Delete Old Reports And Screenshots
    Remove Directory    ${REPORTS_DIR}    recursive=True
    Remove Directory    ${SCREENSHOTS_DIR}    recursive=True
    Remove Directory    ${ALLURE_RESULTS_DIR}    recursive=True
    Create Directory    ${REPORTS_DIR}
    Create Directory    ${ALLURE_RESULTS_DIR}
    Create Directory    ${SCREENSHOTS_DIR}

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

Search For Product
    [Arguments]    ${product}
    Wait Until Element Is Visible    id=twotabsearchtextbox    20 seconds
    Wait Until Element Is Enabled    id=twotabsearchtextbox    20 seconds
    Input Text    id=twotabsearchtextbox    ${product}
    Wait Until Element Is Visible    id=nav-search-submit-button    20 seconds
    Click Button    id=nav-search-submit-button
    Wait Until Page Contains Element    xpath=//span[contains(text(), '${product}')]    30 seconds

Add Product To Cart
    [Arguments]    ${product_name}
    Wait Until Page Contains Element    xpath=//span[contains(text(), '${product_name}')]    30 seconds
    ${add_button}=    Get WebElement    xpath=//span[contains(text(), '${product_name}')]/ancestor::div[contains(@class, 's-result-item') and not(contains(@class, 'AdHolder'))]//input[@name='submit.add-to-cart']
    Wait Until Element Is Visible    ${add_button}    20 seconds
    Wait Until Element Is Enabled    ${add_button}    20 seconds
    Click Element    ${add_button}
    Wait Until Element Is Visible    id=nav-cart    20 seconds
    Click Element    id=nav-cart
    Wait Until Page Contains    ${product_name}    30 seconds

Go To Cart
    Wait Until Element Is Visible    id=nav-cart    20 seconds
    Click Element    id=nav-cart
    Wait Until Page Contains Element    css=div.sc-list-body    20 seconds

Verify Product Is In Cart
    [Arguments]    ${product_name}
    Wait Until Page Contains    ${product_name}    20 seconds

Add Product To Wishlist
    [Arguments]    ${product_name}
    Wait Until Page Contains Element    xpath=//span[contains(text(), '${product_name}')]    30 seconds
    ${wishlist_button}=    xpath=//span[contains(text(), '${product_name}')]/ancestor::div[contains(@class, 's-result-item') and not(contains(@class, 'AdHolder'))]//span[contains(@id,'wishlist-button') or contains(@aria-label,'Add to List') or contains(text(),'Add to List') or contains(text(),'Add to Wish List')]
    Wait Until Element Is Visible    ${wishlist_button}    20 seconds
    Click Element    ${wishlist_button}
    Wait Until Page Contains    Added to List    20 seconds

Go To Wishlist
    Wait Until Element Is Visible    id=nav-link-accountList    20 seconds
    Click Element    id=nav-link-accountList
    Wait Until Page Contains Element    xpath=//a[contains(@href,'wish-list') or contains(text(),'Wish List')]    20 seconds
    Click Element    xpath=//a[contains(@href,'wish-list') or contains(text(),'Wish List')]
    Wait Until Page Contains Element    xpath=//div[contains(@class,'wishlist') or contains(@id,'wl-list')]    30 seconds

Verify Product Is In Wishlist
    [Arguments]    ${product_name}
    Wait Until Page Contains    ${product_name}    30 seconds
