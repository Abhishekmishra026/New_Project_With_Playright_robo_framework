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
