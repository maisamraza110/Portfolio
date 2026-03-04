package com.rideshare.controller;

import com.rideshare.dto.AuthRequest;
import com.rideshare.dto.AuthResponse;
import com.rideshare.service.AuthService;
import jakarta.validation.Valid;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/auth")
public class AuthController {
    private final AuthService authService;
    public AuthController(AuthService authService) { this.authService = authService; }

    @PostMapping("/register/customer")
    public AuthResponse register(@Valid @RequestBody AuthRequest request) { return authService.registerCustomer(request); }

    @PostMapping("/login")
    public AuthResponse login(@Valid @RequestBody AuthRequest request) { return authService.login(request); }
}
