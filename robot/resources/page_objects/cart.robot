*** Keywords ***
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
