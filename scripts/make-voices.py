"""Génère les voix du narrateur (gratuit) à partir de assets/voix/TEXTES.md.
Voix de synthèse neuronale Microsoft (via edge-tts), pour le prototype seulement.
Ne remplace pas un fichier déjà présent (une vraie voix enregistrée reste prioritaire)."""
import asyncio, os, re, edge_tts
VOICE = os.environ.get("VOIX", "fr-FR-HenriNeural")
HERE = os.path.join(os.path.dirname(__file__), "..", "assets", "voix")
rows = re.findall(r"^\| (\w+)\.mp3 \| ([\w-]+) \| (.+?) \|$", open(os.path.join(HERE, "TEXTES.md"), encoding="utf-8").read(), re.M)
async def main():
    for name, voice, text in rows:
        out = os.path.join(HERE, name + ".mp3")
        if os.path.exists(out):
            print("garde", name); continue
        rate = "-12%" if name.startswith(("discours", "e_lettre")) else "-8%"
        pitch = "-6Hz" if voice == VOICE else "+0Hz"
        try:
            await edge_tts.Communicate(text, voice, rate=rate, pitch=pitch).save(out)
        except Exception as ex:  # voix indisponible : voix de secours
            print("secours", name, ex)
            await edge_tts.Communicate(text, "fr-CH-FabriceNeural", rate=rate, pitch=pitch).save(out)
        print("ok", name, os.path.getsize(out))
asyncio.run(main())
