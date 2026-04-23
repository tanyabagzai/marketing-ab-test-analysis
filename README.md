# Marketing A/B Test Analysis

An analysis of a 588K-user advertising A/B test ([Kaggle dataset](https://www.kaggle.com/datasets/faviovaz/marketing-ab-testing)). The goal was to figure out whether the ads actually drove conversions, and if so, how many ads per user is "enough" before the budget starts going to waste.

## The Setup

A company split users into two groups: ~96% saw real ads (treatment) and ~4% saw public service announcements (control). The dataset records whether each user converted, how many ads they saw, and when they saw the most ads.

## What I Found

**Ads work, but not equally for everyone.** The ad group converted at 2.55% vs 1.79% for PSA (p < 0.001, 43% relative lift). The per-user effect is small (Cohen's h = 0.053), but at scale that translates to roughly 770 extra conversions per 100k users.

**The lift depends on how many ads a user actually saw.** Users who saw fewer than 30 ads converted at the same rate as the PSA group — the ad had no measurable effect on them. The real lift shows up in the 76-150 range, where conversion peaks around 18%. I used wide buckets (4) for the ad-vs-PSA comparison since the PSA group is small, then zoomed into the ad group with finer buckets (8) to pinpoint where saturation kicks in.

**A lot of budget is wasted on heavy users.** Past 150 ads, the conversion curve flattens but impressions keep piling up. Roughly 1.1M impressions (~42% of the 150+ bucket's spend) produce negligible additional lift and could be reallocated to underexposed users in the 31-75 range.

**Timing matters, but less than frequency.** Monday and Tuesday afternoons perform best, but the day-of-week swing is only ~1 percentage point compared to ~16pp across exposure buckets. Frequency is the lever to pull first.

## Recommendations

1. Cap ad frequency at approximately 150 per user
2. Reallocate freed impressions to the 31-75 exposure bucket where users aren't seeing enough ads for the lift to register
3. Treat users with fewer than 30 ads as effectively untreated when reporting campaign lift
4. Weight ad delivery toward Monday/Tuesday afternoons (14:00-21:00) as a secondary optimization

## Tools

Python (pandas, numpy, scipy, matplotlib), SQL (SQLite), Jupyter

## How to Run

```bash
git clone https://github.com/tanyabagzai/marketing-ab-test-analysis.git
cd marketing-ab-test-analysis
pip install -r requirements.txt
jupyter notebook marketing_ab_test_analysis.ipynb
```

## Author

Tanya Bagzai
