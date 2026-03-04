package com.java.controller;

import java.util.Arrays;

import org.springframework.http.HttpHeaders;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseCookie;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import com.java.repository.RefreshTokenRepository;
import com.java.utils.security.jwt.JwtUtil;

import jakarta.servlet.http.Cookie;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@RestController
@RequestMapping("/auth")
public class AuthController {
    private final JwtUtil jwtUtil;
    private final RefreshTokenRepository refreshTokenRepository;

    public AuthController(JwtUtil jwtUtil, RefreshTokenRepository refreshTokenRepository) {
        this.jwtUtil = jwtUtil;
        this.refreshTokenRepository = refreshTokenRepository;
    }

    @PostMapping("/refresh")
    public ResponseEntity<?> refresh(HttpServletRequest request, HttpServletResponse response) {
        // 1. 쿠키에서 RT 추출
        String refreshToken = Arrays.stream(request.getCookies() != null ? request.getCookies() : new Cookie[0])
                .filter(c -> "refreshToken".equals(c.getName()))
                .map(Cookie::getValue).findFirst().orElse(null);

        // 2. 검증 및 DB 대조
        if (refreshToken != null && jwtUtil.validateToken(refreshToken)) {
            String username = jwtUtil.extractUsername(refreshToken);
            boolean isExists = refreshTokenRepository.findByMember_MemberId(username)
                    .map(t -> t.getToken().equals(refreshToken)).orElse(false);

            if (isExists) {
                // 3. 신규 AT 발급 (쿠키)
                String newAt = jwtUtil.generateAccessToken(username);
                ResponseCookie atCookie = ResponseCookie.from("accessToken", newAt)
                        .httpOnly(true).path("/").maxAge(jwtUtil.getAccessTokenTimeSeconds()).sameSite("Lax").build();

                response.addHeader(HttpHeaders.SET_COOKIE, atCookie.toString());
                return ResponseEntity.ok().body("{\"success\": true}");
            }
        }
        return ResponseEntity.status(HttpStatus.UNAUTHORIZED).build();
    }
}