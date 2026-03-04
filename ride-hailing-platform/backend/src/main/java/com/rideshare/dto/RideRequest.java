package com.rideshare.dto;

import jakarta.validation.constraints.NotBlank;

public record RideRequest(@NotBlank String pickupLat, @NotBlank String pickupLng, @NotBlank String dropoffLat, @NotBlank String dropoffLng) {}
