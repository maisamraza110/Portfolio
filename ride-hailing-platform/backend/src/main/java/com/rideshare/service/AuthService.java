package com.rideshare.service;

import com.rideshare.dto.AuthRequest;
import com.rideshare.dto.AuthResponse;
import com.rideshare.entity.Role;
import com.rideshare.entity.User;
import com.rideshare.repository.UserRepository;
import com.rideshare.security.JwtService;
import jakarta.persistence.EntityNotFoundException;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;

@Service
public class AuthService {
    private final UserRepository userRepository;
    private final PasswordEncoder passwordEncoder;
    private final JwtService jwtService;

    public AuthService(UserRepository userRepository, PasswordEncoder passwordEncoder, JwtService jwtService) {
        this.userRepository = userRepository;
        this.passwordEncoder = passwordEncoder;
        this.jwtService = jwtService;
    }

    public AuthResponse registerCustomer(AuthRequest request) {
        User user = userRepository.save(User.builder().email(request.email()).password(passwordEncoder.encode(request.password())).role(Role.CUSTOMER).build());
        return new AuthResponse(jwtService.generateToken(user.getEmail(), user.getRole().name()), user.getRole().name());
    }

    public AuthResponse login(AuthRequest request) {
        User user = userRepository.findByEmail(request.email()).orElseThrow(EntityNotFoundException::new);
        if (!passwordEncoder.matches(request.password(), user.getPassword())) throw new IllegalArgumentException("Invalid credentials");
        return new AuthResponse(jwtService.generateToken(user.getEmail(), user.getRole().name()), user.getRole().name());
    }
}
