package com.java.service;

import java.util.List;

import com.java.dto.Member;

public interface MemberService {
	public Member findByMemberIdAndPw(Member mdto);

	public Member selectLogin(Member mdto);

	public Member save(Member mdto);

	public List<Member> findAll();

	public void deleteByMemberId(Member mdto);

	public Member findById(Member mdto);

	public Member update(Member mdto);

	public Member findById(String id);
}
