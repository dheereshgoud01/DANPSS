# SESSION 2 OUTPUT
## ER Modeling & Database Design

### 1. Identify Attributes
- **Alumni**: UserID, Name, Email, Graduation Year, Company, Designation, Industry, LinkedIn, Mentorship Availability.
- **Student**: UserID, Name, Email, Roll Number, Department, Batch Year, CGPA, Skills, Resume.
- **Job/Internship**: JobID, PostedBy, Title, Company, Type, Description, Required Skills, Eligibility, Location.
- **Application**: ApplicationID, JobID, StudentID, Status, AppliedDate.
- **Mentorship**: MentorshipID, StudentID, AlumniID, Status, Message, RequestedDate.

### 2. ER Model Summary (Mapping for diagrams.net)
- **Entities**: Users, Student_Profiles, Alumni_Profiles, Jobs, Applications, Mentorships, Placement_Records.
- **Relationships**:
  - User `1:1` Student_Profile (ISA Relationship)
  - User `1:1` Alumni_Profile (ISA Relationship)
  - User (Alumni/PO) `1:N` Jobs (Posts)
  - Student `1:N` Applications (Applies for)
  - Job `1:N` Applications (Receives)
  - Student `N:M` Alumni (Requests Mentorship via Mentorships intersection entity)
  - Student `1:1` Placement_Record (Secures placement)

### 3. Normalization Up to 3NF
The implemented `schema.sql` is normalized up to the Third Normal Form (3NF):
- **1NF**: All attributes contain atomic values (Except `skills` which is sometimes stored as comma-separated for simple applications, but conceptually singular in application scope). Each record has a primary key.
- **2NF**: It is in 1NF and all non-key attributes are fully functional dependent on the primary key. We separated `users` from `student_profiles` and `alumni_profiles` so that base attributes like `email` and `password` depend purely on `user_id`.
- **3NF**: It is in 2NF and there are no transitive functional dependencies. No non-key attribute depends on another non-key attribute. For instance, the `company_placed` in `placement_records` depends only on `record_id`, rather than being stored redundantly in the `student_profiles` table where it would cause null anomalies before a student is placed.
