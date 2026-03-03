package com.java.utils.security.user;

import java.util.HashMap;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.security.core.userdetails.UsernameNotFoundException;
import org.springframework.stereotype.Service;

import com.java.dto.Member;
import com.java.service.MemberService;
import com.java.utils.ErrorCode;
import com.java.utils.exception.BaCdException;

@Service
public class CustomUserDetailsService implements UserDetailsService {

	@Autowired
	MemberService memberService;

	@Override
	public UserDetails loadUserByUsername(String username) throws UsernameNotFoundException {
		Member member = memberService.findById(username);
		if (member == null) {
			throw new UsernameNotFoundException("USER_NOT_FOUND");
            //throw new BaCdException(ErrorCode.USER_NOT_FOUND);
        }
		return new CustomUserDetails(member);
	}

}
