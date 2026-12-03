#!/usr/bin/env bash
# Actualités filmées Universal Newsreel (domaine public / CC0) de 1960, depuis Wikimedia Commons.
# Produit des MP4 muets (le musée joue ses propres sons) + une planche d'aperçu (1 image / 3 s).
set -u
UA="MuseeVirtuelVR/1.0 (projet educatif)"
mkdir -p assets/video/archives apercu src
get(){ # $1 nom court, $2 fichier Commons
  [ -s "assets/video/archives/$1.mp4" ] && { echo "garde $1"; return; }
  curl -fsSL --retry 6 --retry-all-errors --retry-delay 8 -A "$UA" -o "src/$1" \
    "https://commons.wikimedia.org/wiki/Special:FilePath/$(python3 -c 'import sys,urllib.parse;print(urllib.parse.quote(sys.argv[1]))' "$2")" || { echo "ECHEC $1"; return; }
  ffmpeg -loglevel error -y -i "src/$1" -an -vf "scale=480:-2" -c:v libx264 -profile:v baseline -pix_fmt yuv420p -crf 25 -movflags +faststart "assets/video/archives/$1.mp4"
  ffmpeg -loglevel error -y -i "src/$1" -vf "fps=1/3,scale=240:-2,drawtext=fontfile=/usr/share/fonts/truetype/dejavu/DejaVuSans.ttf:text='%{pts\:hms}':x=4:y=4:fontsize=14:fontcolor=yellow:box=1:boxcolor=black,tile=6x10" -frames:v 1 "apercu/$1.jpg"
  echo "ok $1"; sleep 2
}
get crise "1960-07-11 Whites Flee.ogg"
get evenements "1960-08-04 march of events in congo crisis.ogg"
get arrestation "1960-12-05 Lumumba Seized.ogg"
get leopoldville "Satchmo Swings In Congo.ogg"
rm -rf src
