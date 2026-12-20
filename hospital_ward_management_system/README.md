# CarePoint — Hospital Ward Management System

A runnable Core PHP + MySQL hospital ward management project. All database tables use the required `A_` prefix.

## Requirements
- PHP 8.1+ (PDO MySQL extension enabled)
- MySQL 5.7+ / MariaDB 10.4+
- Apache (XAMPP, MAMP, WAMP or equivalent)
- Internet connection for Bootstrap and Font Awesome CDN assets

## Installation
1. Copy the `hospital_ward_management_system` folder into your web root (`htdocs`).
2. Start Apache and MySQL.
3. Open phpMyAdmin and import `database.sql`. It creates/uses database `student`.
4. Confirm database details in `config/config.php`. Defaults are host `127.0.0.1`, database `student`, username `student`, password `student`. Change these four values if your local MySQL account differs (many XAMPP installations use `root` with an empty password).
5. Open `http://localhost/hospital_ward_management_system/login.php`.

## Demo login
| Role | Email | Password |
|---|---|---|
| Admin | admin@carepoint.test | password |
| Nurse | nurse@carepoint.test | password |
| Doctor | doctor@carepoint.test | password |

## Implemented
- Role-based login and server-side route/action authorization.
- Ward creation and automatic bed generation.
- Patient registration.
- Admission with row-lock bed availability check, active-patient check and transactional bed assignment.
- Discharge with automatic stay bill generation and bed release.
- Nurse shift scheduling with overlapping-shift validation.
- Doctor's own active patient list.
- Ward occupancy dashboard and date-filtered revenue/occupancy reports.
- CSV export of generated bills.

## Notes
- The sample billing rule charges at least one night; the daily rate comes from the ward.
- Shift entry supports same-day shifts (start time must be before end time).
- For production use, add HTTPS, password reset, audit logging, stronger clinical privacy controls, backups and formal security review.
- Admission validation prevents a patient from having more than one active admission and locks a selected bed during assignment. Keep all tables on InnoDB.
