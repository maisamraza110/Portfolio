package com.rideshare.controller;

import com.rideshare.dto.RideRequest;
import com.rideshare.entity.Ride;
import com.rideshare.entity.RideStatus;
import com.rideshare.service.RideService;
import jakarta.validation.Valid;
import org.springframework.security.core.Authentication;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/rides")
public class RideController {
    private final RideService rideService;
    public RideController(RideService rideService) { this.rideService = rideService; }

    @PostMapping
    public Ride create(@Valid @RequestBody RideRequest request, Authentication authentication) {
        return rideService.createRide(1L, request);
    }

    @PutMapping("/{rideId}/status/{status}")
    public Ride transition(@PathVariable Long rideId, @PathVariable RideStatus status) {
        return rideService.transition(rideId, status);
    }
}
