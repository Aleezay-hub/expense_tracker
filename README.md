# Expense Tracker

A Flutter app to track income and expenses, see your balance at a glance, and understand where your money goes with a category chart. Data is saved on the device.

## Features
- Add income and expenses with title, amount, category and date
- Form validation (no empty titles or invalid amounts)
- Live balance, total income and total expenses
- Swipe left to delete a transaction
- Pie chart of spending by category
- Data persists after closing the app

## Screenshots
<p align="center">
  <img src="https://raw.githubusercontent.com/Aleezay-hub/expense_tracker/main/screenshots/transactions.png" width="250" alt="Transactions" />
  <img src="https://raw.githubusercontent.com/Aleezay-hub/expense_tracker/main/screenshots/chart.png" width="250" alt="Chart" />
</p>

## Tech Stack
- Flutter and Dart
- `shared_preferences` for local storage
- `fl_chart` for the pie chart
- `intl` for date and currency formatting

## What I Learned
- Building forms with validation
- Saving and loading data with JSON and local storage
- Drawing charts from live data
- Using tabs, bottom sheets and swipe-to-dismiss
- Structuring code into models, services, screens and widgets

## How to Run
```bash
git clone https://github.com/Aleezay-hub/expense_tracker.git
cd expense_tracker
flutter pub get
flutter run
```

## Author
Aleeza Begum