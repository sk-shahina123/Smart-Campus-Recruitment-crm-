# Smart Campus Recruitment CRM

**A Salesforce-Based Campus Placement and Recruitment Management System**

![Salesforce](https://img.shields.io/badge/Platform-Salesforce-00A1E0?logo=salesforce&logoColor=white)
![Apex](https://img.shields.io/badge/Backend-Apex-1798C1)
![LWC](https://img.shields.io/badge/Frontend-Lightning%20Web%20Components-0176D3)
![Database](https://img.shields.io/badge/Database-Salesforce%20Data%20Model-00A1E0)
![Status](https://img.shields.io/badge/Project-Academic%20Capstone-success)

## 1. Project Overview

**Smart Campus Recruitment CRM** is a Salesforce-based application designed to simplify and streamline campus placement activities within educational institutions.

The system provides a centralized platform for managing student information, skills, job opportunities, recruitment drives, applications, interviews, and placement offers.

It helps placement departments organize recruitment activities, monitor student eligibility, automate repetitive processes, maintain secure student records, and generate meaningful reports and dashboards.

The application uses Salesforce CRM capabilities, Apex programming, Lightning Web Components (LWC), Salesforce Flow, and Agentforce-related functionality to improve recruitment management.

## 2. Problem Statement

Traditional campus recruitment processes often involve spreadsheets, manual record maintenance, disconnected communication, and repetitive administrative activities.

These practices can lead to:

- Difficulty maintaining accurate student records.
- Manual verification of student eligibility.
- Challenges in tracking multiple recruitment drives.
- Difficulty monitoring application and interview progress.
- Delays in communicating recruitment updates.
- Limited visibility into placement statistics.
- Data access and security management challenges.

There is a need for a centralized and automated recruitment management solution that improves coordination between students, placement departments, and recruiters.

## 3. Project Objectives

- Centralize student and recruitment information.
- Maintain department-wise student records.
- Manage student skills and job requirements.
- Track recruitment drives and job applications.
- Automate eligibility verification.
- Manage interview and placement offer details.
- Implement role-based access and record sharing.
- Provide real-time recruitment insights through dashboards.
- Reduce manual work using Salesforce automation.
- Explore AI-assisted support using Agentforce.

## 4. Technologies Used

| Technology | Purpose |
|---|---|
| Salesforce CRM | Application platform |
| Salesforce Lightning | User interface |
| Apex | Server-side business logic |
| Lightning Web Components | Custom user interface |
| Salesforce Flow | Process automation |
| SOQL | Salesforce data retrieval |
| Salesforce Reports | Data analysis |
| Salesforce Dashboards | Visual analytics |
| Agentforce | AI-assisted functionality |
| Salesforce CLI | Development and deployment |
| Visual Studio Code | Development environment |
| Git and GitHub | Version control and source management |

## 5. Salesforce Data Model

The project contains nine custom objects and uses standard Salesforce objects where appropriate.

### Custom Objects

| No. | Object | Purpose |
|---|---|---|
| 1 | Department | Stores department information |
| 2 | Student | Maintains student academic and placement details |
| 3 | Skill | Maintains available student skills |
| 4 | Student Skill | Connects students with their skills |
| 5 | Job Requisition | Stores employer job requirements and openings |
| 6 | Recruitment Drive | Maintains recruitment drive information |
| 7 | Application | Tracks student job applications |
| 8 | Interview | Maintains interview-related information |
| 9 | Placement Offer | Tracks placement offers |

### Standard Objects

- Account
- Contact

### Important Relationships

- Student records are associated with Departments through a lookup relationship.
- Student Skill acts as a junction object between Student and Skill.
- Recruitment-related records connect students with job opportunities, applications, interviews, and offers.

The data model is designed to maintain relationships between recruitment entities and support reporting and automation.

## 6. Major Functional Modules

### 6.1 Student Management

- Maintain student personal and academic details.
- Store roll numbers, CGPA, graduation year, and backlogs.
- Maintain placement and eligibility status.
- Associate students with their respective departments.

### 6.2 Department Management

- Maintain department records.
- Associate students with departments.
- Support department-wise student management.

### 6.3 Skill Management

- Maintain student skill information.
- Associate multiple skills with students through the junction object.

### 6.4 Job Requisition Management

- Maintain job titles and employer details.
- Store minimum CGPA requirements.
- Track the number of openings.
- Maintain application deadlines.

### 6.5 Recruitment Drive Management

- Organize recruitment activities.
- Maintain recruitment-related information.
- Support application and placement tracking.

### 6.6 Application Management

- Track student applications.
- Manage application status.
- Validate application eligibility.
- Support automated application-related processes.

### 6.7 Interview Management

- Maintain interview records.
- Organize interview-related recruitment information.

### 6.8 Placement Offer Management

- Maintain placement offer information.
- Track offer-related status.

## 7. Salesforce Configuration and Customization

The project incorporates Salesforce declarative configuration features, including:

- Custom objects and fields.
- Lookup and master-detail relationships.
- Formula fields and other configured field types.
- Page layouts.
- Record types.
- Compact layouts.
- Path configuration.
- Dynamic Forms.
- Lightning App customization.

These configurations improve data organization, record management, and the overall user experience.

## 8. Data Management

Data management capabilities implemented in the project include:

- Data Import Wizard.
- Salesforce Data Loader.
- Insert and update operations.
- Upsert operations.
- External IDs.
- Matching Rules.
- Duplicate Rules.

These features support efficient data import, record maintenance, and duplicate management.

## 9. Security and Access Management

The application uses Salesforce security features to manage access to records and functionality.

Security-related configurations include:

- Profiles.
- Permission Sets.
- Field-Level Security.
- Organization-Wide Defaults.
- Role Hierarchy.
- Public Groups.
- Sharing Rules.
- Apex-based record sharing.

A public group named **Placement Managers** is used in the project's sharing configuration.

Custom Apex sharing logic supports controlled access to student records.

## 10. Automation Using Salesforce Flow

Salesforce Flow is used to automate recruitment-related activities.

The project includes the following flows:

| Flow | Purpose |
|---|---|
| Student Application Registration | Screen-based student application registration |
| Automatically Update Student Eligibility | Updates student eligibility information |
| Automatically Set Application Status | Automates application status updates |
| Automatically Set Offer Status | Automates offer status updates |
| Application Schedule Follow-up | Supports application follow-up scheduling |
| Daily Application Review Reminder | Supports scheduled application review reminders |

An Approval Process is also configured to support approval-related business workflows.

## 11. Apex Development

Apex is used to implement server-side business logic and advanced Salesforce functionality.

### Important Apex Components

**ApplicationTrigger and ApplicationTriggerHandler**
- Handle application-related trigger logic.
- Validate application eligibility using configured eligibility rules.

**StudentSharingTrigger and StudentSharingService**
- Implement custom record-sharing functionality.
- Support controlled student record access.

**RecruitmentEligibilityAction**
- Invocable Apex functionality.
- Designed to connect eligibility logic with Salesforce Flow.

**RecruitmentDriveMetricsQueueable**
- Implements asynchronous processing using Queueable Apex.

### Custom Metadata

`Recruitment_Eligibility_Rule__mdt`

The project uses a custom metadata record named `Default_Eligibility_Rule` to maintain eligibility configuration.

The configured eligibility condition discussed in the project is:

- CGPA greater than or equal to 7.
- Current backlogs equal to zero.

### Apex Test Classes

- StudentSharingServiceTest
- ApplicationTriggerHandlerTest
- RecruitmentEligibilityActionTest
- StudentRecruitDashCtrlTest

Test classes are used to validate Apex functionality and support code coverage requirements.

## 12. Lightning Web Components

The project includes a custom Lightning Web Component:

**studentRecruitmentDashboard**

It is designed to provide a centralized view of recruitment-related information.

### Features

- Recruitment dashboard interface.
- Student and recruitment metrics.
- Search and filtering functionality.
- Loading state.
- Empty state.
- Error handling.

### Technologies

- HTML
- JavaScript
- CSS
- Lightning Web Components
- Apex Controller
- Wire Service

The component communicates with the Apex controller:

`StudentRecruitmentDashboardController`

## 13. Reports and Dashboards

Salesforce Reports and Dashboards provide insights into student eligibility, placement status, job openings, and recruitment activities.

### Reports Created

1. Student Eligibility Report
2. Student Placement Status Report
3. Job Requisition Matrix Report
4. Student Application Joined Report

### Additional Reporting Features

- Custom Report Type: Students with or without Applications.
- Bucket Fields.
- Cross Filters.
- Summary Formula: Student Distribution %.
- Report Folder Sharing.
- Report Subscription.

### Dashboard

**Smart Campus Recruitment Dashboard**

The dashboard contains six components:

1. Overall Student Count
2. Student Eligibility Report
3. Total Number of Job Openings
4. Student Placement Status Report
5. Overall Backlog Count
6. Job Requisition Matrix Report

These components help placement administrators understand recruitment progress and student placement statistics.

## 14. Agentforce and AI-Assisted Functionality

The project also explores Salesforce Agentforce capabilities to support AI-assisted recruitment information access.

The Agentforce configuration includes:

- General FAQ subagent.
- Answer Questions with Knowledge action.
- Knowledge search integration.
- `streamKnowledgeSearch` functionality.
- Agent reasoning instructions.
- Data Library knowledge source configuration.

This functionality is intended to help users access relevant recruitment information through a conversational interface.

## 15. Project Structure

The project follows the Salesforce DX source format.

```text
SmartCampusRecruitmentCRM/
│
├── force-app/
│   └── main/
│       └── default/
│           ├── classes/
│           ├── triggers/
│           ├── objects/
│           ├── layouts/
│           ├── lwc/
│           ├── permissionsets/
│           ├── tabs/
│           ├── flexipages/
│           ├── contentassets/
│           └── staticresources/
│
├── config/
│
├── scripts/
│   ├── apex/
│   └── sql/
│
├── .gitignore
├── .forceignore
├── package.json
├── sfdx-project.json
├── README.md
└── student-fields.json
```

*Note: The structure above shows the main development folders and representative files. Additional Salesforce metadata may exist in the repository.*

## 16. Testing and Validation

Testing is an important part of the development process.

The project includes:

- Apex unit tests.
- Trigger logic testing.
- Record-sharing validation.
- LWC testing.
- Flow validation.
- Application eligibility testing.
- Dashboard and report access checks.

Individual features should be validated in the Salesforce environment before deployment or demonstration.

## 17. Installation and Setup

### Prerequisites

- Salesforce Developer Edition or another suitable Salesforce org.
- Salesforce CLI.
- Visual Studio Code.
- Salesforce Extension Pack.
- Git.

### Clone the Repository

```bash
git clone https://github.com/sk-shahina123/Smart-Campus-Recruitment-crm.git
```

### Open the Project

```bash
cd Smart-Campus-Recruitment-crm
code .
```

### Authenticate Your Salesforce Org

```bash
sf org login web --alias SmartCampusDev
```

### Deploy the Project

```bash
sf project deploy start --target-org SmartCampusDev
```

**Important:** Deployment depends on the target org's configuration, permissions, dependencies, and available metadata. Review deployment results and resolve any missing dependencies before using the application.

## 18. Advantages

- Centralized recruitment management.
- Reduced manual administrative work.
- Improved student record management.
- Automated eligibility verification.
- Better application tracking.
- Secure record access.
- Organized recruitment information.
- Improved reporting and analytics.
- Extensible Salesforce architecture.

## 19. Limitations

- Requires a configured Salesforce environment.
- Some functionality depends on Salesforce user permissions.
- Data accuracy depends on the quality of imported and maintained records.
- Agentforce functionality depends on the relevant Salesforce setup and availability.
- Reports and dashboards depend on the user's access to underlying records and report folders.

## 20. Future Enhancements

Potential future improvements include:

- Student-facing Experience Cloud portal.
- Employer-facing recruitment portal.
- Advanced AI-powered student-job matching.
- Automated interview scheduling.
- Email and SMS notifications.
- Advanced placement analytics.
- Resume parsing and skill extraction.
- Enhanced recruitment forecasting.
- Integration with external job portals.

## 21. Conclusion

Smart Campus Recruitment CRM demonstrates how Salesforce CRM capabilities can be used to manage and streamline campus recruitment activities.

By combining custom data modeling, declarative automation, Apex development, Lightning Web Components, reporting, dashboards, and AI-assisted functionality, the project provides a structured approach to campus placement management.

The project also demonstrates practical implementation of Salesforce development concepts and provides a foundation for future recruitment management enhancements.

## 22. Author

**Project:** Smart Campus Recruitment CRM  
**Domain:** Salesforce CRM Development  
**Project Type:** B.Tech Academic Capstone Project  
**Repository:** [GitHub – Smart Campus Recruitment CRM](https://github.com/sk-shahina123/Smart-Campus-Recruitment-crm)

---

*Developed as an academic capstone project using Salesforce technologies.*


# Salesforce DX Project

Salesforce DX is a development approach that brings source-driven development, team collaboration, and continuous integration to the Salesforce Platform. Instead of working directly in an org through a web browser, you work with metadata as source files in a local DX project, track changes in version control, and deploy through automated processes.

This project template gets you started with the tools and structure you need to build Salesforce applications using source control, scratch orgs, and the Salesforce CLI.

## Prerequisites

Before you start, make sure you have:

- **Salesforce CLI** - Download from [developer.salesforce.com/tools/salesforcecli](https://developer.salesforce.com/tools/salesforcecli). See [Install Salesforce CLI](https://developer.salesforce.com/docs/atlas.en-us.sfdx_setup.meta/sfdx_setup/sfdx_setup_install_cli.htm) for details.
- **VS Code with Salesforce Extension Pack** - See [Installation Instructions](https://developer.salesforce.com/docs/platform/sfvscode-extensions/guide/install.html) for details. Includes the Agentforce Vibes extension.
- **A development org** - Sign up for a free Developer Edition org [here](https://developer.salesforce.com/signup).
- **Dev Hub enabled** (optional, required to create scratch orgs) - You can enable Dev Hub in your development org under Setup > Dev Hub.  See [Provide Developers Access to Salesforce DX Tools](https://developer.salesforce.com/docs/atlas.en-us.sfdx_dev.meta/sfdx_dev/sfdx_setup_dx_tools.htm).

## Project Structure

Your DX project follows this structure:

- **`force-app/main/default/`** - Your metadata source files live in this default package directory. You can configure additional package directories in the `sfdx-project.json` file.
- **`config/`** - Scratch org definitions and project settings
- **`scripts/`** - Automation scripts for common tasks
- **`sfdx-project.json`** - Project manifest that defines package directories, namespace, API version, and other project-level settings

See [Salesforce DX Project Configuration](https://developer.salesforce.com/docs/atlas.en-us.sfdx_dev.meta/sfdx_dev/sfdx_dev_ws_config.htm).

## Get Started

Ready to start developing? The [Get Started with Salesforce DX](https://developer.salesforce.com/docs/atlas.en-us.sfdx_dev.meta/sfdx_dev/sfdx_dev_get_started_dx.htm) guide walks you through your first project, from creating a scratch org to creating a simple Apex class or LWC to deploying your code to a sandbox.

## Common Salesforce CLI Commands

Here are common CLI commands that you'll use the most:

- `sf org login web`: Authorize an org
- `sf org open`: Open your org in a browser
- `sf org create scratch`: Create a scratch org
- `sf project deploy start`: Deploy metadata to your org
- `sf project retrieve start`: Retrieve metadata from your org
- `sf template generate <artifact>`: Scaffold new components, such as Apex classes and triggers, LWC components, Lightning apps, and more
- `sf apex <command>`: Run Apex tests, run anonymous Apex blocks, and view logs
- `sf data <command>`: Work with test data
- `sf alias <command>`: Manage org aliases
- `sf config <command>`: Configure CLI settings

## Use Agentforce Vibes to Build Lightning Apps

Transform your ideas into custom Lightning apps that extend CRM workflows directly in Lightning Experience. Through natural conversations with Agentforce Vibes, implement custom objects and fields, complex business logic, and dynamic UI components. See [Build a Lightning App Using Agentforce Vibes](https://developer.salesforce.com/docs/platform/einstein-for-devs/guide/lexapp-overview.html).

## Additional Resources

- [Agentforce Vibes Developer Guide](https://developer.salesforce.com/docs/platform/einstein-for-devs/guide/einstein-overview.html)
- [Salesforce CLI Installation Guide](https://developer.salesforce.com/docs/atlas.en-us.sfdx_setup.meta/sfdx_setup/sfdx_setup_intro.htm)
- [Salesforce DX Developer Guide](https://developer.salesforce.com/docs/atlas.en-us.sfdx_dev.meta/sfdx_dev/)
- [Salesforce CLI Command Reference](https://developer.salesforce.com/docs/atlas.en-us.sfdx_cli_reference.meta/sfdx_cli_reference/)
- [Salesforce CLI Plugin Development Guide](https://developer.salesforce.com/docs/platform/salesforce-cli-plugin/guide/conceptual-overview.html)
- [Salesforce VS Code Extensions Documentation](https://developer.salesforce.com/tools/vscode/)

