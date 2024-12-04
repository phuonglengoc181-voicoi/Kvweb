from robot.libraries.BuiltIn import BuiltIn
import SeleniumLibrary
from selenium import webdriver
import os
import signal
import platform

sl = BuiltIn().get_library_instance('SeleniumLibrary')


def get_driver_path():
    cur_dir = os.path.dirname(os.path.realpath(__file__))
    system = platform.system()
    print(system)
    if system == "Windows":
        return cur_dir + "/Drivers/Windows/chromedriver.exe"
    else:
        return cur_dir + "/Drivers/Linux/chromedriver"


def start_chrome_browser(url):
    options = webdriver.ChromeOptions()
    options.add_experimental_option('excludeSwitches', ['enable-logging'])
    options.add_argument("--start-maximized")
    options.add_argument('--disable-site-isolation-trials')
    options.add_argument("--ignore-certificate-errors")
    prefs = {'download.default_directory': 'C:\\auto_download', 'credentials_enable_service': False,
             'profile': {'password_manager_enabled': False}, "profile.default_content_setting_values.notifications": 2}
    options.add_experimental_option('prefs', prefs)
    options.add_experimental_option("excludeSwitches", ["enable-automation"])
    sl.create_webdriver('Chrome', options=options, executable_path=get_driver_path())
    sl.go_to(url)


def start_chrome_headless_browser(url):
    # print cur_dir
    options = webdriver.ChromeOptions()
    options.add_experimental_option('excludeSwitches', ['enable-logging'])
    prefs = {'download.default_directory': 'C:\\auto_download', 'credentials_enable_service': False,
             'profile': {'password_manager_enabled': False}, "profile.default_content_setting_values.notifications": 2}
    options.add_experimental_option('prefs', prefs)
    options.add_experimental_option("excludeSwitches", ["enable-automation"])
    options.add_argument("--no-sandbox")
    options.add_argument("--headless")
    options.add_argument("--disable-dev-shm-usage")
    options.add_argument("--disable-gpu")
    options.add_argument("--single-process")
    options.add_argument("--disable-background-networking")
    # options.add_argument("--start-maximized")
    options.add_argument("--ignore-certificate-errors")
    options.add_argument("--window-size=1920,1080")
    sl.create_webdriver("Chrome", options=options, executable_path=get_driver_path())
    # sl.create_webdriver("Remote", options=options, command_executor="http://localhost:9595/wd/hub")
    sl.go_to(url)


def verify_element_color(locator, expected_color):
    element = sl.find_element(locator)
    actual_color = element.value_of_css_property("background-color")
    # print (actual_color)
    if actual_color != expected_color:
        raise AssertionError("Element '%s' is not having expected color '%s'." % (locator, expected_color))


def start_chrome_browser_dir(url, directory):
    prefs = {
        "download.default_directory": directory,
        "download.prompt_for_download": False,
        "download.directory_upgrade": True
    }
    options = webdriver.ChromeOptions()
    options.add_experimental_option('prefs', prefs)
    options.add_argument("--start-maximized")
    options.add_argument("--ignore-certificate-errors")
    sl.create_webdriver('Chrome', options=options, executable_path=get_driver_path())
    sl.go_to(url)


def start_chrome_headless_browser_remote(url):
    options = webdriver.ChromeOptions()
    options.add_argument("--no-sandbox")
    options.add_argument("--headless")
    options.add_argument("--disable-dev-shm-usage")
    options.add_argument("--disable-gpu")
    options.add_argument("--start-maximized")
    # options.add_argument("--window-size=1440,900")
    options.add_argument("--ignore-certificate-errors")
    sl.create_webdriver("Remote", options=options, command_executor="http://192.168.0.51:5566/wd/hub")
    sl.go_to(url)


def start_chrome_headless_browser_dir(url, dir):
    prefs = {
        "download.default_directory": dir,
        "download.prompt_for_download": False,
        "download.directory_upgrade": True
    }
    options = webdriver.ChromeOptions()
    options.add_argument("--headless")
    options.add_argument("--no-sandbox")
    options.add_argument("--disable-extensions")
    options.add_argument("--start-maximized")
    options.add_argument("--disable-dev-shm-usage")
    options.add_argument("--ignore-certificate-errors")
    options.add_experimental_option('prefs', prefs)
    sl.create_webdriver('Chrome', options=options, executable_path=get_driver_path())
    current_driver = sl.driver
    enable_download_in_headless_chrome(current_driver, dir)
    sl.go_to(url)


def enable_download_in_headless_chrome(driver, download_dir):
    # add missing support for chrome "send_command"  to selenium webdriver
    driver.command_executor._commands["send_command"] = ("POST", '/session/$sessionId/chromium/send_command')

    params = {'cmd': 'Page.setDownloadBehavior', 'params': {'behavior': 'allow', 'downloadPath': download_dir}}
    driver.execute("send_command", params)


def kill_all_browsers():
    current_driver = sl.driver
    current_driver.close()
    current_driver.quit()


def terminate_all_browsers():
    current_driver = sl.driver
    pid = get_current_process_id(current_driver)
    print(pid)
    current_driver.close()
    current_driver.quit()
    kill_chrome_process(pid)


def get_current_process_id(driver):
    process_id = int(driver.service.process.pid)
    return process_id


def kill_chrome_process(pid):
    try:
        os.kill(pid, signal.SIGTERM)
    except OSError:
        return False
    else:
        return True
