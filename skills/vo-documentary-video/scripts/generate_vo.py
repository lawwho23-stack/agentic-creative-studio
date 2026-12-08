#!/usr/bin/env python3
"""
Generate Myanmar + English voiceover MP3 using ElevenLabs Voice Clone (default: eleven_v4).
Reads ELEVENLABS_API_KEY, ELEVENLABS_VOICE_ID, and ELEVENLABS_MODEL_ID from workspace .env or env vars.
Zero third-party Python dependencies (stdlib only).

Usage:
  python3 .agents/skills/vo-documentary-video/scripts/generate_vo.py \
    --text-file script.txt --output assets/voiceover.mp3
  python3 .agents/skills/vo-documentary-video/scripts/generate_vo.py \
    --text "Coding Agent ကို ဒီလိုသုံးပါ..." --output assets/voiceover.mp3
"""

import argparse
import json
import os
import sys
import urllib.error
import urllib.request
from pathlib import Path


def load_dotenv(env_path: Path) -> None:
    if not env_path.exists():
        return
    for raw_line in env_path.read_text(encoding="utf-8").splitlines():
        line = raw_line.strip()
        if not line or line.startswith("#") or "=" not in line:
            continue
        key, val = line.split("=", 1)
        key = key.strip()
        val = val.strip().strip('"').strip("'")
        if key and key not in os.environ:
            os.environ[key] = val


def main() -> int:
    parser = argparse.ArgumentParser(description="Generate ElevenLabs v4 voiceover MP3.")
    group = parser.add_mutually_exclusive_group(required=True)
    group.add_argument("--text", help="Inline text to synthesize")
    group.add_argument("--text-file", help="Path to UTF-8 text file to synthesize")
    parser.add_argument("--output", "-o", required=True, help="Output MP3 file path")
    parser.add_argument("--voice-id", help="Override ELEVENLABS_VOICE_ID")
    parser.add_argument("--model-id", help="Override ELEVENLABS_MODEL_ID (default: eleven_v4)")
    parser.add_argument("--stability", type=float, default=0.35, help="Voice stability (0.0-1.0; lower = more expressive/human)")
    parser.add_argument("--similarity", type=float, default=0.80, help="Similarity boost (0.0-1.0)")
    parser.add_argument("--style", type=float, default=0.35, help="Style exaggeration (0.0-1.0; higher = warmer/more emotional)")
    parser.add_argument("--output-format", default="mp3_44100_128", help="ElevenLabs output_format")
    args = parser.parse_args()

    # Load .env from repo root (4 levels up from scripts/generate_vo.py) or cwd
    repo_root = Path(__file__).resolve().parents[4]
    load_dotenv(repo_root / ".env")
    load_dotenv(Path.cwd() / ".env")

    api_key = os.environ.get("ELEVENLABS_API_KEY", "").strip()
    voice_id = (args.voice_id or os.environ.get("ELEVENLABS_VOICE_ID", "")).strip()
    model_id = (args.model_id or os.environ.get("ELEVENLABS_MODEL_ID", "eleven_v4")).strip()

    if not api_key or api_key == "your_elevenlabs_api_key_here":
        print("Error: ELEVENLABS_API_KEY is missing. Add it to Creative_Studio/.env", file=sys.stderr)
        return 1
    if not voice_id or voice_id == "your_cloned_voice_id_here":
        print("Error: ELEVENLABS_VOICE_ID is missing. Add it to Creative_Studio/.env or pass --voice-id", file=sys.stderr)
        return 1

    text = args.text if args.text is not None else Path(args.text_file).read_text(encoding="utf-8").strip()
    if not text:
        print("Error: Input text is empty.", file=sys.stderr)
        return 1

    url = f"https://api.elevenlabs.io/v1/text-to-speech/{voice_id}?output_format={args.output_format}"
    payload = {
        "text": text,
        "model_id": model_id,
        "voice_settings": {
            "stability": args.stability,
            "similarity_boost": args.similarity,
            "style": args.style,
            "use_speaker_boost": True,
        },
    }

    req = urllib.request.Request(
        url,
        data=json.dumps(payload).encode("utf-8"),
        headers={
            "xi-api-key": api_key,
            "Content-Type": "application/json",
            "Accept": "audio/mpeg",
        },
        method="POST",
    )

    print(f"Generating voiceover via ElevenLabs ({model_id})...")
    try:
        with urllib.request.urlopen(req, timeout=180) as resp:
            audio_bytes = resp.read()
    except urllib.error.HTTPError as e:
        err_body = e.read().decode("utf-8", errors="replace")
        print(f"ElevenLabs API error ({e.code}): {err_body}", file=sys.stderr)
        return 1

    out_path = Path(args.output)
    out_path.parent.mkdir(parents=True, exist_ok=True)
    out_path.write_bytes(audio_bytes)
    print(f"Saved voiceover ({len(audio_bytes) / 1024:.1f} KB) -> {out_path}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
