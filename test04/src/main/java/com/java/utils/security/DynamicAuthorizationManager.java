package com.java.utils.security;

import java.util.List;
import java.util.function.Supplier;
import java.util.stream.Collectors;

import org.jspecify.annotations.Nullable;
import org.springframework.security.authorization.AuthorizationDecision;
import org.springframework.security.authorization.AuthorizationManager;
import org.springframework.security.authorization.AuthorizationResult;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.GrantedAuthority;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.security.web.access.intercept.RequestAuthorizationContext;
import org.springframework.stereotype.Component;

import com.java.utils.ErrorCode;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import lombok.RequiredArgsConstructor;

//권한 안씀
/*public class DynamicAuthorizationManager implements AuthorizationManager<RequestAuthorizationContext> {

    private final MenuMapper menuMapper;

    public DynamicAuthorizationManager(MenuMapper menuMapper) {
        this.menuMapper = menuMapper;
    }

    @Override
    public @Nullable AuthorizationResult authorize(Supplier<? extends @Nullable Authentication> authentication, RequestAuthorizationContext context) {
    	Authentication auth = authentication.get();

    	// 1. 로그인 여부 확인: 인증 정보가 없거나 익명 사용자인 경우 거부(false)
        if (auth == null || !auth.isAuthenticated() || !(auth.getPrincipal() instanceof CustomUserDetails)) {
            return new AuthorizationDecision(false); // 여기서 false를 줘야 로그인 페이지로 이동
        }

        //권한체크
        if (auth != null && auth.isAuthenticated() && auth.getPrincipal() instanceof CustomUserDetails) {
            CustomUserDetails user = (CustomUserDetails) auth.getPrincipal();
            HttpServletRequest request = context.getRequest();
            String requestUrl = request.getRequestURI();

	        // 로그인 된 경우 권한 체크
	        List<String> roles = auth.getAuthorities()
	                .stream()
	                .map(GrantedAuthority::getAuthority)
	                .collect(Collectors.toList());

	        EgovMap result = .countAuthorizedUrl(requestUrl, roles);
	        int urlExists = ((Number) result.get("urlExists")).intValue();		//url존재 확인
	        int authExists = ((Number) result.get("authExists")).intValue();	//권한

	        // DB에 등록되지 않은 URL(js, css, 이미지 등)은 권한 체크 없이 통과
	        if (urlExists == 0) {
	            return new AuthorizationDecision(true);
	        }else if(urlExists >= 1 && authExists==0) {
	        	// DB에 등록된 보안 대상 URL인 경우에만 권한 여부(authExists)로 결정
	        	return new AuthorizationDecision(false);
	        }
        }
        return new AuthorizationDecision(true);
    }
}*/