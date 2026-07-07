from flask import Flask, render_template, request, redirect, url_for
from datetime import datetime
import socket
import os

app = Flask(__name__)

notes = []


@app.route("/")
def index():
    hostname = socket.gethostname()
    return render_template("index.html", notes=notes, hostname=hostname)


@app.route("/add", methods=["POST"])
def add_note():
    text = request.form.get("note", "").strip()

    if text:
        note = {
            "id": len(notes) + 1,
            "text": text,
            "created_at": datetime.now().strftime("%Y-%m-%d %H:%M:%S")
        }
        notes.append(note)

    return redirect(url_for("index"))


@app.route("/delete/<int:note_id>", methods=["POST"])
def delete_note(note_id):
    global notes
    notes = [note for note in notes if note["id"] != note_id]
    return redirect(url_for("index"))


@app.route("/health")
def health():
    return {
        "status": "ok",
        "service": "cloud-notes-app",
        "hostname": socket.gethostname()
    }


if __name__ == "__main__":
    port = int(os.environ.get("PORT", 5000))
    app.run(host="0.0.0.0", port=port)