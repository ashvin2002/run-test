import subprocess
import os
import re
from flask import Flask, render_template, jsonify, request

app = Flask(__name__)

BASE_DIR = os.path.dirname(os.path.abspath(__file__))
BATCH_FILE = os.path.join(BASE_DIR, "run_cucumber.bat")

FEATURE_BASE = "C:/Users/santhosh.kyndryl/Desktop/test-bdd/src/test/resources/features"

FEATURE_FILES = {
    "enrollment": f"{FEATURE_BASE}/enrollment.feature",
    "update": f"{FEATURE_BASE}/update.feature",
}

ALLOWED_FEATURES = {"enrollment", "update"}


@app.route("/")
def index():
    return render_template("index.html")


@app.route("/run", methods=["POST"])
def run_batch():
    data = request.get_json(silent=True) or {}
    feature = data.get("feature", "enrollment")

    if feature not in ALLOWED_FEATURES:
        return jsonify({"status": "error", "output": "Invalid feature selected."}), 400

    feature_path = FEATURE_FILES[feature]

    # Read, update, and save the batch file with the correct feature path
    with open(BATCH_FILE, "r") as f:
        content = f.read()

    # Replace the default FEATURE_FILE line regardless of current value
    content = re.sub(
        r'IF "%FEATURE_FILE%"=="" SET FEATURE_FILE=.*',
        f'IF "%FEATURE_FILE%"=="" SET FEATURE_FILE={feature_path}',
        content
    )

    with open(BATCH_FILE, "w") as f:
        f.write(content)

    env = os.environ.copy()
    env["CUCUMBER_FEATURE"] = feature_path

    try:
        subprocess.Popen(f'"{BATCH_FILE}"', shell=True, env=env)
        return jsonify({"status": "success", "output": f"Started {feature} test run.", "returncode": 0})
    except Exception as e:
        return jsonify({"status": "error", "output": str(e)}), 500


if __name__ == "__main__":
    app.run(debug=True, port=5000)
