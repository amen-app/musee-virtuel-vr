#!/usr/bin/env bash
# Télécharge les photos et sons libres de droits depuis Wikimedia Commons (voir CREDITS.md).
set -euo pipefail
cd "$(dirname "$0")/.."
mkdir -p assets/img assets/snd
UA="musee-virtuel-vr/1.0 (prototype educatif; github.com/amen-app/musee-virtuel-vr)"
get(){ if [ -s "$1" ]; then echo "garde $1"; return; fi; curl -fsSL --retry 6 --retry-all-errors --retry-delay 8 -A "$UA" -o "$1" "$2"; echo "ok $1"; sleep 2; }
C=https://upload.wikimedia.org/wikipedia/commons
get assets/img/lumumba-1960.jpg   "$C/thumb/a/ae/Anefo_910-9740_De_Congolese.jpg/1280px-Anefo_910-9740_De_Congolese.jpg"
get assets/img/signature-30-juin-1960.jpg "$C/5/5e/Patrice_Lumumba_signs_the_document_granting_independence_to_the_Congo_next_to_Belgian_Prime_Minister_Gaston_Eyskens.jpg"
get assets/img/kasavubu-30-juin-1960.jpg  "$C/6/6e/Congopresse_4.jpg"
get assets/img/gouvernement-1960.jpg      "$C/b/b9/First_Congolese_government.jpg"
get assets/img/lumumba-1958.jpg           "$C/5/5b/Patrice_Lumumba_in_1958.jpg"
get assets/img/lumumba-foule-1960.jpg     "$C/5/52/Lumumba_waves_to_supporters.jpg"
T=$C/transcoded
get assets/snd/applaudissements-concert.mp3 "$T/3/32/Sound_Effects_-_Applause_after_a_concert.ogg/Sound_Effects_-_Applause_after_a_concert.ogg.mp3"
get assets/snd/applaudissements.mp3         "$T/5/5b/Applause_i.ogg/Applause_i.ogg.mp3"
get assets/snd/acclamations.mp3             "$T/a/a8/Clapping_hurray.ogg/Clapping_hurray.ogg.mp3"
get assets/snd/foule.mp3                    "$T/1/15/Festival_concert_people_crowd.ogg/Festival_concert_people_crowd.ogg.mp3"
get assets/snd/riviere.mp3                  "$T/5/54/433589_jackthemurray_stream-river-water-up-close.wav/433589_jackthemurray_stream-river-water-up-close.wav.mp3"
get assets/snd/aube-oiseaux.mp3             "$T/d/d7/Royal_Natal_National_Park_dawn_chorus_%28W1CDR0001146_BD3%29.ogg/Royal_Natal_National_Park_dawn_chorus_%28W1CDR0001146_BD3%29.ogg.mp3"
