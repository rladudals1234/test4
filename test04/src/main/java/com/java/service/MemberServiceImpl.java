package com.java.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.java.dto.Member;
import com.java.repository.MemberRepository;

@Service
public class MemberServiceImpl implements MemberService {

	@Autowired
	MemberRepository memberRepository;

	@Override
	public Member findByMemberIdAndPw(Member mdto) {
		//검색해서 데이터가 있을 경우 : memberDto 객체를 가져옴.
		//검색해서 데이터가 없을 경우 : Optional타입을 넘겨받아서 빈 객체로 생성해서 리턴
		return memberRepository.findByMemberIdAndPw(mdto.getMemberId(), mdto.getPw())
				//.get();		//없을 경우 에러
				//.orElse(new MemberDto());		//없을경우 빈 객체로 리턴
				/*.orElseGet(()->{
					return new MemberDto();	//없어도 빈 객체로 리턴
				});*/
				/*.orElseGet(()->{
					return null;		//없을때 null로 리턴
				});*/
				.orElseThrow(()->{		//없을경우 예외처리를 리턴
					return new IllegalArgumentException("검색데이터가 없음.");
				});
	}

	@Override
	public Member selectLogin(Member mdto) {
		return memberRepository.selectLogin(mdto.getMemberId(), mdto.getPw()).orElseGet(()->{
			return new Member();
		});
	}

	@Transactional
	@Override
	public Member save(Member mdto) {
		return memberRepository.save(mdto);
	}

	@Transactional
	@Override
	public Member update(Member mdto) {
		//기존에 있던 데이터에도 null값으로 들어갈 수 있어서 기존에 있던 데이터를 찾아서 넣어주고 일부만 수정
		Member memberDto = memberRepository.findById(mdto.getMemberId()).orElse(null);
		memberDto.setMemberId(mdto.getMemberId());
		memberDto.setPw(mdto.getPw());
		memberDto.setName(mdto.getName());
		memberDto.setPhone(mdto.getPhone());
		memberDto.setEmail(mdto.getEmail());
		memberDto.setGender(mdto.getGender());
		memberDto.setHobby(mdto.getHobby());
		return memberRepository.save(memberDto);
	}

	@Override
	public List<Member> findAll() {
		Sort sort = Sort.by(Sort.Order.desc("name"), Sort.Order.asc("memberId"));
		return memberRepository.findAll(sort);
		//return memberRepository.findAll(Sort.by(Sort.Order.desc("name"), Sort.Order.asc("id")));
	}

	@Override
	public void deleteByMemberId(Member mdto) {
		memberRepository.deleteById(mdto.getMemberId());;
	}

	@Override
	public Member findById(Member mdto) {
		return memberRepository.findById(mdto.getMemberId()).orElseGet(()->{
			return null;		//없을때 null로 리턴
		});
	}

	@Override
	public Member findById(String id) {
		return memberRepository.findById(id).orElseGet(()->{
			return null;		//없을때 null로 리턴
		});
	}

}
