package com.java.utils.security.user;

import lombok.Getter;
import lombok.RequiredArgsConstructor;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.GrantedAuthority;
import org.springframework.security.core.authority.SimpleGrantedAuthority;
import org.springframework.security.core.userdetails.UserDetails;

import com.java.dto.Member;

import java.util.Arrays;
import java.util.Collection;
import java.util.Collections;
import java.util.stream.Collectors;

@Getter
@RequiredArgsConstructor
public class CustomUserDetails implements UserDetails {

	private final String id;
	private final String username;
    private final String name;
    private final String password;
    private final String role;
    private final boolean enabled;

    public CustomUserDetails(Member member) {
        this.id = member.getMemberId();
        this.username = member.getMemberId();
        this.name = member.getName();
        this.password = member.getPw();
        this.role = "member";
        this.enabled = true;//(Boolean) user.get("enabled");
    }

    /*@Override
    public Collection<? extends GrantedAuthority> getAuthorities() {	//권한 1개 admin, user, manager 등
        return Collections.singletonList(
            new SimpleGrantedAuthority(role)
        );
    }*/

    @Override
    public Collection<? extends GrantedAuthority> getAuthorities() {
        // role이 null이거나 빈 문자열이면 기본 ROLE_USER 부여
        String safeRole = (role == null || role.isEmpty()) ? "ROLE_USER" : role;

        return Collections.singletonList(
            new SimpleGrantedAuthority(safeRole)
        );
    }

    /*@Override		//사용안함
    public Collection<? extends GrantedAuthority> getAuthorities() {	//한 컬럼에 권한 여러개 ,로 구분
    	/*if (role == null || role.isEmpty()) {
            // 권한이 없는 경우, 빈 리스트 반환
            return Collections.emptyList();
        }* /
        return Arrays.stream(this.getRole().split(","))
                     .map(SimpleGrantedAuthority::new)
                     .collect(Collectors.toList());
    }*/

    @Override
    public boolean isAccountNonExpired() {
        return true;
    }

    @Override
    public boolean isAccountNonLocked() {
        return true;
    }

    @Override
    public boolean isCredentialsNonExpired() {
        return true;
    }

    @Override
    public boolean isEnabled() {
        return enabled;
    }
}