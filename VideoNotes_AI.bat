@title Video Notes AI & cd /d "%~dp0" & (if not exist "%LOCALAPPDATA%\VideoNotesAI\env\Scripts\python.exe" python -m venv "%LOCALAPPDATA%\VideoNotesAI\env") & "%LOCALAPPDATA%\VideoNotesAI\env\Scripts\python.exe" -u -x "%~f0" || pause & exit /b
import os, re, shutil, subprocess, sys, time, traceback
from importlib.util import find_spec
from pathlib import Path

VIDEO, DATA = Path.cwd() / "video", Path.cwd() / "data"
EXTS = {".mp4", ".mkv", ".mov", ".avi", ".webm", ".m4v"}
os.environ["HF_HUB_DISABLE_SYMLINKS_WARNING"] = "1"
pipe = None

def install():
    needed = {"gdown": "gdown", "yt_dlp": "yt-dlp", "faster_whisper": "faster-whisper"}
    missing = [pkg for mod, pkg in needed.items() if not find_spec(mod)]
    if missing:
        print("Installing tools (first time only)...")
        subprocess.check_call([sys.executable, "-m", "pip", "install"] + missing)

def videos(folder):
    return sorted(p for p in folder.iterdir() if p.is_file() and p.suffix.lower() in EXTS)

def add_one(item):
    if item.lower().startswith(("http://", "https://")):
        if "drive.google.com" in item:
            import gdown
            if "/folders/" in item:
                got = gdown.download_folder(url=item, output=str(VIDEO), resume=True)
            else:
                m = re.search(r"/d/([\w-]+)|[?&]id=([\w-]+)", item)
                if not m:
                    raise ValueError("not a Drive file or folder link")
                got = [gdown.download(id=m.group(1) or m.group(2),
                                      output=str(VIDEO) + os.sep, resume=True)]
            if not got or not all(got):
                raise RuntimeError("download failed, is it shared as 'Anyone with the link'?")
        else:
            import yt_dlp
            opts = {"format": "best[ext=mp4]/best",
                    "outtmpl": str(VIDEO / "%(title).80s.%(ext)s")}
            with yt_dlp.YoutubeDL(opts) as ydl:
                ydl.download([item])
        return
    path = Path(item)
    if not path.exists():
        raise FileNotFoundError("path not found")
    for p in (videos(path) if path.is_dir() else [path]):
        if p.suffix.lower() in EXTS and not (VIDEO / p.name).exists():
            print("  copying", p.name)
            shutil.copy2(p, VIDEO / p.name)

def add():
    print("Paste a link or path. Press Enter on an empty line to go back.")
    while True:
        item = input("video> ").strip().strip('"')
        if not item:
            return
        try:
            add_one(item)
            print(f"  ok, {len(videos(VIDEO))} video(s) in the video folder")
        except Exception as e:
            print("  could not add:", e)

def load_model():
    global pipe
    if pipe is None:
        print("Getting the speech model (first time only downloads it)...")
        from huggingface_hub import snapshot_download
        path = snapshot_download("Systran/faster-whisper-base")
        from faster_whisper import WhisperModel, BatchedInferencePipeline
        model = WhisperModel(path, device="cpu", compute_type="int8",
                             cpu_threads=max(4, (os.cpu_count() or 4) // 2))
        pipe = BatchedInferencePipeline(model=model)
    return pipe

def convert_all():
    files = videos(VIDEO)
    if not files:
        print("No videos. Put them in the 'video' folder or choose 1.")
        return
    DATA.mkdir(exist_ok=True)
    for n, video in enumerate(files, 1):
        out = DATA / (video.stem.strip(" .") + ".txt")
        print(f"\n=== {n}/{len(files)}: {video.name}")
        if out.exists():
            print("  already done")
            continue
        try:
            model, start = load_model(), time.time()
            print("  converting...")
            segments, info = model.transcribe(str(video), batch_size=8, beam_size=1)
            if info.language != "en":
                segments, info = model.transcribe(str(video), batch_size=8, beam_size=1,
                                                  task="translate")
            part = out.with_suffix(".part")
            with open(part, "w", encoding="utf-8") as f:
                f.write(f"VIDEO: {video.name}\n\n")
                for s in segments:
                    m, sec = divmod(int(s.start), 60)
                    f.write(f"[{m:02d}:{sec:02d}] {s.text.strip()}\n")
                    percent = min(100, int(100 * s.end / info.duration))
                    mins = int((time.time() - start) // 60)
                    print(f"  {percent}% done, {mins} min used   ", end="\r")
            part.replace(out)
            print(f"\n  saved data\\{out.name}")
        except Exception as e:
            print("  FAILED:", e)
    print("\nFinished. Your text files are in the 'data' folder.")

def main():
    VIDEO.mkdir(exist_ok=True)
    install()
    while True:
        try:
            print("\n===== VIDEO NOTES AI =====\n1. Add video (link or path)\n2. Convert all\n3. Exit")
            choice = input("Enter number: ").strip()
            if choice == "3":
                return
            if choice == "1":
                add()
            elif choice == "2":
                convert_all()
            else:
                print("Type 1, 2 or 3.")
        except (KeyboardInterrupt, EOFError):
            print("\nStopped. Choose 3 to close.")
        except Exception:
            traceback.print_exc()

main()
