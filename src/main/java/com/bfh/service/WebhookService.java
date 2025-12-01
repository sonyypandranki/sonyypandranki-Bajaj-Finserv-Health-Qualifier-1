package com.bfh.service;

import com.bfh.dto.SubmissionRequest;
import com.bfh.dto.WebhookRequest;
import com.bfh.dto.WebhookResponse;
import org.springframework.http.*;
import org.springframework.stereotype.Service;
import org.springframework.web.client.RestTemplate;

@Service
public class WebhookService {

    private final RestTemplate restTemplate;
    private static final String GENERATE_WEBHOOK_URL = "https://bfhldevapigw.healthrx.co.in/hiring/generateWebhook/JAVA";
    private static final String SUBMIT_WEBHOOK_URL = "https://bfhldevapigw.healthrx.co.in/hiring/testWebhook/JAVA";

    public WebhookService(RestTemplate restTemplate) {
        this.restTemplate = restTemplate;
    }

    public WebhookResponse generateWebhook(String name, String regNo, String email) {
        HttpHeaders headers = new HttpHeaders();
        headers.setContentType(MediaType.APPLICATION_JSON);

        WebhookRequest request = new WebhookRequest(name, regNo, email);
        HttpEntity<WebhookRequest> entity = new HttpEntity<>(request, headers);

        ResponseEntity<WebhookResponse> response = restTemplate.exchange(
                GENERATE_WEBHOOK_URL,
                HttpMethod.POST,
                entity,
                WebhookResponse.class
        );

        return response.getBody();
    }

    public void submitFinalQuery(String webhookUrl, String accessToken, String finalQuery) {
        HttpHeaders headers = new HttpHeaders();
        headers.setContentType(MediaType.APPLICATION_JSON);
        headers.setBearerAuth(accessToken);

        SubmissionRequest request = new SubmissionRequest(finalQuery);
        HttpEntity<SubmissionRequest> entity = new HttpEntity<>(request, headers);

        try {
            // Use the webhook URL received from the generateWebhook response
            String submitUrl = webhookUrl != null ? webhookUrl : SUBMIT_WEBHOOK_URL;
            System.out.println("Submitting to: " + submitUrl);
            
            ResponseEntity<String> response = restTemplate.exchange(
                    submitUrl,
                    HttpMethod.POST,
                    entity,
                    String.class
            );
            System.out.println("Submission successful: " + response.getStatusCode());
            System.out.println("Response: " + response.getBody());
        } catch (Exception e) {
            System.err.println("Error submitting final query: " + e.getMessage());
            e.printStackTrace();
        }
    }
}

