import os
import sys
import unittest

sys.path.insert(0, os.path.join(os.path.dirname(__file__), "..", "app"))
from payments import create_payment  # noqa: E402


class TestIdempotency(unittest.TestCase):
    def test_retry_never_charges_twice(self):
        first, created = create_payment("order-1001", 500, "INR")
        retry, created_again = create_payment("order-1001", 500, "INR")
        self.assertTrue(created)
        self.assertFalse(created_again)
        self.assertEqual(first["id"], retry["id"])

    def test_different_key_is_a_different_payment(self):
        a, _ = create_payment("order-1002", 500, "INR")
        b, _ = create_payment("order-1003", 500, "INR")
        self.assertNotEqual(a["id"], b["id"])

    def test_key_is_required(self):
        with self.assertRaises(ValueError):
            create_payment(None, 500, "INR")

    def test_amount_must_be_positive(self):
        with self.assertRaises(ValueError):
            create_payment("order-1004", 0, "INR")


if __name__ == "__main__":
    unittest.main()
