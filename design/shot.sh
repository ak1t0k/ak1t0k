#!/bin/bash
# 各章をライト/ダークで撮って、透明な余白を切る
D=$(dirname "$0"); cd "$D"; mkdir -p out
for s in header record projects skills; do for t in light dark; do
  google-chrome --headless=new --hide-scrollbars --force-device-scale-factor=2 --default-background-color=00000000 --window-size=880,1400 --screenshot=out/raw-$s-$t.png "file://$PWD/page.html?s=$s&t=$t" 2>/dev/null
  python3 -c "
from PIL import Image;import sys
im=Image.open('out/raw-$s-$t.png').convert('RGBA');b=im.getchannel('A').getbbox()
im=im.crop((0,0,im.width,b[3]+8));im.save('out/$s-$t.png',optimize=True);print('$s-$t',im.size)"
done; done
