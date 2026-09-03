import configparser
import json
import re
import urllib.error
import urllib.parse
import urllib.request
from pathlib import Path


ROOT = Path(__file__).resolve().parent
CONFIG_FILE = ROOT / "config.ini"
STATE_FILE = ROOT / "sync_state.json"
OUTPUT_FILE = ROOT / "炭炭导入词表.txt"


def load_config():
    config = configparser.ConfigParser()
    config.read(CONFIG_FILE, encoding="utf-8")
    return config["eudic"]["api_key"].strip(), config["eudic"].get("category_id", "0").strip()


def fetch_words(api_key, category_id):
    url = f"https://api.frdic.com/api/open/v1/studylist/words/{category_id}?" + urllib.parse.urlencode({"language": "en"})
    request = urllib.request.Request(
        url,
        headers={"Authorization": api_key, "Accept": "application/json"},
    )
    with urllib.request.urlopen(request, timeout=30) as response:
        return json.load(response).get("data", [])


def normalize(items):
    words = []
    seen = set()
    for item in items:
        word = item.get("word", "").strip().lower()
        if re.fullmatch(r"[a-z]+(?:[-'][a-z]+)*", word) and word not in seen:
            seen.add(word)
            words.append(word)
    return words


def load_previous_words():
    if not STATE_FILE.exists():
        return set()
    return set(json.loads(STATE_FILE.read_text(encoding="utf-8")).get("words", []))


def save(words):
    OUTPUT_FILE.write_text("\n".join(words) + "\n", encoding="utf-8")
    STATE_FILE.write_text(
        json.dumps({"words": words}, ensure_ascii=False, indent=2),
        encoding="utf-8",
    )


def main():
    try:
        api_key, category_id = load_config()
        if not api_key or api_key == "请粘贴你的欧路API密钥":
            raise ValueError("请先在 config.ini 中填写 api_key")

        previous = load_previous_words()
        words = normalize(fetch_words(api_key, category_id))[:10000]
        save(words)

        print(f"同步完成：共 {len(words)} 个单词，本次新增 {len(set(words) - previous)} 个。")
        print(f"导入文件：{OUTPUT_FILE}")
        if len(words) < 15:
            print("注意：炭炭要求至少 15 个单词，当前暂时无法导入。")
    except urllib.error.HTTPError as error:
        print(f"请求失败：HTTP {error.code}。请检查 API 密钥和词本 ID。")
    except Exception as error:
        print(f"运行失败：{error}")


if __name__ == "__main__":
    main()
