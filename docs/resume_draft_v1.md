Bullet 1 (SQL and data cleaning):

Analyzed 96,000+ delivered e-commerce orders across 9 relational tables using PostgreSQL (CTEs, window functions, views), resolving duplicate reviews, multi-payment orders and customer ID issues to reconcile revenue to within 0.02% of payments.

Check: the 0.02% comes from your gap of 2,755.43 (about 0.018% of paid).

Bullet 2 (cohort and RFM):

Built cohort retention and RFM segmentation models; found only 3.00% of customers ordered twice, and that one-time high-value customers make up 26.7% of customers but 53.3% of revenue.

Bullet 3 (delivery, placeholders):

Quantified the link between late delivery and customer satisfaction: late orders scored 2.0 stars lower in reviews (4.29 vs 2.27; Welch's t-test, Cohen's d = -1.71, confirmed by Mann-Whitney) and first-time late customers repeated 0.5 points less often (2.5% vs 3.0%).