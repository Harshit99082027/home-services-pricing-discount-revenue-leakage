# Pricing and Discount Revenue-Leakage Analyser for Home Services

Revenue assurance for a home-services marketplace: every order is re-priced
against the rate card and policy caps, and leakage is quantified by cause so
pricing strategy and discount governance can be fixed where the money
actually leaks. Built for Business Finance work: pricing analysis, revenue
assurance, cost saving and data-driven decision-making.

**Data: simulated and labelled as such.** 60,000 orders across 8 cities,
6 categories and 4 channels, generated with a fixed seed in `analysis.py`
(a 2,000-row extract is in `data/`; the full set regenerates from the seed).
No company data are used and no production result is claimed.

## Method
Four policy checks per order, each measured in rupees against policy:
discount above the category cap (including stacked coupons), charged price
below rate card, realised take rate below the category floor, and partner
payout above the agreed share. SQL in `queries.sql` mirrors the checks;
SQLite runs them in the script. A recovery scenario applies enforcement
haircuts and a conversion-loss charge so savings are not presented as free.

## Findings (simulated data, real arithmetic)
- Total leakage Rs 17.8 lakh on Rs 10.57 cr gross GMV: 1.68% of GMV and
  8.7% of revenue. Small against GMV, material against the P&L line that
  Business Finance owns.
- Discount above cap is the largest cause at Rs 8.4 lakh (47% of leakage,
  9.8% of orders), ahead of below-rate-card pricing at Rs 5.5 lakh (31%,
  4.6% of orders). Take-rate floor breaches (Rs 1.8 lakh) and payout-cap
  breaches (Rs 2.1 lakh) are smaller but are pure contract-compliance fixes.
- Leakage is concentrated, not uniform: affiliate channel leaks 2.65% of
  GMV vs 1.53% for organic, and Kolkata slices top the city-category table
  (Plumbing 2.46%, Cleaning 2.37%, Painting 2.34% of GMV). Stacked coupons
  touch 2.9% of orders; average discount is 6.8%.
- Enforcing caps with haircuts (85% of discount leakage, 50% of below-card,
  70% of take-rate and payout leakage) recovers Rs 12.6 lakh gross, and
  Rs 12.0 lakh net of losing 3% of breached orders, about Rs 20 per order
  across the book.

## Decision use
Block coupon stacking at checkout, require approval for below-card pricing,
audit affiliate discounting first, and put take-rate and payout floors into
partner contracts with automated exception reports. Sequence by leakage
cause, not by anecdote.

## Limitations
Simulated orders with planted breach rates; policy caps are illustrative;
price elasticity and repeat-rate effects of tighter discounts are represented
only by the flat 3% conversion haircut; refunds, taxes and payment-gateway
fees are out of scope.

## Run
```bash
pip install pandas numpy
python3 analysis.py
```
Outputs in `data/`: leakage by cause, by city-category and by channel, plus
the simulated order extract.
