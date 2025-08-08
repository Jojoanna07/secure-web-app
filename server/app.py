from flask import Flask, request, render_template, redirect
import redis
import os

app = Flask(__name__)
REDIS_PASSWORD_FILE = "/run/secrets/redis_password"

def get_redis_client():
    with open(REDIS_PASSWORD_FILE, "r") as f:
        password = f.read().strip()
    r = redis.Redis(host="redis", port=6379, password=password, decode_responses=True)
    return r

@app.route("/")
def index():
    return render_template("index.html")

@app.route("/<page>.html")
def static_html_page(page):
    return render_template(f"{page}.html")

@app.route("/thanks.html")
def thanks():
    return render_template("thanks.html")

@app.route("/submit", methods=["POST"])
def submit():
    message = request.form.get("message")
    r = get_redis_client()
    r.rpush("messages", message)
    return redirect("/thanks.html")


if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)
