# BFH Qualifier Solution - Java

This Spring Boot application automatically executes a workflow on startup to solve and submit an SQL problem for the BFH hiring qualifier.

## 📋 Project Details

- **Name**: P.Sony
- **Registration Number**: 22BCE9126
- **Email**: pandrankisony@gmail.com
- **Question Assigned**: Question 2 (Even registration number)

## 🏗️ Project Structure

```
.
├── pom.xml
├── README.md
├── src/
│   └── main/
│       ├── java/
│       │   └── com/
│       │       └── bfh/
│       │           ├── BfhSolutionApplication.java
│       │           ├── dto/
│       │           │   ├── SubmissionRequest.java
│       │           │   ├── WebhookRequest.java
│       │           │   └── WebhookResponse.java
│       │           ├── runner/
│       │           │   └── StartupRunner.java
│       │           └── service/
│       │               ├── FileService.java
│       │               ├── SqlService.java
│       │               └── WebhookService.java
│       └── resources/
│           ├── application.properties
│           ├── even.sql
│           └── odd.sql
└── target/
    └── bfh-solution.jar
```

## 🚀 How It Works

The application uses Spring Boot's `CommandLineRunner` to automatically execute the following workflow on startup:

1. **Generate Webhook**: Sends a POST request to generate a webhook URL and access token
2. **Determine Question**: Checks the last two digits of the registration number (26 = even → Question 2)
3. **Load SQL Query**: Reads the SQL solution from `src/main/resources/even.sql`
4. **Save Locally**: Writes the submission result to `submission-result.txt`
5. **Submit Answer**: Posts the final SQL query to the webhook URL with JWT authorization

## 📦 Prerequisites

- Java 17 or higher
- Maven 3.6 or higher

## 🔧 Building the Application

```bash
mvn clean package
```

This will create a JAR file at `target/bfh-solution.jar`.

## ▶️ Running the Application

```bash
java -jar target/bfh-solution.jar
```

The application will automatically:
- Generate the webhook
- Load and execute the SQL solution
- Save results locally
- Submit the answer

## 📝 SQL Solution

The SQL solution for Question 2 is stored in `src/main/resources/even.sql`. 

**Note**: Please review the PDF question and update the SQL query in `even.sql` with your actual solution before building the final JAR.

## 📄 Output Files

After execution, the application creates:
- `submission-result.txt`: Contains registration number, timestamp, and final SQL query

## 🔍 Key Components

### StartupRunner
- Implements `CommandLineRunner` to execute workflow on startup
- Orchestrates the entire process

### WebhookService
- Handles HTTP communication with the BFH API
- Generates webhook and submits final query

### FileService
- Reads SQL files from resources
- Saves submission results locally

### SqlService
- Determines which SQL question to solve based on registration number

## ⚙️ Configuration

User details are configured in `StartupRunner.java`:
- Name: P.Sony
- Registration Number: 22BCE9126
- Email: pandrankisony@gmail.com

## 📤 Submission

To submit your solution:

1. Ensure your GitHub repository is public
2. Update `even.sql` with your final SQL solution
3. Build the JAR: `mvn clean package`
4. Test the application: `java -jar target/bfh-solution.jar`
5. Submit using the form: https://forms.office.com/r/WFzAwgbNQb

Include in your submission:
- ✅ Public GitHub repository link
- ✅ Source code
- ✅ Final JAR file (raw downloadable link)
- ✅ Final SQL query
- ✅ Project README

## 🐛 Troubleshooting

- **Connection errors**: Ensure you have internet connectivity
- **File not found**: Make sure `even.sql` exists in `src/main/resources/`
- **Build errors**: Verify Java 17+ and Maven are installed correctly

## 📚 Technologies Used

- Spring Boot 3.2.0
- Spring Web (RestTemplate)
- Jackson (JSON processing)
- Maven (Build tool)

## 📄 License

This project is created for the BFH hiring qualifier assessment.

