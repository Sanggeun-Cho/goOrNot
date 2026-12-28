package com.thc.goornotdev.integration;

import com.jayway.jsonpath.JsonPath;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.boot.webmvc.test.autoconfigure.AutoConfigureMockMvc;
import org.springframework.http.MediaType;
import org.springframework.test.context.ActiveProfiles;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.test.web.servlet.MvcResult;

import java.util.UUID;

import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

/**
 * 보안 필터부터 DB 까지 가짜 객체 없이 통과시키는 테스트의 공통 부분.
 *
 * 테스트에 @Transactional 을 붙이지 않는다. 요청마다 커밋되어야 JPA 로 저장한 값을
 * MyBatis 조회가 보는 실제 흐름과 같아진다. 대신 아이디·기기 값을 매번 새로 만들어 서로 겹치지 않게 한다.
 */
@SpringBootTest
@AutoConfigureMockMvc
@ActiveProfiles("test")
abstract class IntegrationTestSupport {
    static final String ACCESS = "Authorization";
    static final String REFRESH = "Authorization-Refresh";
    static final String DEVICE = "X-Device-Id";
    static final String PASSWORD = "test-password";

    @Autowired
    MockMvc mockMvc;

    /** 가입하고 아이디를 돌려준다 */
    String signUp() throws Exception {
        String username = "u" + UUID.randomUUID().toString().replace("-", "").substring(0, 15);

        mockMvc.perform(post("/api/user")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"username\":\"%s\",\"password\":\"%s\",\"name\":\"테스터\"}"
                                .formatted(username, PASSWORD)))
                .andExpect(status().is2xxSuccessful());

        return username;
    }

    /** 로그인하고 Refresh Token 헤더 값(접두사 포함)을 돌려준다 */
    String login(String username) throws Exception {
        return mockMvc.perform(post("/api/login")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"username\":\"%s\",\"password\":\"%s\"}".formatted(username, PASSWORD)))
                .andExpect(status().isOk())
                .andReturn().getResponse().getHeader(REFRESH);
    }

    /** Refresh Token 으로 Access Token 헤더 값(접두사 포함)을 받는다 */
    String issueAccess(String refreshToken) throws Exception {
        return mockMvc.perform(post("/api/auth").header(REFRESH, refreshToken))
                .andExpect(status().isOk())
                .andReturn().getResponse().getHeader(ACCESS);
    }

    /** 새 회원을 만들어 바로 쓸 수 있는 Access Token 을 돌려준다 */
    String newMemberToken() throws Exception {
        return issueAccess(login(signUp()));
    }

    static long idOf(MvcResult result) throws Exception {
        return ((Number) JsonPath.read(result.getResponse().getContentAsString(), "$.id")).longValue();
    }
}
