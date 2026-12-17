
from flask import Flask, jsonify
import os
import socket

app = Flask(__name__)

@app.route("/", methods=["GET"])
def home():
    return jsonify({
        "application": "AWS CI/CD Kubernetes Platform",
        "message": "Application is running successfully!",
        "hostname": socket.gethostname(),
        "environment": os.getenv("APP_ENV", "development")
    }), 200


@app.route("/health", methods=["GET"])
def health():
    return jsonify({
        "status": "healthy"
    }), 200


@app.route("/api/info", methods=["GET"])
def info():
    return jsonify({
        "application": "AWS DevOps Portfolio",
        "platform": "Kubernetes",
        "cloud": "AWS",
        "version": "1.0.0"
    }), 200


if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)
