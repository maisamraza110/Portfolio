package com.rideshare.service;

import com.rideshare.dto.RideRequest;
import com.rideshare.entity.Ride;
import com.rideshare.entity.RideStatus;
import com.rideshare.repository.RideRepository;
import org.springframework.messaging.simp.SimpMessagingTemplate;
import org.springframework.stereotype.Service;

import java.math.BigDecimal;
import java.time.OffsetDateTime;

@Service
public class RideService {
    private final RideRepository rideRepository;
    private final PricingService pricingService;
    private final MatchingService matchingService;
    private final SimpMessagingTemplate messagingTemplate;

    public RideService(RideRepository rideRepository, PricingService pricingService, MatchingService matchingService, SimpMessagingTemplate messagingTemplate) {
        this.rideRepository = rideRepository;
        this.pricingService = pricingService;
        this.matchingService = matchingService;
        this.messagingTemplate = messagingTemplate;
    }

    public Ride createRide(Long customerId, RideRequest request) {
        String driver = matchingService.findNearestDriver(Double.parseDouble(request.pickupLat()), Double.parseDouble(request.pickupLng()));
        BigDecimal fare = pricingService.estimate(7.5, 1.0);
        Ride ride = rideRepository.save(Ride.builder().customerId(customerId).driverId(driver == null ? null : Long.parseLong(driver)).pickupLat(request.pickupLat()).pickupLng(request.pickupLng()).dropoffLat(request.dropoffLat()).dropoffLng(request.dropoffLng()).fare(fare).status(driver == null ? RideStatus.CREATED : RideStatus.ASSIGNED).createdAt(OffsetDateTime.now()).build());
        messagingTemplate.convertAndSend("/topic/rides/" + ride.getId(), ride);
        return ride;
    }

    public Ride transition(Long rideId, RideStatus nextState) {
        Ride ride = rideRepository.findById(rideId).orElseThrow();
        ride.setStatus(nextState);
        Ride updated = rideRepository.save(ride);
        messagingTemplate.convertAndSend("/topic/rides/" + rideId, updated);
        return updated;
    }
}
