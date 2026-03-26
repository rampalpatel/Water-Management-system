============================================================
  JAL JEEWAN MISSION — Water Management System v2.0
  XAMPP Ready | PHP + MySQL
============================================================

QUICK SETUP (XAMPP):
1. Copy the "jaljeewan" folder to: C:\xampp\htdocs\
2. Start XAMPP → Apache + MySQL
3. Open: http://localhost/phpmyadmin
4. Create database: jaljeewan_db
5. Import: jaljeewan/database.sql
6. Open: http://localhost/jaljeewan

------------------------------------------------------------
LOGIN CREDENTIALS
------------------------------------------------------------
Admin:   admin@jaljeewan.gov.in  | password: admin123
User 1:  ramesh@email.com        | password: user123
User 2:  priya@email.com         | password: user123
User 3:  amit@email.com          | password: user123

------------------------------------------------------------
ADMIN PANEL FEATURES
------------------------------------------------------------
✅ Dashboard         — Live stats: bills, supply, complaints
✅ Area Analytics    — Area-wise performance charts & reports
✅ Daily Usage Log   — Log daily water supply per area
✅ Billing           — Create bills + record payments + print receipt
✅ Resource Planning — Manage pumps, vehicles, chemicals, tools
✅ Staff Management  — Add/manage field staff
✅ Manage Users      — Add new users + activate/deactivate
✅ Water Schedule    — Edit area-wise supply timings
✅ Complaints        — View & resolve leakage complaints
✅ Tanker Requests   — Approve/reject tanker requests
✅ Notifications     — Send alerts to users/areas

------------------------------------------------------------
USER PANEL FEATURES
------------------------------------------------------------
✅ Dashboard         — Personal stats and notifications
✅ Water Schedule    — View area-wise schedule (YOUR AREA highlighted)
✅ My Bills          — View bills + PRINT PAYMENT RECEIPT
✅ Report Leakage    — Submit complaints with photo
✅ Tanker Request    — Request emergency water tanker
✅ Water Usage       — Log daily water usage
✅ Notifications     — Receive admin alerts
✅ My Profile        — Update personal info

------------------------------------------------------------
NEW IN v2.0
------------------------------------------------------------
• Billing system with payment receipt printing (print/PDF)
• Area-wise analytics dashboard with Chart.js graphs
• Daily water supply logging per area
• Resource & equipment planning with maintenance alerts
• Staff management module
• Admin can add new users directly from panel

------------------------------------------------------------
FILE STRUCTURE
------------------------------------------------------------
jaljeewan/
├── index.php              Login page
├── logout.php
├── database.sql           Import this in phpMyAdmin
├── includes/
│   └── config.php         DB config (change if needed)
├── admin/
│   ├── dashboard.php
│   ├── analytics.php      ★ NEW: Area-wise analytics
│   ├── daily_log.php      ★ NEW: Daily usage log
│   ├── billing.php        ★ NEW: Billing + receipt print
│   ├── resources.php      ★ NEW: Resource planning
│   ├── staff.php          ★ NEW: Staff management
│   ├── users.php          ★ UPDATED: Add user feature
│   ├── complaints.php
│   ├── tankers.php
│   ├── schedule.php
│   ├── notifications.php
│   ├── header.php
│   └── footer.php
├── user/
│   ├── dashboard.php
│   ├── my_bills.php       ★ NEW: View bills + print receipt
│   ├── water_schedule.php
│   ├── water_usage.php
│   ├── tanker_request.php
│   ├── report_leakage.php
│   ├── my_complaints.php
│   ├── notifications.php
│   ├── profile.php
│   ├── header.php
│   └── footer.php
└── uploads/
    └── complaints/        Complaint photos stored here

============================================================
