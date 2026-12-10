#!/usr/bin/env python3
# download_pronunciations.py  (version 3: straight from Wikimedia Commons,
#                              waits and retries when Wikimedia says "too many requests",
#                              and skips words that are already downloaded, so you can run it again)
#
# Downloads a real human recording for every word in words.json from
# Wikimedia Commons, where Wiktionary and Lingua Libre keep their recordings.
#
# Saves them as word-<id>.mp3 (word-1.mp3 = crepuscular, word-18.mp3 = halcyon ...)
# in a "pronunciations" folder next to this script, and writes CREDITS.txt
# (the recordings are Creative Commons, so they need credit).
#
# Run in Terminal:
#   python3 download_pronunciations.py path/to/words.json

import json
import os
import urllib.error
import sys
import time
import unicodedata
import urllib.parse
import urllib.request

API = "https://commons.wikimedia.org/w/api.php"
# Wikimedia asks scripts to say who they are. Put your email here (optional, but they are friendlier to scripts with contact info)
CONTACT = ""
HEADERS = {"User-Agent": f"VocabADay/1.0 (student iOS class project; pronunciation download; {CONTACT or 'no contact'})"}

words_file = sys.argv[1] if len(sys.argv) > 1 else "words.json"
out_dir = os.path.join(os.path.dirname(os.path.abspath(__file__)), "pronunciations")
os.makedirs(out_dir, exist_ok=True)

with open(words_file, encoding="utf-8") as f:
    words = json.load(f)["words"]


def download(url):
    # "429 Too Many Requests" = Wikimedia wants us to slow down: wait, then try again (up to 6 times)
    wait = 10
    for attempt in range(6):
        try:
            request = urllib.request.Request(url, headers=HEADERS)
            with urllib.request.urlopen(request, timeout=30) as response:
                return response.read()
        except urllib.error.HTTPError as error:
            if error.code not in (429, 503) or attempt == 5:
                raise
            retry_after = error.headers.get("Retry-After") if error.headers else None
            seconds = int(retry_after) if retry_after and retry_after.isdigit() else wait
            print(f"           (too many requests, waiting {seconds} s...)")
            time.sleep(seconds)
            wait *= 2  # 10, 20, 40, 80, 160 seconds


def api(**params):
    params["format"] = "json"
    return json.loads(download(API + "?" + urllib.parse.urlencode(params)))


def without_accents(text):
    # façade -> facade, flâneur -> flaneur
    return "".join(c for c in unicodedata.normalize("NFKD", text) if not unicodedata.combining(c))


def find_recordings(word):
    # search Commons for audio files with the word in their title
    spellings = {word.lower(), without_accents(word).lower()}
    titles = []
    for spelling in spellings:
        result = api(action="query", list="search", srnamespace=6, srlimit=50,
                     srsearch=f'intitle:"{spelling}" filetype:audio')
        titles += [hit["title"] for hit in result.get("query", {}).get("search", [])]

    matches = []
    for title in dict.fromkeys(titles):  # dict.fromkeys = remove duplicates, keep order
        name = title[len("File:"):]
        base = name.rsplit(".", 1)[0].lower()  # "En-us-gloaming.ogg" -> "en-us-gloaming"
        # the file must be for exactly this word: "...-gloaming", not "...-gloamings"
        if not any(base.endswith("-" + s) for s in spellings):
            continue
        lower = name.lower()
        if lower.startswith("en-us-"):
            rank = 0  # American English, Wiktionary
        elif lower.startswith("ll-q1860 (eng)"):
            rank = 1  # English, Lingua Libre
        elif lower.startswith("en-"):
            rank = 2  # other English: en-uk-, en-au-, en-ca- ...
        else:
            continue  # not English
        matches.append((rank, title))
    return [title for rank, title in sorted(matches)]


def mp3_for(title):
    # Commons makes an mp3 copy of every audio file (iPhones can't play .ogg / .wav from Commons reliably)
    result = api(action="query", titles=title, prop="videoinfo",
                 viprop="url|extmetadata|derivatives")
    page = next(iter(result["query"]["pages"].values()))
    info = page.get("videoinfo", [{}])[0]
    mp3 = None
    if info.get("url", "").lower().endswith(".mp3"):
        mp3 = info["url"]
    for derivative in info.get("derivatives", []):
        if mp3 is None and derivative.get("type", "").startswith("audio/mpeg"):
            mp3 = derivative["src"]
    meta = info.get("extmetadata", {})
    license_name = meta.get("LicenseShortName", {}).get("value", "see source")
    artist = meta.get("Artist", {}).get("value", "")
    source = info.get("descriptionurl", "")
    return mp3, license_name, artist, source


# credits from earlier runs, so running again keeps them
credits_file = os.path.join(out_dir, "credits.json")
credits = {}
if os.path.exists(credits_file):
    with open(credits_file, encoding="utf-8") as f:
        credits = json.load(f)

found = []
missing = []

for w in words:
    name = w["word"]
    file_name = f"word-{w['id']}.mp3"
    if os.path.exists(os.path.join(out_dir, file_name)) and file_name in credits:
        found.append(name)
        print(f"  have     {w['id']:>2}  {name}")
        continue  # already downloaded in an earlier run
    saved = False
    try:
        for title in find_recordings(name)[:3]:  # try the 3 best matches
            mp3, license_name, artist, source = mp3_for(title)
            if not mp3:
                continue
            with open(os.path.join(out_dir, file_name), "wb") as f:
                f.write(download(mp3))
            credits[file_name] = (
                f"{file_name}  {name}\n"
                f"    file:    {title}\n"
                f"    license: {license_name}\n"
                f"    author:  {artist}\n"
                f"    source:  {source}\n"
            )
            with open(credits_file, "w", encoding="utf-8") as f:
                json.dump(credits, f, ensure_ascii=False, indent=1)
            found.append(name)
            print(f"  ok       {w['id']:>2}  {name}   ({title})")
            saved = True
            break
    except Exception as error:
        print(f"  error    {w['id']:>2}  {name}  ({error})")
    if not saved:
        missing.append(name)
        print(f"  missing  {w['id']:>2}  {name}")
    time.sleep(2)  # be polite to Wikimedia: one word every 2 seconds

with open(os.path.join(out_dir, "CREDITS.txt"), "w", encoding="utf-8") as f:
    f.write("Pronunciation recordings from Wikimedia Commons (Wiktionary and Lingua Libre).\n")
    f.write("Each recording keeps its own Creative Commons license, listed below.\n")
    f.write("Author names may contain HTML from Commons.\n\n")
    f.write("\n".join(credits[k] for k in sorted(credits, key=lambda k: int(k[5:-4]))))  # word-1, word-2, ...
    if missing:
        f.write("\nNo human recording (the app uses Apple's voice instead):\n")
        f.write("\n".join(f"    {m}" for m in missing) + "\n")

print(f"\n{len(found)} downloaded, {len(missing)} missing")
if missing:
    print("missing: " + ", ".join(missing))
print(f"files are in: {out_dir}")
