"""Generate the Acme Retail sample order files (JSON lines), one file per day.

The files in data/orders/ were made with this script. Run it again only if
you want to change the data; the same seed always gives the same files.

    python data/generate_orders.py
"""
import json
import random
from datetime import datetime, timedelta
from pathlib import Path

SEED = 2027
DAYS = ["2026-12-01", "2026-12-02", "2026-12-03"]
ORDERS_PER_DAY = 200
REGIONS = {"North": ["S001", "S002", "S003"], "South": ["S101", "S102", "S103"],
           "East": ["S201", "S202"], "West": ["S301", "S302"]}
PRODUCTS = {"P-100": "SUP-2207", "P-101": "SUP-2207", "P-102": "SUP-2207",
            "P-200": "SUP-3150", "P-201": "SUP-3150", "P-300": "SUP-4021"}

# Rows that the silver expectations must drop: (day index, row number, problem)
BAD_ROWS = [(0, 17, "no_id"), (0, 88, "zero"), (1, 5, "no_id"), (1, 140, "negative"),
            (2, 63, "zero"), (2, 199, "no_id")]


def main():
    rnd = random.Random(SEED)
    out = Path(__file__).parent / "orders"
    out.mkdir(exist_ok=True)
    seq = 100000
    bad = {(d, r): p for d, r, p in BAD_ROWS}
    for di, day in enumerate(DAYS):
        start = datetime.fromisoformat(day + "T08:00:00")
        lines = []
        for r in range(ORDERS_PER_DAY):
            seq += 1
            region = rnd.choice(list(REGIONS))
            product = rnd.choice(list(PRODUCTS))
            row = {
                "order_id": f"O-{seq}",
                "customer_id": f"C-{rnd.randint(1, 50):05d}",
                "store_id": rnd.choice(REGIONS[region]),
                "region": region,
                "product_id": product,
                "supplier_id": PRODUCTS[product],
                "amount": round(rnd.uniform(5, 250), 2),
                "order_ts": (start + timedelta(minutes=3 * r)).isoformat(),
            }
            problem = bad.get((di, r))
            if problem == "no_id":
                row["order_id"] = None
            elif problem == "zero":
                row["amount"] = 0
            elif problem == "negative":
                row["amount"] = -12.5
            lines.append(json.dumps(row))
        (out / f"orders_{day}.json").write_text("\n".join(lines) + "\n")
    print(f"wrote {len(DAYS)} files to {out}")


if __name__ == "__main__":
    main()
