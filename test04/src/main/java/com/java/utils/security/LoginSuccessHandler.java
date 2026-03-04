package com.java.utils.security;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpHeaders;
import org.springframework.http.ResponseCookie;
import org.springframework.security.core.Authentication;
import org.springframework.security.web.authentication.AuthenticationSuccessHandler;
import org.springframework.stereotype.Component;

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

@Component
public class LoginSuccessHandler implements AuthenticationSuccessHandler {
	private final ObjectMapper objectMapper = new ObjectMapper();

	private final MemberRepository memberRepository;

	private final RefreshTokenRepository refreshTokenRepository;

	private final JwtUtil jwtUtil;

	public LoginSuccessHandler(MemberRepository memberRepository,
            RefreshTokenRepository refreshTokenRepository,
            JwtUtil jwtUtil) {
		this.memberRepository = memberRepository;
		this.refreshTokenRepository = refreshTokenRepository;
		this.jwtUtil = jwtUtil;
	}

    @Override
    public void onAuthenticationSuccess(HttpServletRequest request,
                                        HttpServletResponse response,
                                        Authentication authentication) throws IOException {
        // 로그인 성공 후 메시지나 redirect 처리
    	response.setStatus(HttpServletResponse.SC_OK);
    	response.setContentType("application/json;charset=UTF-8");

    	String username = authentication.getName();		//id
    	Member member = memberRepository.findById(username).orElseGet(()->{return null;});

    	String accessToken = jwtUtil.generateAccessToken(username);
        String refreshToken = jwtUtil.generateRefreshToken(username);

        // DB에 Refresh Token 저장 (이미 있으면 업데이트)
        refreshTokenRepository.findByMember_MemberId(username)
            .ifPresentOrElse(
                t -> t.updateToken(refreshToken),
                () -> refreshTokenRepository.save(new RefreshToken(member, refreshToken))
            );

        // HttpOnly 쿠키 생성
        // AT 쿠키 (짧게)
        ResponseCookie atCookie = ResponseCookie.from("accessToken", accessToken)
                .httpOnly(true).secure(false).path("/").maxAge(jwtUtil.getAccessTokenTimeSeconds()).sameSite("Lax").build();

        // RT 쿠키 (길게)
        ResponseCookie rtCookie = ResponseCookie.from("refreshToken", refreshToken)
                .httpOnly(true).secure(false).path("/").maxAge(jwtUtil.getRefreshTokenTimeSeconds()).sameSite("Lax").build();

        response.addHeader(HttpHeaders.SET_COOKIE, atCookie.toString());
        response.addHeader(HttpHeaders.SET_COOKIE, rtCookie.toString());

        // 리액트로 토큰 전달
        //response.getWriter().write("{\"accessToken\":\"" + accessToken + "\", \"refreshToken\":\"" + refreshToken + "\"}");

        Map<String, Object> data = new HashMap<>();
        data.put("success", true);
        data.put("message", "로그인 성공");
        objectMapper.writeValue(response.getWriter(), data);
    }
}