# Eclipse Setup Guide

## Step-by-Step Instructions

### 1. Open Eclipse
- Launch Eclipse IDE from your system

### 2. Import Maven Project
- Go to: **File** → **Import**
- In the Import wizard, expand **Maven** folder
- Select **Existing Maven Projects**
- Click **Next**

### 3. Select Project Directory
- Click **Browse** next to "Root Directory"
- Navigate to: `C:\Users\SONY\OneDrive\Desktop\Bajaj`
- Select the folder and click **OK**
- Eclipse should detect the `pom.xml` file
- Click **Finish**

### 4. Wait for Maven Import
- Eclipse will automatically:
  - Download all Maven dependencies
  - Configure the project
  - Build the project
- This may take a few minutes on first import
- Watch the progress in the bottom-right corner

### 5. Configure Java Version (IMPORTANT)
⚠️ **Your system has Java 8, but this project requires Java 17**

**Option A: If you have Java 17 installed:**
- Right-click project → **Properties**
- Go to **Java Build Path** → **Libraries**
- Remove JRE System Library
- Click **Add Library** → **JRE System Library** → **Next**
- Select **Workspace default JRE** (should be Java 17) or **Alternate JRE** → Browse to Java 17
- Click **Finish** → **Apply and Close**

**Option B: If you need to install Java 17:**
- Download from: https://adoptium.net/ (Eclipse Temurin)
- Install Java 17
- Restart Eclipse
- Then follow Option A steps

### 6. Run the Application
- Navigate to: `src/main/java/com/bfh/BfhSolutionApplication.java`
- Right-click on `BfhSolutionApplication.java`
- Select **Run As** → **Java Application**
- OR click the green "Run" button in the toolbar

### 7. View Output
- The application will automatically:
  1. Generate webhook
  2. Load SQL query from `even.sql`
  3. Save results to `submission-result.txt`
  4. Submit to webhook endpoint
- Check the **Console** tab at the bottom for output

## Troubleshooting

### Issue: "Java version mismatch"
- **Solution**: Follow Step 5 above to configure Java 17

### Issue: "Maven dependencies not downloading"
- **Solution**: 
  - Right-click project → **Maven** → **Update Project**
  - Check "Force Update of Snapshots/Releases"
  - Click **OK**

### Issue: "Build errors"
- **Solution**: 
  - Right-click project → **Maven** → **Update Project**
  - Project → **Clean** → Select your project → **Clean**

### Issue: "Cannot find main class"
- **Solution**: 
  - Right-click `BfhSolutionApplication.java`
  - Run As → **Spring Boot App** (if available)
  - OR Run As → **Java Application**

## Expected Output

When you run the application, you should see:

```
========================================
BFH Qualifier Solution - Starting...
========================================

[Step 1] Generating webhook...
Webhook URL: https://...
Access Token received: Yes

[Step 2] Determining SQL question...
Registration Number: 22BCE9126
Last two digits: 26
Is Even: true
SQL File: even.sql

[Step 3] Reading SQL query from even.sql...
SQL Query loaded successfully

[Step 4] Saving submission result locally...
Submission result saved to submission-result.txt

[Step 5] Submitting final query to webhook...
Submission successful: 200 OK

========================================
Workflow completed successfully!
========================================
```

## Files Generated

After running, you'll find:
- `submission-result.txt` in the project root directory
- Contains: regNo, resolvedAt timestamp, and finalQuery

## Next Steps

1. ✅ Verify the application ran successfully
2. ✅ Check `submission-result.txt` for the output
3. ✅ Submit your solution via: https://forms.office.com/r/WFzAwgbNQb

