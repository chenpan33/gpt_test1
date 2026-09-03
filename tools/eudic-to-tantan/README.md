# 每日英语听力生词 → 炭炭背单词

这个 Windows 工具从与“每日英语听力”同步的欧路生词本读取单词，生成炭炭 iPhone 版可导入的 UTF-8 TXT 文件。

## 首次配置

1. 安装 [Python 3](https://www.python.org/downloads/windows/)，安装时勾选 `Add Python to PATH`。
2. 登录[欧路开放平台](https://my.eudic.net/OpenAPI/Authorization)并复制 API 密钥。
3. 首次双击 `运行同步.bat`，工具会创建 `config.ini`。
4. 打开 `config.ini`，把占位文字替换成真实 API 密钥。
5. 默认读取 ID 为 `0` 的默认生词本；如生词位于其他词本，修改 `category_id`。

API 密钥仅保存在本机，`config.ini` 已被 Git 忽略，请勿发给他人。

## 每次同步

1. 双击 `运行同步.bat`。
2. 成功后得到 `炭炭导入词表.txt`。
3. 通过微信文件传输助手或 iCloud Drive 发到 iPhone。
4. 在 iPhone“文件”中长按 TXT，选择“共享” → “炭炭背单词”。

炭炭要求词表包含 15～10,000 个单词，并需要解锁“炭炭云词库”。工具会自动去重、转成小写，并过滤明显不是英文单词的内容。

## 生成文件

- `炭炭导入词表.txt`：当前完整词表，每次运行覆盖。
- `sync_state.json`：用于统计本次新增数量。
- `config.ini`：本机 API 密钥和生词本 ID，不会提交到 Git。

若提示 HTTP 401 或 403，请重新复制 API 密钥；若显示 0 个单词，请确认每日英语听力生词已同步到欧路，并检查 `category_id`。
