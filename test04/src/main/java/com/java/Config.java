package com.java;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.config.annotation.web.configuration.EnableWebSecurity;
import org.springframework.security.config.http.SessionCreationPolicy;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.security.web.SecurityFilterChain;
import org.springframework.security.web.authentication.UsernamePasswordAuthenticationFilter;

import com.java.utils.security.LoginFailureHandler;
import com.java.utils.security.LoginSuccessHandler;
import com.java.utils.security.jwt.JwtFilter;

@Configuration
@EnableWebSecurity
public class Config {

	private final JwtFilter jwtFilter;

    public Config(JwtFilter jwtFilter) {
        this.jwtFilter = jwtFilter;
    }

    @Bean
    public SecurityFilterChain filterChain(HttpSecurity http) throws Exception {
        http
            .csrf(csrf -> csrf.disable())
            .authorizeHttpRequests(auth -> auth
	            .requestMatchers(
	            	"/WEB-INF/jsp/**",
	                //"/",
	                //"/admin/user/**",
	                "/admin/user/join.do",
	                "/admin/user/ajaxModify.do",
	                "/admin/user/ajaxDelete.do",
	                "/admin/user/ajaxJoin.do",
	                //"/admin/board/*",
	                "/admin/login.do",
	                //"/admin/user/list.do",
	                "/loginProcess.do",
	                "/error",
	                "/resources/**",
	                "/static/**",
	                "/css/**",
	                "/js/**",
	                "/images/**",
	                "/favicon.ico"
	            ).permitAll()
	            //.requestMatchers("/admin/**").hasRole("ADMIN")
	            //.requestMatchers("/user/**").hasAnyRole("ADMIN, USER")
	            //.anyRequest().access(dynamicAuthorizationManager())	//관리자 권한체크(로그인도 포함 > 권한체크 시간이 적고 마이바티스 기반이므로 사용안함)
                .anyRequest().authenticated()
            )
            .formLogin(form -> form
	            //.loginPage("/admin/login.do")						//로그인 페이지 이동 주소
	            .loginProcessingUrl("/loginProcess.do")		//로그인 처리 url(시큐리티에서 자동 진행 따로 커스텀 가능)
	            .usernameParameter("memberId")
	            .passwordParameter("pw")
	            .successHandler(new LoginSuccessHandler()) // 성공 핸들러
	            .failureHandler(new LoginFailureHandler()) // 실패 핸들러
	            //.defaultSuccessUrl("/admin/user/list.do", true)	//ajax 아닌경우
	            .permitAll()
	        )
	        .logout(logout -> logout
	        	.logoutUrl("/logout.do")		//logout 받을 url주소
	            .logoutSuccessUrl("/login.do")	//logout 성공 시 이동할 페이지
	            .invalidateHttpSession(true).deleteCookies("JSESSIONID")
	        )
            .sessionManagement(session -> session.sessionCreationPolicy(SessionCreationPolicy.STATELESS));

        http.addFilterBefore(jwtFilter, UsernamePasswordAuthenticationFilter.class);

        return http.build();
    }

    @Bean
    public PasswordEncoder passwordEncoder() {
        return new BCryptPasswordEncoder();
    }
}
