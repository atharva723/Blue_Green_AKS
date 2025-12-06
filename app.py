from flask import Flask, render_template, jsonify

app = Flask(__name__)

@app.route("/")
def home():
    return render_template("index.html")

# Health check endpoint for Kubernetes probes
@app.route("/health")
def health():
    return jsonify(status="ok"), 200

if __name__ == "__main__":
    # Bind to 0.0.0.0 so the app is reachable in Docker/Kubernetes
    app.run(host="0.0.0.0", port=5000, debug=False)