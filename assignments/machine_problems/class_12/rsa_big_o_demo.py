from decimal import Decimal
from math import isqrt
from time import perf_counter_ns


def try_example(bits, modulus):
    answer = input(f"Factor the {bits}-bit example? [y/N] ")
    if answer.strip().lower() not in ("y", "yes"):
        return

    limit = isqrt(modulus)
    print(f"Unsigned {bits}-bit range: 0 through {(1 << bits) - 1:,} (inclusive)")
    print(f"Chosen N to factor: {modulus:,} (binary: {modulus:#0{bits + 2}b})")
    print("Trial division: O(sqrt(N)) = O(2^(b/2)) checks for b bits.")
    print(f"Search bound for this N: {limit - 1:,} checks.")

    started_ns = perf_counter_ns()
    for divisor in range(2, limit + 1):
        if modulus % divisor == 0:
            elapsed_ns = perf_counter_ns() - started_ns
            print(f"Factors: {divisor:,} x {modulus // divisor:,}")
            checks = divisor - 1
            print(f"Actual checks: {checks:,}")
            print(f"Elapsed search time: {elapsed_ns / 1_000:,.3f} microseconds")
            if bits == 16:
                max_checks = isqrt((1 << bits) - 1) - 1
                estimated_us = elapsed_ns / checks * max_checks / 1_000
                print(f"Estimated time for up to {max_checks:,} checks "
                      f"across 16-bit inputs: {estimated_us:,.3f} microseconds")
                print("Estimate assumes the same average time per check.")
            print()
            break


def main():
    try_example(4, 15)
    try_example(16, 64_507)

    bits = 256
    largest_modulus = (1 << bits) - 1
    max_checks = isqrt(largest_modulus) - 1

    print("256-bit estimate")
    print(f"Unsigned {bits}-bit range: 0 through {largest_modulus:,} (inclusive)")
    print("Using the largest value in this range to calculate the search bound.")
    print("Big O: O(sqrt(N)) = O(2^(b/2)) divisibility checks.")
    # Use the reference measurement from the 16-bit classroom run.
    nanoseconds_per_check = Decimal(7_842) / 250
    nanoseconds_per_year = 365 * 24 * 60 * 60 * 1_000_000_000
    estimated_years = max_checks * nanoseconds_per_check / nanoseconds_per_year
    rounded_years = Decimal(f"{estimated_years:.2E}")

    print(f"Estimated time for up to {max_checks:,} checks across "
          f"{bits}-bit inputs: {rounded_years:,.0f} years")
    print("Based on 250 checks in 7.842 microseconds in the 16-bit demo.")
    print("Assumes the same average time per check and 365 days per year.")
    print("The 256-bit search was not run.")


if __name__ == "__main__":
    main()
