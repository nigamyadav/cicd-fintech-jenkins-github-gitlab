"""Minimal payments service demonstrating fintech CI/CD logic.

Key idea from the eBook (Problem 11): idempotency. A client retry with the
same Idempotency-Key returns the original payment instead of charging twice.
Standard library only, so the project runs anywhere with no installs.
"""
import hashlib
import json
from http.server import BaseHTTPRequestHandler, HTTPServer

# In production this is a database table with a UNIQUE constraint on
# idempotency_key. The dict models exactly that guarantee.
_payments_by_key = {}


def create_payment(idempotency_key, amount, currency):
    if not idempotency_key:
        raise ValueError("Idempotency-Key header is required")
    if amount <= 0:
        raise ValueError("amount must be positive")
    if idempotency_key in _payments_by_key:
        # Retry of the same request: return the original, never re-charge.
        return _payments_by_key[idempotency_key], False
    payment_id = "pay_" + hashlib.sha256(idempotency_key.encode()).hexdigest()[:16]
    payment = {
        "id": payment_id,
        "amount": amount,
        "currency": currency,
        "status": "captured",
    }
    _payments_by_key[idempotency_key] = payment
    return payment, True


class Handler(BaseHTTPRequestHandler):
    def do_GET(self):
        if self.path == "/healthz":
            self._send(200, {"status": "ok"})
        else:
            self._send(404, {"error": "not found"})

    def do_POST(self):
        if self.path != "/pay":
            return self._send(404, {"error": "not found"})
        length = int(self.headers.get("Content-Length", 0))
        body = json.loads(self.rfile.read(length) or b"{}")
        try:
            payment, created = create_payment(
                self.headers.get("Idempotency-Key"),
                body.get("amount", 0),
                body.get("currency", "INR"),
            )
        except ValueError as exc:
            return self._send(400, {"error": str(exc)})
        self._send(201 if created else 200, payment)

    def _send(self, code, payload):
        data = json.dumps(payload).encode()
        self.send_response(code)
        self.send_header("Content-Type", "application/json")
        self.send_header("Content-Length", str(len(data)))
        self.end_headers()
        self.wfile.write(data)

    def log_message(self, *args):
        pass


if __name__ == "__main__":
    print("payments service on http://localhost:8080")
    HTTPServer(("0.0.0.0", 8080), Handler).serve_forever()
