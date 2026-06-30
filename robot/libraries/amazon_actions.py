from selenium.webdriver.common.by import By
from selenium.webdriver.support.ui import WebDriverWait
from selenium.webdriver.support import expected_conditions as EC

class AmazonActions:
    def __init__(self, selenium_lib):
        self.selenium = selenium_lib
        self.driver = selenium_lib.driver

    def wait_for_element(self, locator, timeout=20):
        return WebDriverWait(self.driver, timeout).until(
            EC.visibility_of_element_located(locator)
        )

    def click_element(self, locator, timeout=20):
        element = self.wait_for_element(locator, timeout)
        element.click()
        return element

    def enter_text(self, locator, text, timeout=20):
        element = self.wait_for_element(locator, timeout)
        element.clear()
        element.send_keys(text)
        return element
