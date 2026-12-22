import asyncio
import hmac
import os
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
from pathlib import Path
from urllib.parse import parse_qs, urlparse
from bleak import BleakClient

CREDENTIALS = Path(os.environ["CREDENTIALS_DIRECTORY"])
BOT_MAC = (CREDENTIALS / "switchbot_mac").read_text().strip()
CHAR_UUID = "cba20002-224d-11e6-9fb8-0002a5d5c51b"
SECRET_TOKEN = (CREDENTIALS / "switchbot_token").read_text().strip()


async def press_bot():
    async with BleakClient(BOT_MAC, timeout=10.0) as client:
        await client.write_gatt_char(
            CHAR_UUID, bytearray([0x57, 0x01, 0x00])
        )


class RequestHandler(BaseHTTPRequestHandler):
    def do_GET(self):
        url = urlparse(self.path)
        token = parse_qs(url.query).get("token", [""])[0]
        if url.path == "/press" and hmac.compare_digest(token, SECRET_TOKEN):
            try:
                asyncio.run(press_bot())
                self.send_response(200)
                self.end_headers()
                self.wfile.write(b"OK: SwitchBot Pressed")
            except Exception as e:
                self.send_response(500)
                self.end_headers()
                self.wfile.write(f"Error: {e}".encode())
        else:
            self.send_response(403)
            self.end_headers()
            self.wfile.write(b"Forbidden")

    def log_message(self, format, *args):
        pass


if __name__ == "__main__":
    with ThreadingHTTPServer(("0.0.0.0", 3010), RequestHandler) as server:
        server.serve_forever()
