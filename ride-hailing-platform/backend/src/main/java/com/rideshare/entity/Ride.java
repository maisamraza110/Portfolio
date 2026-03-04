package com.rideshare.entity;

import jakarta.persistence.*;
import lombok.*;
import java.math.BigDecimal;
import java.time.OffsetDateTime;

@Entity @Table(name = "rides")
@Getter @Setter @NoArgsConstructor @AllArgsConstructor @Builder
public class Ride {
    @Id @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    private Long customerId;
    private Long driverId;
    private String pickupLat;
    private String pickupLng;
    private String dropoffLat;
    private String dropoffLng;
    private BigDecimal fare;
    @Enumerated(EnumType.STRING)
    private RideStatus status;
    private OffsetDateTime createdAt;
}
