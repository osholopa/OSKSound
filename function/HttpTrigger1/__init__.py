import azure.functions as func
import os

def main(req: func.HttpRequest) -> func.HttpResponse:
    storage_account = os.environ.get('STORAGE_ACCOUNT', 'osksoundstorage')
    container = 'songs'
    song_name = 'Into the void.mp3'
    blob_url = f"https://{storage_account}.blob.core.windows.net/{container}/{song_name.replace(' ', '%20')}"

    html = f"""
    <!DOCTYPE html>
    <html>
    <head>
        <title>Simple Music Player</title>
    </head>
    <body>
        <h1>Simple Music Player</h1>
        <audio controls>
            <source src="{blob_url}" type="audio/mpeg">
            Your browser does not support the audio element.
        </audio>
    </body>
    </html>
    """
    return func.HttpResponse(html, mimetype="text/html")