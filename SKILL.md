---
name: volc-tts
description: Text-to-speech using Coze API (扣子语音合成). Use when the user asks to generate speech, audio, TTS, voice, or convert text to audio. Supports 80+ voices in Chinese, English, Japanese, Spanish. Triggers on phrases like "语音合成", "生成语音", "生成音频", "text to speech", "TTS", "朗读", "读出来", "生成配音". API key stored in TOOLS.md under Coze API section.
---

# Volc TTS (Coze Text-to-Speech)

Generate speech audio via Coze API.

## API Details

- **TTS**: `POST https://api.coze.cn/v1/audio/speech`
- **Voice List**: `GET https://api.coze.cn/v1/audio/voices`
- **Auth**: `Authorization: Bearer $COZE_API_KEY`
- **Key**: Read from TOOLS.md or `COZE_API_KEY` env var

## Usage

```bash
bash scripts/tts.sh "<text>" <voice_id> [output_path]
```

### Parameters

| Param | Default | Description |
|-------|---------|-------------|
| text | (required) | Text to synthesize |
| voice_id | (none) | Required. See `scripts/list_voices.sh` or references/voices.md |
| output_path | `./tts_output.mp3` | Output audio file path |

### List Voices

```bash
bash scripts/list_voices.sh
```

### Popular Voices (Chinese)

| Name | voice_id | Style |
|------|----------|-------|
| 湾区大叔 | 7426720361732915209 | 慵懒大叔 |
| 北京小爷 | 7426720361732964361 | 北京腔 |
| 深夜播客 | 7426720361733029897 | 低沉男声 |
| 阳光青年 | 7426720361733193737 | 活泼 |
| 温柔小雅 | 7426725529589579803 | 温柔女声 |
| 甜美小源 | 7426725529589596187 | 甜美女声 |
| 知性女声 | 7468512265134899251 | 知性 |
| 解说小明 | 7426725529589645339 | 解说 |
| 磁性解说男声 | 7468512265151528987 | 磁性男声 |
| 广告解说 | 7468512265151594523 | 广告 |

See `references/voices.md` for the full list.

## Workflow

1. Determine text and desired voice style
2. Pick voice_id (use defaults or list_voices.sh)
3. Run `scripts/tts.sh` 
4. Return audio via `MEDIA:` and `[[audio_as_voice]]`
