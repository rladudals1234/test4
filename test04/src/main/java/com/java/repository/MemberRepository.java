package com.java.repository;

import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import com.java.dto.Member;

//@Repository			//JpaRepository<사용객체, primary key타입>
public interface MemberRepository extends JpaRepository<Member, String> {
	//1개일때만 null처리하기 위해 Optional로
	public Optional<Member> findByMemberIdAndPw(String MemberId, String pw);		//id와 pw로 where조건으로 검색

	//@Query(value="select * from MemberDto where memberId=? and pw=?", nativeQuery = true)
	@Query(value="select m.* from MemberDto m where m.memberId=:memberId and m.pw=:pw", nativeQuery = true)	//MemberDto클래스 대소문자 잘 맞춰야 함.
	public Optional<Member> selectLogin(@Param("memberId") String memberId, @Param("pw") String pw);

	public Member save(Member mdto);

	public void deleteByMemberId(String MemberId);
}
