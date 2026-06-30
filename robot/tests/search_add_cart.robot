*** Settings ***
Documentation    Search and add products to cart
Resource         ../resources/common.robot
Suite Setup      Global Suite Setup
Suite Teardown   Global Suite Teardown

*** Test Cases ***
Search and add products to cart
    [Tags]    regression
    Search For Product    ${SEARCH_TERM}

