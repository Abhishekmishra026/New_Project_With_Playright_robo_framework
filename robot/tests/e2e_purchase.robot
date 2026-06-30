*** Settings ***
Documentation     E-commerce end-to-end purchase tests using Robot Framework
Resource          ../resources/common.robot
Suite Setup       Global Suite Setup
Suite Teardown    Global Suite Teardown

*** Test Cases ***
Add iPhone 17 128GB Black to cart
    [Tags]    smoke
    Search For Product    ${SEARCH_TERM}
    Add Product To Cart    ${PRODUCT_NAME}
    Go To Cart
    Verify Product Is In Cart    ${PRODUCT_NAME}

Search and add products to cart
    [Tags]    regression
    Search For Product    ${SEARCH_TERM}
    Add Product To Cart    ${PRODUCT_NAME}
    Go To Cart
    Verify Product Is In Cart    ${PRODUCT_NAME}

Add product to wishlist
    [Tags]    wishlist
    Login To Amazon
    Search For Product    ${WISHLIST_SEARCH_TERM}
    Add Product To Wishlist    ${WISHLIST_PRODUCT}
    Go To Wishlist
    Verify Product Is In Wishlist    ${WISHLIST_PRODUCT}
