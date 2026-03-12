# BillTrace Ledger

A mobile-friendly web app for shopkeepers to scan currency note serial numbers, identify potential counterfeits (cloned notes), and log data to trace sources.

## Features

- **Currency Note Scanning** — Upload an image or enter a serial number manually
- **Clone Detection** — Flags notes scanned at different locations within a short time window
- **Verification** — Cross-checks against a known database of valid serial numbers
- **Scan History** — Full ledger of all scanned notes with timestamps and locations
- **GPS-based Tracing** — Logs location data to help trace counterfeit sources

## Setup

1. **Install Python 3.10+** — https://www.python.org/downloads/

2. **Install dependencies:**
   ```bash
   pip install -r requirements.txt
   ```

3. **Run the app:**
   ```bash
   python app.py
   ```

4. **Open in browser:** http://127.0.0.1:5000

## Project Structure

```
├── app.py              # Flask backend (API routes, clone detection logic)
├── requirements.txt    # Python dependencies
├── templates/
│   └── index.html      # Main dashboard (Jinja2 template)
└── static/
    ├── css/
    │   └── style.css   # Glassmorphism dark theme, animations
    └── js/
        └── app.js      # Frontend logic, 3D canvas, toast notifications
```

## Tech Stack

- **Backend:** Python / Flask
- **Frontend:** Vanilla HTML, CSS, JavaScript
- **Storage:** JSON file (ledger.json, auto-created)
