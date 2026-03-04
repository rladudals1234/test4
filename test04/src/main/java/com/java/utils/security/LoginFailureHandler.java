package com.java.utils.security;
import org.slf4j.Logger;
import org.springframework.security.authentication.BadCredentialsException;
import org.springframework.security.core.AuthenticationException;
import org.springframework.security.core.userdetails.UsernameNotFoundException;
import org.springframework.security.web.authentication.AuthenticationFailureHandler;
import org.springframework.stereotype.Component;

import com.java.repository.MemberRepository;
import com.java.repository.RefreshTokenRepository;
import com.java.utils.ErrorCode;
import com.java.utils.ErrorResponse;
import com.java.utils.exception.BaCdException;
import com.java.utils.security.jwt.JwtUtil;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import tools.jackson.databind.ObjectMapper;

import java.io.IOException;

@Component
public class LoginFailureHandler implements AuthenticationFailureHandler {
	private final ObjectMapper objectMapper = new ObjectMapper();

	public LoginFailureHandler() {}

    @Override
    public void onAuthenticationFailure(HttpServletRequest request,
                                        HttpServletResponse response,
                                        AuthenticationException exception) throws IOException {
        // 로그인 실패 시 메시지
    	String message;
        if (exception instanceof BadCredentialsException) {
            message = "비밀번호가 일치하지 않습니다.";
        } else if (exception instanceof UsernameNotFoundException) {
            message = "사용자를 찾을 수 없습니다.";
        } else if(exception instanceof AuthenticationException) {
        	message = "인증요청이 거부되었습니다. 관리자에게 문의하세요.";
        } else {
            message = "로그인 실패: " + exception.getMessage();
        }
        //throw new BaCdException(ErrorCode.USER_NOT_FOUND, message);

        //response.setStatus(HttpServletResponse.SC_UNAUTHORIZED);
        response.setStatus(HttpServletResponse.SC_OK);
        response.setContentType("application/json;charset=UTF-8");
        ErrorResponse errorResponse = new ErrorResponse(ErrorCode.USER_NOT_FOUND, message);
        response.getWriter().write(
                objectMapper.writeValueAsString(errorResponse)
        );
    }
}