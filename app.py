from datetime import datetime
import json
import os
import socket
import uuid

import openstack
from flask import Flask, redirect, render_template, request, url_for


app = Flask(__name__)


def get_connection():
    """Create a connection to OpenStack using an application credential."""
    return openstack.connection.Connection(
        auth_url=os.environ["OS_AUTH_URL"],
        auth_type="v3applicationcredential",
        application_credential_id=os.environ[
            "OS_APPLICATION_CREDENTIAL_ID"
        ],
        application_credential_secret=os.environ[
            "OS_APPLICATION_CREDENTIAL_SECRET"
        ],
        region_name=os.environ.get("OS_REGION_NAME", "RegionOne"),
        interface=os.environ.get("OS_INTERFACE", "public"),
        verify=False
    )


def save_note(text):
    """Save one note as a JSON object in OpenStack Swift."""
    conn = get_connection()
    container_name = os.environ["SWIFT_CONTAINER_NAME"]

    note_id = str(uuid.uuid4())

    note = {
        "id": note_id,
        "text": text,
        "created_at": datetime.now().strftime("%Y-%m-%d %H:%M:%S")
    }

    conn.object_store.upload_object(
        container=container_name,
        name=f"notes/{note_id}.json",
        data=json.dumps(note).encode("utf-8")
    )


def load_notes():
    """Load all notes from the OpenStack Swift container."""
    conn = get_connection()
    container_name = os.environ["SWIFT_CONTAINER_NAME"]

    notes = []

    for obj in conn.object_store.objects(
        container_name,
        prefix="notes/"
    ):
        data = conn.object_store.download_object(
            obj.name,
            container=container_name
        )

        # Depending on the SDK response, data may be bytes or text.
        if isinstance(data, bytes):
            data = data.decode("utf-8")

        note = json.loads(data)
        notes.append(note)

    # Show newest notes first.
    notes.sort(
        key=lambda note: note.get("created_at", ""),
        reverse=True
    )

    return notes


def remove_note(note_id):
    """Delete one note object from OpenStack Swift."""
    conn = get_connection()
    container_name = os.environ["SWIFT_CONTAINER_NAME"]

    conn.object_store.delete_object(
        f"notes/{note_id}.json",
        container=container_name,
        ignore_missing=True
    )


@app.route("/")
def index():
    hostname = socket.gethostname()

    return render_template(
        "index.html",
        notes=load_notes(),
        hostname=hostname
    )


@app.route("/add", methods=["POST"])
def add_note():
    text = request.form.get("note", "").strip()

    if text:
        save_note(text)

    return redirect(url_for("index"))


@app.route("/delete/<string:note_id>", methods=["POST"])
def delete_note(note_id):
    remove_note(note_id)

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