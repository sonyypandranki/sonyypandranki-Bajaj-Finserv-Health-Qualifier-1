package com.bfh.runner;

import com.bfh.dto.WebhookResponse;
import com.bfh.service.FileService;
import com.bfh.service.SqlService;
import com.bfh.service.WebhookService;
import org.springframework.boot.CommandLineRunner;
import org.springframework.stereotype.Component;

@Component
public class StartupRunner implements CommandLineRunner {

    private final WebhookService webhookService;
    private final FileService fileService;
    private final SqlService sqlService;

    // User details
    private static final String NAME = "P.Sony";
    private static final String REG_NO = "22BCE9126";
    private static final String EMAIL = "pandrankisony@gmail.com";

    public StartupRunner(WebhookService webhookService, FileService fileService, SqlService sqlService) {
        this.webhookService = webhookService;
        this.fileService = fileService;
        this.sqlService = sqlService;
    }

    @Override
    public void run(String... args) throws Exception {
        System.out.println("========================================");
        System.out.println("BFH Qualifier Solution - Starting...");
        System.out.println("========================================");

        try {
            // Step 1: Generate webhook
            System.out.println("\n[Step 1] Generating webhook...");
            WebhookResponse webhookResponse = webhookService.generateWebhook(NAME, REG_NO, EMAIL);
            
            if (webhookResponse == null || webhookResponse.getWebhook() == null || webhookResponse.getAccessToken() == null) {
                System.err.println("Error: Failed to generate webhook or invalid response");
                return;
            }

            System.out.println("Webhook URL: " + webhookResponse.getWebhook());
            System.out.println("Access Token received: " + (webhookResponse.getAccessToken() != null ? "Yes" : "No"));

            // Step 2: Determine SQL question based on regNo
            System.out.println("\n[Step 2] Determining SQL question...");
            String sqlFileName = sqlService.getSqlFileName(REG_NO);
            boolean isEven = sqlService.isEvenRegNo(REG_NO);
            System.out.println("Registration Number: " + REG_NO);
            System.out.println("Last two digits: " + REG_NO.substring(REG_NO.length() - 2));
            System.out.println("Is Even: " + isEven);
            System.out.println("SQL File: " + sqlFileName);

            // Step 3: Read SQL query from file
            System.out.println("\n[Step 3] Reading SQL query from " + sqlFileName + "...");
            String finalQuery = fileService.readSqlFromFile(sqlFileName);
            System.out.println("SQL Query loaded successfully");
            System.out.println("Query preview (first 200 chars): " + 
                (finalQuery.length() > 200 ? finalQuery.substring(0, 200) + "..." : finalQuery));

            // Step 4: Save result locally
            System.out.println("\n[Step 4] Saving submission result locally...");
            fileService.saveSubmissionResult(REG_NO, finalQuery);

            // Step 5: Submit final query
            System.out.println("\n[Step 5] Submitting final query to webhook...");
            webhookService.submitFinalQuery(
                webhookResponse.getWebhook(),
                webhookResponse.getAccessToken(),
                finalQuery
            );

            System.out.println("\n========================================");
            System.out.println("Workflow completed successfully!");
            System.out.println("========================================");

        } catch (Exception e) {
            System.err.println("Error during workflow execution: " + e.getMessage());
            e.printStackTrace();
        }
    }
}

