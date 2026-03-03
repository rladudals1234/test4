package com.java.utils.security.jwt;

import java.util.Date;

import javax.crypto.SecretKey;

import org.springframework.stereotype.Component;

import io.jsonwebtoken.Jwts;
import io.jsonwebtoken.security.Keys;

@Component
public class JwtUtil {
	private final SecretKey signKey = Keys.hmacShaKeyFor("your-sign-secret-key-32-chars-long!!".getBytes());
    private final SecretKey encKey = Keys.hmacShaKeyFor("your-enc-key-32-chars-exactly-!!!".getBytes());
    private final long ACCESS_TIME = 1000 * 60 * 15; // 15분
    private final long REFRESH_TIME = 1000 * 60 * 60 * 24 * 7; // 7일

    public String generateAccessToken(String username) {
        return createJweToken(username, ACCESS_TIME);
    }

    public String generateRefreshToken(String username) {
        return createJweToken(username, REFRESH_TIME);
    }

    // 모든 토큰 생성 로직을 JWE로 통일
    private String createJweToken(String username, long expireTime) {
        return Jwts.builder()
                .subject(username)
                .issuedAt(new Date())
                .expiration(new Date(System.currentTimeMillis() + expireTime))
                .encryptWith(encKey, Jwts.ENC.A256GCM) // 암호화 (JWE 핵심)
                .signWith(signKey) // 서명
                .compact();
    }

    public String extractUsername(String jwe) {
        try {
            return Jwts.parser()
                    .verifyWith(signKey)    // 1. 서명 검증
                    .decryptWith(encKey)   // 2. 복호화
                    .build()
                    .parseEncryptedClaims(jwe) // JWE 파싱
                    .getPayload()
                    .getSubject();
        } catch (Exception e) {
            // 토큰이 유효하지 않거나 변조된 경우 에러 처리
            return null;
        }
    }
}
