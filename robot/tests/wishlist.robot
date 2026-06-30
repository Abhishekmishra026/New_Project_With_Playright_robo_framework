*** Settings ***
Documentation    Add product to wishlist and verify it is present
Resource         ../resources/common.robot
Suite Setup      Global Suite Setup
Suite Teardown   Global Suite Teardown

*** Test Cases ***
Add product to wishlist
    [Tags]    wishlist
    Login To Amazon
    Search For Product    ${WISHLIST_SEARCH_TERM}
    Add Product To Wishlist    ${WISHLIST_PRODUCT}
    Go To Wishlist
    Verify Product Is In Wishlist    ${WISHLIST_PRODUCT}
