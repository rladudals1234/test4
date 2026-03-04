package com.java.utils.security.jwt;

import java.nio.charset.StandardCharsets;
import java.util.Date;

import javax.crypto.SecretKey;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Component;

import io.jsonwebtoken.Jwts;
import io.jsonwebtoken.security.Keys;

@Component
public class JwtUtil {
	//private final SecretKey signKey = Keys.hmacShaKeyFor("your-sign-secret-key-32-chars-long!!".getBytes());
    //private final SecretKey encKey = Keys.hmacShaKeyFor("your-enc-key-32-chars-exactly-!!!".getBytes());
    private final SecretKey signKey;
    private final SecretKey encKey;
    private final long ACCESS_TIME; // 15분
    private final long REFRESH_TIME; // 7일

    public JwtUtil(
            @Value("${jwt.secret.sign}") String signSecret,
            @Value("${jwt.secret.encrypt}") String encSecret,
            @Value("${jwt.access-time}") long accessTime,
            @Value("${jwt.refresh-time}") long refreshTime
        ) {
            this.signKey = Keys.hmacShaKeyFor(signSecret.getBytes(StandardCharsets.UTF_8));
            //this.encKey = Keys.hmacShaKeyFor(encSecret.getBytes(StandardCharsets.UTF_8));
            this.encKey = new javax.crypto.spec.SecretKeySpec(encSecret.getBytes(StandardCharsets.UTF_8), "AES");
            this.ACCESS_TIME = accessTime;
            this.REFRESH_TIME = refreshTime;
        }

    public long getAccessTokenTimeSeconds() {
        return ACCESS_TIME / 1000; // ms -> sec 변환
    }

    public long getRefreshTokenTimeSeconds() {
        return REFRESH_TIME / 1000; // ms -> sec 변환
    }

    public String generateAccessToken(String username) {
        return createJweToken(username, ACCESS_TIME);
    }

    public String generateRefreshToken(String username) {
        return createJweToken(username, REFRESH_TIME);
    }

    public boolean validateToken(String jwe) {
        try {
            Jwts.parser()
                .verifyWith(signKey)
                .decryptWith(encKey)
                .build()
                .parseEncryptedClaims(jwe);
            return true;
        } catch (Exception e) {
            return false; // 만료되었거나 변조됨
        }
    }

    // 모든 토큰 생성 로직을 JWE로 통일
    private String createJweToken(String username, long expireTime) {
        return Jwts.builder()
                .subject(username)
                .issuedAt(new Date())
                .expiration(new Date(System.currentTimeMillis() + expireTime))
                .encryptWith(encKey, Jwts.ENC.A256GCM) // 암호화 (JWE 핵심)
                //.signWith(signKey) // 서명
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
