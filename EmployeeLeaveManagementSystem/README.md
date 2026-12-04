# Employee Leave Management System (ELMS)

A Java Swing desktop implementation of the supplied ELMS SRS. It uses `ArrayList`,
Java serialization and local files; it does not require MySQL, JDBC, Maven or external libraries.

## Requirements
- JDK 17 or newer
- IntelliJ IDEA, Eclipse, or VS Code with Java extensions (optional)

## Run
From the project root:

```bash
javac -d out src/elms/Main.java src/elms/model/*.java src/elms/interfaces/*.java src/elms/exceptions/*.java src/elms/storage/*.java src/elms/service/*.java src/elms/ui/*.java
java -cp out elms.Main
```

On Windows, the same commands work in Command Prompt or PowerShell.

## Demo accounts
| Role | Username | Password |
|---|---|---|
| Admin / HR | admin | admin123 |
| Manager | manager | manager123 |
| Employee | employee | employee123 |

The demo employee reports to the demo manager. Use the manager account to approve or reject that employee's applications.

## Data storage
The application creates `data/elms-data.ser` automatically in the project working directory.
It stores users, leave types, applications, balances, attendance and notifications.
Back up this file before deleting or moving the project. Use the **Reset demo data** option on
the login screen only when you intentionally want to restore the original sample data.

## Included modules
- Role-based login and dashboards
- Employee and department information
- Leave types and entitlement balances
- Leave application, validation and cancellation while pending
- Manager approval/rejection with rejection reason
- Duplicate/overlapping date checks
- Balance deduction once, after approval
- Notifications
- Attendance records and monthly/department summaries

## Notes / project assumptions
This is an academic desktop prototype, not a production HR deployment. The SRS leaves
working-day calendars, public holidays, multi-level approval routing, staffing thresholds,
document upload limits and organization-specific entitlements for confirmation. This version:
- counts Monday-Friday as chargeable leave days (public holidays are not configured);
- demonstrates one manager approval level;
- records supporting-document file paths as optional text rather than uploading files;
- stores demo passwords as plain text for classroom demonstration only. A real deployment must
  use salted password hashes and stronger security controls.
