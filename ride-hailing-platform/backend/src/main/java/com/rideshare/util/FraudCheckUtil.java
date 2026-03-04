package com.rideshare.util;

import org.springframework.stereotype.Component;

@Component
public class FraudCheckUtil {
    public boolean isSuspicious(double distanceKm, int ridesToday) {
        return distanceKm > 200 || ridesToday > 30;
    }
}
