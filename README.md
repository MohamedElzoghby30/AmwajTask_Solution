# AmwajTask_Solution

## Overview

AmwajTask_Solution is an ASP.NET Web Forms application developed as a Human Resources (HR) management task.

The system provides functionality for managing:

* Educational Qualifications
* Employees
* Leave Types
* Leave Settings
* Employee Leaves
* Employee Reports & Printing

---

## Technologies Used

* ASP.NET Web Forms (.NET Framework)
* C#
* SQL Server
* ADO.NET
* Bootstrap 5
* JavaScript
* HTML5 / CSS3

---

## Features

### Educational Qualifications

* Add new qualification
* Edit qualification
* Activate / Deactivate qualification
* Prevent duplicate qualification names

### Employees

* Add employee
* Edit employee
* Delete employee
* Search by:

  * Employee ID
  * Employee Name
  * Phone Number
* Pagination (5 employees per page)

Employee data includes:

* Employee Name
* Phone Number
* Date of Birth
* Educational Qualification

Validation:

* Employee name must be unique
* Phone number must be unique
* Phone number format validation
* Date of birth cannot be greater than today's date

### Leave Types

* Add leave type
* Edit leave type
* Activate / Deactivate leave type
* Prevent duplicate leave type names

### Leave Settings

System administrator can configure:

* Minimum leave days per leave request
* Maximum leave days per leave request
* Maximum leave days per year

### Employee Leaves

* Add leave for employee
* Delete leave
* View all employee leaves inside popup window

Validation:

* Leave period cannot overlap with another leave for the same employee
* Leave days must follow system settings
* Annual leave days cannot exceed allowed yearly limit

### Reports & Printing

* Print employee details
* Print employee leave history
* Printable page designed for browser printing

---

## Database Tables

### educational_qualification

Stores employee qualifications.

### employee

Stores employee information.

### leave_type

Stores leave categories.

### leave_settings

Stores leave rules and limitations.

### employee_leave

Stores employee leave transactions.

---

## Project Structure

```
AmwajTask_Solution
│
├── Employee
│   ├── Employee.aspx
│   ├── Educational_Qualification.aspx
│   ├── LeaveType.aspx
│   ├── LeaveSettings.aspx
│   └── EmployeePrint.aspx
│
├── App_Start
├── Scripts
├── Content
└── Database
```

---

## Author

### Mohamed Abdel-Latif (Mohamed El-Zoghby)

📧 Email: [malzghby91@gmail.com](mailto:malzghby91@gmail.com)

📱 Phone: 01021026007

🔗 LinkedIn:
https://www.linkedin.com/in/mohamed-el-zoghby-367860266/

---

## How To Run

1. Clone the repository

```bash
git clone https://github.com/your-repository.git
```

2. Open the solution in Visual Studio.

3. Restore required packages.

4. Update the SQL Server connection string inside:

```xml
Web.config
```

5. Execute database scripts.

6. Run the application.

```

---

Developed using ASP.NET Web Forms and SQL Server.
```
