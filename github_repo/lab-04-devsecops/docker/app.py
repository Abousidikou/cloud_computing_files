"""
Application Flask minimale pour le lab Docker
"""
from flask import Flask, jsonify

app = Flask(__name__)

@app.route('/health')
def health():
    return jsonify({"status": "healthy"})

@app.route('/')
def index():
    return jsonify({"message": "MASSI Cloud Security Lab"})

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=8080)
