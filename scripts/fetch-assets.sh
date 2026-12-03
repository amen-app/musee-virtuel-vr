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
# --- Scènes 1, 2, 3, 5, 6 et épilogue ---
TH=$C/thumb
get assets/img/enfants-mission.jpg   "$TH/4/4e/Congo_Balolo_Mission_missionary_and_village_boys%2C_Congo%2C_ca._1900-1910_%28IMP-CSCNWW33-OS11-63%29.jpg/1280px-Congo_Balolo_Mission_missionary_and_village_boys%2C_Congo%2C_ca._1900-1910_%28IMP-CSCNWW33-OS11-63%29.jpg"
get assets/img/classe-mission.jpg    "$TH/a/a5/Children_sitting_in_a_classroom%2C_Congo%2C_ca.1914_%28IMP-YDS-RG101-035-0000-0153%29.jpg/1280px-Children_sitting_in_a_classroom%2C_Congo%2C_ca.1914_%28IMP-YDS-RG101-035-0000-0153%29.jpg"
get assets/img/ecole-kisantu.jpg     "$C/b/b4/School_in_Kisantu%2C_Belgian_Congo.jpg"
get assets/img/stanleyville.jpg      "$TH/4/4e/Stanleyville_Compagnie_Maritime_Belge_du_Congo%2C_asset_O2S7tDVRFUFRSUc5OHUqLaJI.jpg/1280px-Stanleyville_Compagnie_Maritime_Belge_du_Congo%2C_asset_O2S7tDVRFUFRSUc5OHUqLaJI.jpg"
get assets/img/nkrumah-1958.jpg      "$C/7/72/A_Portrait_of_Dr._Nkrumah.jpg"
get assets/img/table-ronde-1960.jpg  "$TH/1/18/De_Ronde_Tafel_Conferentie_te_Brussel%2C_Bestanddeelnr_910-9788.jpg/1280px-De_Ronde_Tafel_Conferentie_te_Brussel%2C_Bestanddeelnr_910-9788.jpg"
get assets/img/ileo-1960.jpg         "$C/1/16/Joseph_Il%C3%A9o%2C_1960.jpg"
get assets/img/soldats-1960.jpg      "$C/1/1b/Congolese_troops_occupy_the_streets.jpg"
get assets/img/leopoldville-1960.jpg "$C/8/82/Smoldering_wreckage_in_L%C3%A9opoldville.jpg"
get assets/img/tshombe-1960.jpg      "$C/b/b7/Mo%C3%AFse_Tshombe_at_the_Belgo-Congolese_Round_Table_Conference.jpg"
get assets/img/mobutu-1960.png       "$C/1/18/Joseph-D%C3%A9sir%C3%A9_Mobutu_at_press_conference_on_September_14%2C_1960_asserting_control_over_DRC_goverment.png"
get assets/img/lumumba-arrete-1960.jpg "$C/5/52/Lumumba_arrested.jpg"
get assets/img/pauline-1961.jpg      "$C/5/53/Pauline_Opango_Lumumba_mourning_spouse_in_February_14_L%C3%A9opoldville_march.jpg"
get assets/img/lumumba-officiel.jpg  "$C/d/d5/Patrice_Lumumba_official_portrait.jpg"
get assets/snd/coq.mp3               "$T/0/0d/Medium_rooster_crowing.ogg/Medium_rooster_crowing.ogg.mp3"
get assets/snd/machine-a-ecrire.mp3  "$T/2/25/WWS_Typewriter.ogg/WWS_Typewriter.ogg.mp3"
get assets/snd/telephone.mp3         "$T/6/6e/WWS_AutomatictelephoneIskraEta80ringing.ogg/WWS_AutomatictelephoneIskraEta80ringing.ogg.mp3"
get assets/snd/avion.mp3             "$T/6/63/Propeller_plane_and_birds_singing.ogg/Propeller_plane_and_birds_singing.ogg.mp3"
get assets/snd/orage.mp3             "$T/a/ab/Rhumphries_-_rbh-thunder-storm.ogg/Rhumphries_-_rbh-thunder-storm.ogg.mp3"
get assets/snd/nuit.mp3              "$T/f/fe/Nature_sounds_ambience_in_a_Dordogne_pond.ogg/Nature_sounds_ambience_in_a_Dordogne_pond.ogg.mp3"
