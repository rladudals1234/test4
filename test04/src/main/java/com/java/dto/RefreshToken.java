package com.java.dto;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.FetchType;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.Lob;
import jakarta.persistence.OneToOne;
import lombok.Getter;
import lombok.NoArgsConstructor;

@Entity
@Getter
@NoArgsConstructor
public class RefreshToken {
	@Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long refreshTokenId;

	@OneToOne(fetch = FetchType.LAZY)
	@JoinColumn(name = "memberId", nullable = false)
    private Member member;

    @Lob
    private String token;

    public RefreshToken(Member member, String token) {
        this.member = member;
        this.token = token;
    }

    public void updateToken(String newToken) {
        this.token = newToken;
    }

    //만료시간등 추가필요
}
