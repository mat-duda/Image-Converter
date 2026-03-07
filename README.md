# 🖼️ Image-Converter (The Image Lobby Suite)

A **Zenity-based graphical suite** for managing, resizing, converting, and watermarking **image batches** on Linux.

This tool provides a **simple GUI wrapper around ImageMagick**, allowing you to maintain a persistent **"image lobby"** across sessions so you can easily resume your workflow.

---

## ✨ Features

- 💾 **Session Persistence**  
  Your list of images is saved to `config.txt`, allowing you to continue where you left off.

- 🗂 **Batch Image Lobby**  
  Manage a working list of images before processing.

- 📏 **Batch Resizing**  
  Resize images to **exact pixel dimensions**.

- 🔄 **Format Conversion**  
  Convert **JPEG → PNG** quickly.

- 🏷 **Watermarking**  
  Add **text or image overlays** to the bottom-right corner of images.

- 🖥 **GUI Driven**  
  Powered by **Zenity dialogs**, so no complex command-line flags are needed.

---

## 🖼 Example Workflow

1. Launch the suite
2. Add images to your **lobby**
3. Choose an operation:
   - Convert
   - Resize
   - Watermark
4. Process your batch

The lobby persists even if you close the program.

---

## 📦 Prerequisites

Make sure the following packages are installed:

- **Zenity** – for graphical dialogs  
- **ImageMagick** – for image processing (`convert` command)

### Install on Ubuntu / Debian

```bash
sudo apt update
sudo apt install zenity imagemagick
```

---

## 📂 Suite Components

| Script | Description |
|------|-------------|
| `main.sh` | Entry point. Handles the GUI menu and manages `config.txt`. |
| `add.sh` | Opens a file picker to add `*.jpg` images to the lobby. |
| `convert.sh` | Batch converts selected JPEG images to PNG format. |
| `resize.sh` | Resizes images to user-defined **width × height**. |
| `watermark.sh` | Applies **text or image watermarks** to the bottom-right corner. |

---

## 🚀 Usage

### 1️⃣ Give scripts execution permissions

```bash
chmod +x *.sh
```

### 2️⃣ Run the main program

```bash
./main.sh
```

---

## ⚙️ Command Options

| Option | Description |
|------|-------------|
| `-h` | Show help message |
| `-v` | Display version |

Example:

```bash
./main.sh -h
```

---

## 📁 Project Structure

```
image-converter/
│
├── main.sh
├── add.sh
├── convert.sh
├── resize.sh
├── watermark.sh
├── config.txt
└── README.md
```

---

## 🧰 Built With

- **Bash**
- **Zenity**
- **ImageMagick**

---
