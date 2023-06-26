import datetime
import hmac
import time
import hashlib

def get_timestamp():
    timestamp = int(time.time())
    return timestamp

def convert_date_string_to_timestamp(date_string):
    date = datetime.datetime.strptime(date_string, "%d.%m.%Y")
    timestamp = date.timestamp()
    timestamp=int(timestamp)
    return timestamp

def get_milli_timestamp():
    return round(time.time() * 1000)


def get_signature(endpoint, path, request_data, partner_key):
    base_string = endpoint + path + "|" + request_data
    key_bytes = bytes(partner_key, 'latin-1')
    data_bytes = bytes(base_string, 'latin-1')
    sign = hmac.new(key_bytes, data_bytes, hashlib.sha256).hexdigest()
    return sign


def get_signature_shopee(path, partner_id, partner_key, times, access_token, shop_id):
    # times = int(time.time())
    partner_key = bytes(partner_key, 'latin-1')
    tmp_base_string = "%s%s%s%s%s" % (partner_id, path, times, access_token, shop_id)
    # base_string = tmp_base_string.encode()
    base_string = bytes(tmp_base_string, 'latin-1')
    sign = hmac.new(partner_key, base_string, hashlib.sha256).hexdigest()
    return sign


def get_signature_lazada(path, params, secret_key):
    base_string = path + params.replace("=", "").replace("&", "")
    key_bytes = bytes(secret_key, 'latin-1')
    data_bytes = bytes(base_string, 'latin-1')
    sign = hmac.new(key_bytes, data_bytes, hashlib.sha256).hexdigest().upper()
    return sign


def get_signature_tiktok(query, app_secret):
    base_string = query.replace("&", "").replace("?", "").replace("=", "")
    base_string = app_secret+base_string+app_secret
    key_bytes = bytes(app_secret, 'latin-1')
    data_bytes = bytes(base_string, 'latin-1')
    sign = hmac.new(key_bytes, data_bytes, hashlib.sha256).hexdigest()
    return sign
