import os
from dotenv import load_dotenv

load_dotenv()

class Config:
    BASE_URL = os.getenv('BASE_URL', 'https://www.amazon.in/')
    HEADLESS = os.getenv('HEADLESS', 'False').lower() == 'true'
    AMAZON_USERNAME = os.getenv('AMAZON_USERNAME', '')
    AMAZON_PASSWORD = os.getenv('AMAZON_PASSWORD', '')
