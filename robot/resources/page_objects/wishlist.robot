*** Keywords ***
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
    Click Element    xpath=//a[contains(@href,'wish-list') or contains(text(),' Wish List')]
    Wait Until Page Contains Element    xpath=//div[contains(@class,'wishlist') or contains(@id,'wl-list')]    30 seconds

Verify Product Is In Wishlist
    [Arguments]    ${product_name}
    Wait Until Page Contains    ${product_name}    30 seconds
