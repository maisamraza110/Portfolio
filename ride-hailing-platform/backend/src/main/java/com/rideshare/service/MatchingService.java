package com.rideshare.service;

import org.springframework.data.redis.core.RedisTemplate;
import org.springframework.data.redis.connection.RedisGeoCommands;
import org.springframework.stereotype.Service;

@Service
public class MatchingService {
    private final RedisTemplate<String, Object> redisTemplate;
    public MatchingService(RedisTemplate<String, Object> redisTemplate) { this.redisTemplate = redisTemplate; }

    public void updateDriverLocation(Long driverId, double lat, double lng) {
        redisTemplate.opsForGeo().add("driver_locations", new org.springframework.data.geo.Point(lng, lat), driverId.toString());
    }

    public String findNearestDriver(double lat, double lng) {
        var res = redisTemplate.opsForGeo().radius("driver_locations", new org.springframework.data.redis.connection.RedisGeoCommands.Circle(new org.springframework.data.geo.Point(lng, lat), new org.springframework.data.geo.Distance(5, RedisGeoCommands.DistanceUnit.KILOMETERS)));
        return res == null || res.getContent().isEmpty() ? null : res.getContent().get(0).getContent().getName();
    }
}
