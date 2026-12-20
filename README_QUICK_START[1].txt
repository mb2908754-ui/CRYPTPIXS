CRYPTPIX - IMAGE STEGANOGRAPHY WEBSITE
======================================

RUN ON WINDOWS (EASY METHOD)
1. Install Python 3.10 or newer: https://www.python.org/downloads/
   During setup, enable "Add Python to PATH".
2. Extract this ZIP file to a folder.
3. Double-click START_WEBSITE.bat.
4. Wait while it installs the required packages.
5. Your browser opens the website at:
   http://127.0.0.1:5000
6. Keep the black command window open while using the website.
7. To stop the website, close that command window.

FEATURES
- Hide a file inside a PNG or BMP cover image.
- Supports documents, text, images, audio, video and other file types,
  subject to the cover image's capacity and configured upload limit.
- Password-based AES-256-GCM encryption.
- Extract the original file using the same password.
- Responsive neon interface.
- Optional MySQL activity logging.

IMPORTANT
- The address http://127.0.0.1:5000 works on the computer running the app.
  It is NOT a public internet URL.
- A public URL requires deployment to a hosting service/server. This project
  uses a Python Flask backend, so it needs a Python-capable host. Do not upload
  private files or passwords to an untrusted hosting provider.
- Use PNG/BMP images. JPEG compression, resizing, cropping or editing the
  encoded image can destroy hidden data.
- File capacity depends on image pixel dimensions. Not every file will fit
  inside every image.
- MySQL is optional. Core encode/decode works without MySQL.

MANUAL START
Open Command Prompt in this folder and run:
  py -m venv venv
  venv\Scripts\activate
  pip install -r requirements.txt
  copy .env.example .env
  python app.py
Then open http://127.0.0.1:5000
