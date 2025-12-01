package com.bfh.service;

import org.springframework.stereotype.Service;

@Service
public class SqlService {

    public boolean isEvenRegNo(String regNo) {
        if (regNo == null || regNo.length() < 2) {
            return false;
        }
        String lastTwoDigits = regNo.substring(regNo.length() - 2);
        int lastTwo = Integer.parseInt(lastTwoDigits);
        return lastTwo % 2 == 0;
    }

    public String getSqlFileName(String regNo) {
        return isEvenRegNo(regNo) ? "even.sql" : "odd.sql";
    }
}

