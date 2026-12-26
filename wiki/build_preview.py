import html, io, os, re, urllib.request, urllib.parse

HERE = os.path.dirname(os.path.abspath(__file__))
MOD = os.path.dirname(HERE)  # .../It's Greek To Me

FILES = [
    ("It's Greek To Me.wikitext", "It's Greek To Me"),
    ("It's Greek To Me-Jokers.wikitext", "It's Greek To Me/Jokers"),
    ("It's Greek To Me-Planet Cards.wikitext", "It's Greek To Me/Planet Cards"),
    ("It's Greek To Me-Tarot Cards.wikitext", "It's Greek To Me/Tarot Cards"),
    ("It's Greek To Me-Card Modifiers.wikitext", "It's Greek To Me/Card Modifiers"),
    ("It's Greek To Me-Decks.wikitext", "It's Greek To Me/Decks"),
]

def parse(text, title):
    data = urllib.parse.urlencode({
        'action': 'parse', 'text': text, 'title': title,
        'contentmodel': 'wikitext', 'format': 'json', 'prop': 'text'
    }).encode()
    req = urllib.request.Request('https://balatromods.miraheze.org/w/api.php',
                                 data=data, headers={'User-Agent': 'igtm-wiki-preview/1.0'})
    with urllib.request.urlopen(req) as r:
        import json
        return json.load(r)['parse']['text']['*']

# rewrite /wiki/... links to the live wiki so the preview is clickable
BASE = 'https://balatromods.miraheze.org'
def fixlinks(t):
    t = t.replace('href="/wiki/', 'href="' + BASE + '/wiki/')
    return t

parts = []
for fname, title in FILES:
    src = open(os.path.join(HERE, fname), encoding='utf-8').read()
    body = fixlinks(parse(src, title))
    parts.append(
        '<section class="page"><div class="pagetitle">' + html.escape(title) +
        '</div><div class="mw"><div class="mw-content-ltr mw-parser-output">' +
        body + '</div></div></section>'
    )

doc = '''<!DOCTYPE html>
<html lang="en"><head><meta charset="utf-8">
<title>It's Greek To Me - wiki page preview</title>
<style>
  body{margin:0;font-family:-apple-system,Segoe UI,Roboto,Helvetica,Arial,sans-serif;
       background:#e8ecf2;color:#1a1f26;line-height:1.5}
  header{background:#101a2e;color:#f3ecdb;padding:18px 26px;border-bottom:4px solid #d4a854}
  header h1{margin:0;font-size:20px;letter-spacing:.4px}
  header p{margin:4px 0 0;font-size:13px;opacity:.75}
  main{max-width:1100px;margin:0 auto;padding:22px 16px 60px}
  .page{background:#fff;border:1px solid #c9d2df;border-radius:8px;margin:0 0 26px;
        padding:18px 24px 26px;box-shadow:0 2px 6px rgba(20,30,50,.07)}
  .pagetitle{font-size:12px;letter-spacing:1.2px;text-transform:uppercase;
             color:#5c6b80;border-bottom:1px dashed #c9d2df;padding-bottom:8px;margin-bottom:14px}
  .mw table.wikitable{border-collapse:collapse;font-size:14px}
  .mw table.wikitable td,.mw table.wikitable th{border:1px solid #c3cbd7;padding:7px 9px}
  .mw table.wikitable th{background:#eef2f7}
  .mw img{max-width:142px}
  .mw a{color:#1b5fa8}
  .ct-chips{color:#009dff}.ct-mult{color:#ff4c40}.ct-xmult{color:#ff4c40}
  .ct-cash{color:#f5b244}.ct-inactive{color:#b1b1b1}.ct-red{color:#ff4c40}
  .ct-attention{color:#ff8f00}
</style></head>
<body>
<header><h1>It's Greek To Me &mdash; Modded Balatro Wiki pages</h1>
<p>Rendered from the saved wikitext with the wiki's own templates (images show as red links until uploaded).</p></header>
<main>
''' + '\n'.join(parts) + '''
</main></body></html>'''

out = os.path.join(MOD, 'wiki', 'It\'s Greek To Me - wiki pages preview.html')
open(out, 'w', encoding='utf-8').write(doc)
print('wrote', out, len(doc), 'bytes')
