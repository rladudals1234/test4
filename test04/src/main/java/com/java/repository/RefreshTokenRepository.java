package com.java.repository;

import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.transaction.annotation.Transactional;

import com.java.dto.Board;
import com.java.dto.RefreshToken;

public interface RefreshTokenRepository extends JpaRepository<RefreshToken, Long> {
	//1개일때만 null처리하기 위해 Optional로
	//public Optional<MemberDto> findBybno(Long bno);		//id와 pw로 where조건으로 검색

	public RefreshToken save(RefreshToken bdto);

	public void deleteById(Long bno);

	public Optional<RefreshToken> findByMember_MemberId(String memberId);
}
