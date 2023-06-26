import locale


def format_price(num):
    num_format = "{:,}".format(num)
    return num_format


def format_vnd_price(number):
    s = '%s' % number
    groups = []
    while s and s[-1].isdigit():
        groups.append(s[-3:])
        s = s[:-3]
    return s + ','.join(reversed(groups))

def round_number(number,ndigits):
    #ndigits số đằng sau dấu phẩy, điền nhỏ hơn 3f
    number = float(number)
    ndigits= int(ndigits)
    new_num=float("{: .3f}".format(number))
    new_num = round(new_num,ndigits)
    return new_num
