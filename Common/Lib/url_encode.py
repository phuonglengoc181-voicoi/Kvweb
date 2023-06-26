import urllib.parse
import urllib

def url_Decode(str):
    x = urllib.parse.unquote_plus(str)
    return x

def url_Encode(str):
    x = urllib.parse.quote_plus(str)
    return x