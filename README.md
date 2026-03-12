# DANPSS Setup Instructions (Windows Command Line)

Since you are using the command line and do not have MySQL or Tomcat installed, please follow these steps to set up your environment and run the DANPSS application.

## Prerequisites Installation

### 1. Install Java Development Kit (JDK)
1. Download JDK 17 (or 11+) from [Oracle](https://www.oracle.com/java/technologies/downloads/) or [Eclipse Adoptium](https://adoptium.net/).
2. Run the installer.
3. Once installed, verify by opening a new Command Prompt and typing: `java -version` and `javac -version`.

### 2. Install Apache Maven (For Building)
Maven will download all required libraries (like Servlet API and MySQL Connector) and build your project automatically.
1. Download the "Binary zip archive" from the [Maven Downloads Page](https://maven.apache.org/download.cgi).
2. Extract the zip file to `C:\apache-maven`.
3. Add Maven to your system PATH:
   - Press Win + S, type "Environment Variables", and click "Edit the system environment variables".
   - Click "Environment Variables...".
   - Under "System variables", find `Path` and edit it.
   - Add a new entry: `C:\apache-maven\bin`.
4. Verify by opening a new Command Prompt and typing: `mvn -version`.

### 3. Install MySQL Server & Create Database
The easiest way to get MySQL on Windows is via **XAMPP** (which includes MySQL).
1. Download XAMPP from [Apache Friends](https://www.apachefriends.org/index.html).
2. Install XAMPP (you only need the MySQL module, but default is fine).
3. Open the **XAMPP Control Panel** and click "Start" next to **MySQL**.
4. To create the database and tables:
   - Open Command Prompt.
   - Log into MySQL: `C:\xampp\mysql\bin\mysql.exe -u root`
   - Run the initial schema: `source C:\Users\micro\Documents\DANPSS\database\schema.sql;`

### 4. Install Apache Tomcat 9 (Web Server)
We use Tomcat 9 because it supports Java EE 8 (which uses `javax.servlet` packages).
1. Go to the [Tomcat 9 Downloads Page](https://tomcat.apache.org/download-90.cgi).
2. Under "Core", download the "64-bit Windows zip" or "32-bit/64-bit Windows Service Installer". The zip is easiest.
3. Extract it to `C:\apache-tomcat-9`.

## Building and Running the Project

1. Open Command Prompt and navigate to the project root:
   ```cmd
   cd C:\Users\micro\Documents\DANPSS
   ```
2. Build the project into a standard web application archive (.war) using Maven:
   ```cmd
   mvn clean package
   ```
3. Copy the compiled WAR file to Tomcat:
   ```cmd
   copy target\danpss.war C:\apache-tomcat-9\webapps\
   ```
4. Start Tomcat:
   ```cmd
   C:\apache-tomcat-9\bin\startup.bat
   ```
   *(A new Tomcat window will open, showing server logs).*
5. Open your web browser and go to:
   **http://localhost:8080/danpss**

To stop the server, run:
`C:\apache-tomcat-9\bin\shutdown.bat`
