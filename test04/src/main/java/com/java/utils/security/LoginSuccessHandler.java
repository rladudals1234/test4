package com.java.utils.security;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.Authentication;
import org.springframework.security.web.authentication.AuthenticationSuccessHandler;

import com.java.dto.Member;
import com.java.dto.RefreshToken;
import com.java.repository.MemberRepository;
import com.java.repository.RefreshTokenRepository;
import com.java.utils.security.jwt.JwtUtil;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import tools.jackson.databind.ObjectMapper;

import java.io.IOException;
import java.util.HashMap;
import java.util.Map;

public class LoginSuccessHandler implements AuthenticationSuccessHandler {
	private final ObjectMapper objectMapper = new ObjectMapper();

	@Autowired
	private MemberRepository memberRepository;

	@Autowired
	private RefreshTokenRepository refreshTokenRepository;

	@Autowired
	private JwtUtil jwtUtil;

    @Override
    public void onAuthenticationSuccess(HttpServletRequest request,
                                        HttpServletResponse response,
                                        Authentication authentication) throws IOException {
        // 로그인 성공 후 메시지나 redirect 처리
    	response.setStatus(HttpServletResponse.SC_OK);
    	response.setContentType("application/json;charset=UTF-8");

    	String username = authentication.getName();		//id
    	Member member = memberRepository.findById(username).orElse(null);

    	String accessToken = jwtUtil.generateAccessToken(username);
        String refreshToken = jwtUtil.generateRefreshToken(username);

        // DB에 Refresh Token 저장 (이미 있으면 업데이트)
        refreshTokenRepository.findByMember_MemberId(username)
            .ifPresentOrElse(
                t -> t.updateToken(refreshToken),
                () -> refreshTokenRepository.save(new RefreshToken(member, refreshToken))
            );

        // 리액트로 토큰 전달
        response.getWriter().write("{\"accessToken\":\"" + accessToken + "\", \"refreshToken\":\"" + refreshToken + "\"}");

        Map<String, Object> data = new HashMap<>();
        data.put("success", true);
        data.put("message", "로그인 성공");
        objectMapper.writeValue(response.getWriter(), data);
    }
}