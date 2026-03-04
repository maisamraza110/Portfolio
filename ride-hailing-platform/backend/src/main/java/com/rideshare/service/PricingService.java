package com.rideshare.service;

import org.springframework.stereotype.Service;
import java.math.BigDecimal;

@Service
public class PricingService {
    public BigDecimal estimate(double distanceKm, double demandMultiplier) {
        return BigDecimal.valueOf((2.0 + (distanceKm * 1.5)) * demandMultiplier);
    }
}
