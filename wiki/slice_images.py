import os
from PIL import Image

HERE = os.path.dirname(os.path.abspath(__file__))
MOD = os.path.dirname(HERE)
A1X = os.path.join(MOD, 'assets', '1x')
OUT = os.path.join(HERE, 'images')
os.makedirs(OUT, exist_ok=True)

W, H = 71, 95
MODNAME = "It's Greek To Me"

# atlas -> [(cell index, output file stem)]
JOBS = [
    ('igtm_jokers.png', [
        (0, 'Zeus'), (1, 'Hera'), (2, 'Poseidon'), (3, 'Demeter'),
        (4, 'Apollo'), (5, 'Artemis'), (6, 'Ares'), (7, 'Aphrodite'),
        (8, 'Hephaestus'), (9, 'Hermes'), (10, 'Hades'), (11, 'Dionysus'),
        (12, 'Hestia'), (13, 'Chaos'),
    ]),
    ('igtm_consumables.png', [
        (0, 'Gaia Planet'), (1, 'Charon Tarot'),
        (2, 'Mount Olympus Tarot'), (3, 'Ouranos Planet'),
    ]),
    ('igtm_enhancements.png', [
        (0, 'Holy'), (1, 'Undead'),
    ]),
    ('igtm_decks.png', [
        (0, 'The Gods Deck'),
    ]),
]

made = []
for atlas, cells in JOBS:
    src = Image.open(os.path.join(A1X, atlas)).convert('RGBA')
    for idx, stem in cells:
        x = idx * W
        cell = src.crop((x, 0, x + W, H))
        # verify the cell is not empty
        if not cell.getbbox():
            print('WARNING: empty cell', atlas, idx, stem)
        name = '%s (%s).png' % (stem, MODNAME)
        cell.save(os.path.join(OUT, name))
        made.append((name, cell.size))

# mod icon -> "It's Greek To Me Icon.png"
icon = Image.open(os.path.join(A1X, 'modicon.png')).convert('RGBA')
icon_name = '%s Icon.png' % MODNAME
icon.save(os.path.join(OUT, icon_name))
made.append((icon_name, icon.size))

for n, s in made:
    print('%-42s %s' % (n, s))
print('total', len(made))
