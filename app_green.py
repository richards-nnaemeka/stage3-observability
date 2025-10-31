from http.server import HTTPServer, BaseHTTPRequestHandler
import os
import time

class SimpleHandler(BaseHTTPRequestHandler):
    def do_GET(self):
        if self.path == '/health':
            self.send_response(200)
            self.send_header('Content-type', 'text/plain')
            self.end_headers()
            self.wfile.write(b'healthy\n')
        elif self.path == '/error':
            self.send_response(500)
            self.send_header('Content-type', 'text/plain')
            self.end_headers()
            self.wfile.write(b'error\n')
        else:
            self.send_response(200)
            self.send_header('Content-type', 'text/plain')
            self.send_header('X-App-Pool', 'green')
            self.send_header('X-Release-Id', 'green-v1.0.0')
            self.end_headers()
            response = f"Hello from Green App! Path: {self.path}\n"
            self.wfile.write(response.encode())
    
    def log_message(self, format, *args):
        # Suppress default logging
        pass

if __name__ == '__main__':
    server = HTTPServer(('0.0.0.0', 8080), SimpleHandler)
    print("Green app serving on port 8080...")
    server.serve_forever()
