package com.bfh.service;

import org.springframework.core.io.ClassPathResource;
import org.springframework.stereotype.Service;
import org.springframework.util.StreamUtils;

import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.time.ZonedDateTime;
import java.time.format.DateTimeFormatter;

@Service
public class FileService {

    public void saveSubmissionResult(String regNo, String finalQuery) throws IOException {
        String timestamp = ZonedDateTime.now().format(DateTimeFormatter.ISO_INSTANT);
        String content = "regNo=" + regNo + "\n" +
                        "resolvedAt=" + timestamp + "\n" +
                        "finalQuery=\n" + finalQuery;

        Files.write(Paths.get("submission-result.txt"), content.getBytes());
        System.out.println("Submission result saved to submission-result.txt");
    }

    public String readSqlFromFile(String filename) throws IOException {
        ClassPathResource resource = new ClassPathResource(filename);
        return StreamUtils.copyToString(resource.getInputStream(), StandardCharsets.UTF_8);
    }
}

