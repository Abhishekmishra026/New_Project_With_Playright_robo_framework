import os
import sys

ROOT_DIR = os.path.abspath(os.path.join(os.path.dirname(__file__), '..', '..', '..'))
sys.path.insert(0, ROOT_DIR)

from config import Config

BASE_URL = Config.BASE_URL
BROWSER = os.getenv('BROWSER', 'chrome')
AMAZON_USERNAME = Config.AMAZON_USERNAME
AMAZON_PASSWORD = Config.AMAZON_PASSWORD
REPORTS_DIR = os.path.join(ROOT_DIR, 'reports')
ALLURE_RESULTS_DIR = os.path.join(REPORTS_DIR, 'allure-results')
SCREENSHOTS_DIR = os.path.join(ROOT_DIR, 'screenshots')

