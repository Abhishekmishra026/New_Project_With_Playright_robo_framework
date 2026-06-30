*** Settings ***
Documentation    Shared suite setup/teardown keywords to be used in test suites

*** Keywords ***
Global Suite Setup
    Delete Old Reports And Screenshots
    Open Browser To Home Page

Global Suite Teardown
    Close Browser
