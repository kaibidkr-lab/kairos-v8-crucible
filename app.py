from flask import Flask

app = Flask(__name__)

@app.route('/')
def home():
    return """
    <!DOCTYPE html>
    <html lang="ko">
    <head>
        <meta charset="UTF-8">
        <title>KAIROS V8.1 Legacy</title>
        <style>
            body { font-family: sans-serif; background-color: #121212; color: #E0E0E0; display: flex; justify-content: center; align-items: center; height: 100vh; margin: 0; }
            .container { text-align: center; border: 1px solid #333; padding: 40px; border-radius: 8px; }
            h1 { color: #4CAF50; }
            p { font-size: 1.2em; }
        </style>
    </head>
    <body>
        <div class="container">
            <h1>KAIROS V8.1 Legacy</h1>
            <p>Containerized environment nominal. Awaiting deployment to a new world.</p>
        </div>
    </body>
    </html>
    """

if __name__ == '__main__':
    app.run(host='0.0.0.0')
