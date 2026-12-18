"""Independent finite reference checks; not a substitute for Alloy or Lean."""
from itertools import product
import unittest

def gateway(auth, current):
    return auth and current

def weak_gateway(auth, current):
    return auth

def store(forwarded):
    return forwarded

def count_approved(records):
    acc = 0
    for approved in records:
        if approved:
            acc += 1
    return acc

class Evidence(unittest.TestCase):
    def test_composed_contract(self):
        for auth, current in product((False, True), repeat=2):
            with self.subTest(auth=auth, current=current):
                forwarded = gateway(auth, current)
                self.assertEqual(store(forwarded), auth and current)

    def test_weak_contract_counterexample(self):
        self.assertTrue(store(weak_gateway(True, False)))
        self.assertFalse(True and False)

    def test_python_correspondence_bounded(self):
        for size in range(9):
            for records in product((False, True), repeat=size):
                self.assertEqual(count_approved(records), sum(records))

if __name__ == "__main__":
    unittest.main(verbosity=2)
