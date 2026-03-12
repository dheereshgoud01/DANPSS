# SESSION 1 OUTPUT
## DIGITAL ALUMNI NETWORKING & PLACEMENT SUPPORT SYSTEM (DANPSS)

### 1. Problem Statement
Many engineering institutions struggle with disjointed alumni networks and suboptimal placement support, resulting in missed mentorship and career opportunities for current students. Current communication often relies on ad-hoc social media groups or outdated spreadsheets, meaning students lack structured access to alumni referrals, resume guidance, or interview preparation. Data gaps make it difficult for Placement Officers to track alumni career progression and leverage those connections for ongoing placement drives. The Digital Alumni Networking & Placement Support System (DANPSS) aims to solve these challenges by providing a centralized, role-based platform bridging the gap between students and alumni. It will facilitate seamless mentorship pairing, streamline job and internship referrals directly from alumni, and empower placement officers with actionable analytics and structured data management to improve the overall employability of graduating students.

### 2. Stakeholders
- **Students (B.Tech 2nd Year & beyond):** Seek mentorship, internships, and job referrals.
- **Alumni:** Provide industry insights, refer students to job openings, and act as mentors.
- **Placement Officers (POs):** Manage placement drives, track metrics, and oversee student-alumni interactions.
- **Faculty:** May guide students or track their placement progression.
- **Admin:** Manages system configuration, user access, and data security.

### 3. Core Entities Required for DANPSS
- **User (Base Entity):** Base authentication and authorization data.
- **Student Profile:** Academic details, skills, graduation year, resume.
- **Alumni Profile:** Graduation year, current company, job role, industry, availability for mentorship.
- **Job/Internship Posting:** Title, description, company, required skills, poster ID (Alumni/PO).
- **Application:** Link between a Student and a Job Posting, including status.
- **Mentorship Request:** Link between a Student and Alumni covering request status and topics.
- **Placement Record:** Final placement outcome details (Company, package, role).
