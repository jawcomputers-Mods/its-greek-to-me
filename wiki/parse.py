import sys, json, urllib.request, urllib.parse, html, re

def parse(text, title):
    data = urllib.parse.urlencode({
        'action':'parse','text':text,'title':title,
        'contentmodel':'wikitext','format':'json','prop':'text'
    }).encode()
    req = urllib.request.Request('https://balatromods.miraheze.org/w/api.php', data=data,
                                 headers={'User-Agent':'wiki-page-check/1.0'})
    with urllib.request.urlopen(req) as r:
        d = json.load(r)
    return d['parse']['text']['*']

if __name__ == '__main__':
    path, title = sys.argv[1], sys.argv[2]
    t = html.unescape(parse(open(path, encoding='utf-8').read(), title))
    errs = re.findall(r'data-error="([^"]+)"', t)
    print('ERRORS:', errs)
    cats = re.findall(r'<a href="/wiki/Category:([^"?]+)', t)
    print('CATS:', sorted(set(urllib.parse.unquote(c) for c in cats)))
    print('REDLINKS:', sorted(set(re.findall(r'title="([^"]+?) \(page does not exist\)"', t))))
