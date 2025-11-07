from flask import Flask
import logging

app = Flask(__name__)

# Disable Flask's logging
log = logging.getLogger('werkzeug')
log.setLevel(logging.ERROR)

@app.route("/")
def index():
    return "Hello World!"

if __name__ == "__main__":
    app.run(host='0.0.0.0', port=5500, debug=False, use_reloader=False)  