*** Settings ***
Documentation    Add iPhone 17 128GB Black to cart
Resource         ../resources/common.robot
Suite Setup      Global Suite Setup
Suite Teardown   Global Suite Teardown

*** Test Cases ***
Add iPhone 17 128GB Black to cart
    Search For Product    ${SEARCH_TERM}
    Add Product To Cart    ${PRODUCT_NAME}
    Go To Cart
    Verify Product Is In Cart    ${PRODUCT_NAME}
