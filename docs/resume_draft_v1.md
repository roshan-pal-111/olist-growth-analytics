Bullet 1 (SQL and data cleaning):

Analyzed 96,000+ delivered e-commerce orders across 9 relational tables using PostgreSQL (CTEs, window functions, views), resolving duplicate reviews, multi-payment orders and customer ID issues to reconcile revenue to within 0.02% of payments.

Check: the 0.02% comes from your gap of 2,755.43 (about 0.018% of paid).

Bullet 2 (cohort and RFM):

Built cohort retention and RFM segmentation models; found only 3.00% of customers ordered twice, and that one-time high-value customers make up 26.7% of customers but 53.3% of revenue.

Bullet 3 (delivery, placeholders):

Quantified the effect of late delivery: late orders scored [X] points lower in reviews (Welch's t-test, effect size [d]) and showed a [Y] point lower repeat rate.