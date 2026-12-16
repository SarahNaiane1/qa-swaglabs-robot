import os

BASE_URL = os.getenv("SAUCE_URL", "https://www.saucedemo.com").rstrip("/")
VALID_USER = os.getenv("SAUCE_USER", "standard_user")
VALID_PASSWORD = os.getenv("SAUCE_PASSWORD", "secret_sauce")
BROWSER = os.getenv("BROWSER", "chrome")