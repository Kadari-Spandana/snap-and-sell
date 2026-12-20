# Snap & Sell — YUGMORA '26

The kabadiwala, on an app. Households photograph scrap, AI identifies the material and its best next life (Reuse, Repair, Donate or Sell), shows a fair price, and books a doorstep pickup. Kg recycled, money earned, CO2 saved and points are tracked.

Live demo: https://snapanddsell.serverpod.space/

## Problem statements
- Primary: Problem Statement 1 — Building Sustained Civic Responsibility Through Gamified Action
- Engine underneath: Problem Statement 2 — Connecting the Circular Economy Into One Local Ecosystem

## Tech stack
- Frontend: single self-contained HTML/CSS/JavaScript app (`snap_and_sell_server/web/app/index.html`)
- AI: Google Teachable Machine, exported as a TensorFlow.js model (6 classes: paper, plastic, cardboard, e-waste, glass, metal). Inference runs client-side in the browser.
- Backend & hosting: Serverpod 4.2.0 on Serverpod Cloud (Dart). The server serves the demo app as static content.
- Tools: Flutter 3.50.3, Dart 3.14.3, Serverpod CLI 4.2.0

## Verified rates (Hyderabad, indicative)
Newspaper ₹12/kg, cardboard ₹8/kg, books ₹10/kg, PET ₹15/kg, iron ₹25/kg, aluminium ₹130/kg, copper ₹600/kg, glass ₹2/kg, e-waste ₹25/kg. CO2 savings use the US EPA WARM model.
Example: 10 kg newspaper + 2 kg PET + 5 kg iron = ₹275 earned, 51 kg CO2 saved.

## Gamification
10 points per kg, streaks, 10 badges, live leaderboard. A badge pops up with confetti when a pickup is marked collected.

## Run / deploy
1. Install Flutter, then `dart pub global activate serverpod_cli`
2. `serverpod cloud launch` (first time) or `serverpod cloud deploy` (updates)
3. To update the demo: replace `snap_and_sell_server/web/app/index.html`, then `serverpod cloud deploy`

## Team
YUGMORA '26, CMR Technical Campus, Hyderabad, 19–20 Dec 2026.
