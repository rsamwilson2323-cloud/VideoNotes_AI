# 🎬 Video Notes AI

**Convert Videos into Organized Text Notes with AI-Powered Speech Recognition!**

Video Notes AI is a lightweight Python-based tool that automatically converts video content into readable text notes with timestamps. It uses Faster-Whisper AI to extract speech, transcribe English audio, and translate non-English speech into English.

## ✨ Features

- 🎥 **Multiple Video Formats** – Supports MP4, MKV, MOV, AVI, WEBM and M4V.
- 🔗 **Video URL Support** – Download videos using supported URLs through yt-dlp.
- ☁️ **Google Drive Integration** – Import individual videos or entire Drive folders.
- 📂 **Local Video Import** – Add videos using file paths or folders.
- 🤖 **AI Speech Recognition** – Powered by Faster-Whisper Base.
- 🌍 **Automatic Translation** – Translates non-English speech into English.
- ⏱️ **Timestamped Notes** – Every extracted sentence includes its timestamp.
- ⚡ **Batch Processing** – Convert multiple videos automatically.
- 💾 **Automatic Saving** – Saves generated notes as individual TXT files.
- 🔄 **Skip Completed Videos** – Avoids processing videos that already have output files.

## 🛠️ Technologies Used

- Python
- Faster-Whisper
- Whisper AI
- Hugging Face
- yt-dlp
- gdown

## 📋 Requirements

- Windows 10 / 11
- Python installed and available in PATH
- Internet connection for initial dependency and AI model downloads
- Sufficient storage for videos and AI model files

## 🚀 Installation & Usage

**1. Download or Clone the Repository**

```bash
git clone https://github.com/YOUR_USERNAME/VideoNotes-AI.git
cd VideoNotes-AI
```

**2. Run the Application**

Double-click:

```text
VideoNotes_AI.bat
```

The application automatically creates its Python virtual environment and installs the required dependencies on the first launch.

**3. Add Videos**

Choose option `1` and provide:

- Local video file path
- Local folder path
- Google Drive video link
- Google Drive folder link
- Supported video URL

**4. Generate Notes**

Choose option `2` to process all available videos.

**5. Access Your Notes**

Generated text files will be available inside the `data` folder.

## 📁 Project Structure

```text
VideoNotes-AI/
│
├── VideoNotes_AI.bat
│
├── video/
│   └── Your_Videos.mp4
│
├── data/
│   └── Your_Video.txt
│
└── README.md
```

## 📝 Output Example

```text
VIDEO: Introduction_to_AI.mp4

[00:05] Artificial intelligence is transforming
the modern technological world.

[00:12] Machine learning enables computers
to learn from data.
```

## ⚙️ AI Model

**Model:** Faster-Whisper Base

**Repository:** Systran/faster-whisper-base

- Runs using CPU.
- Uses INT8 computation.
- Supports automatic speech-language detection.
- Translates non-English audio into English.

## 🎯 Use Cases

- 📚 Convert educational lectures into study notes.
- 🎓 Generate notes from online classes.
- 💻 Extract information from technical tutorials.
- 📖 Create timestamped video transcripts.
- 🧠 Save important information from long videos.
- 🔍 Quickly review video content without watching it again.

## 🔮 Future Enhancements

- AI-generated summaries.
- Automatic PDF export.
- Key points and important topic extraction.
- Multiple language output options.
- Searchable video notes.
- GUI-based application.
- Export to DOCX and Markdown.

## 👨‍💻 Developer

**Sam Wilson**  
AI Innovator & Software Developer

GitHub: https://github.com/rsamwilson2323-cloud

LinkedIn: https://www.linkedin.com/in/sam-wilson-14b554385/

---

⭐ **If you find Video Notes AI useful, don't forget to star this repository!**

*Turning videos into knowledge, one transcript at a time.* 🚀
