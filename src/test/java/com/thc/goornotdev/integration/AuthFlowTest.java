package com.thc.goornotdev.integration;

import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.springframework.http.MediaType;

import static org.assertj.core.api.Assertions.assertThat;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

/** 로그인 → 재발급 → 로그아웃. JWT 설정이 잘못되면 여기서 먼저 깨진다 */
class AuthFlowTest extends IntegrationTestSupport {

    @Test
    @DisplayName("로그인하면 토큰을 받아 본인 정보를 조회할 수 있다")
    void login_issuesUsableToken() throws Exception {
        String username = signUp();
        String refresh = login(username);
        String access = issueAccess(refresh);

        assertThat(refresh).startsWith("Bearer ");
        assertThat(access).startsWith("Bearer ");

        mockMvc.perform(get("/api/user/list").header(ACCESS, access))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.length()").value(1))
                .andExpect(jsonPath("$[0].username").value(username));
    }

    @Test
    @DisplayName("비밀번호가 틀리면 401 이고 토큰을 주지 않는다")
    void login_rejectsWrongPassword() throws Exception {
        String username = signUp();

        String refresh = mockMvc.perform(post("/api/login")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"username\":\"%s\",\"password\":\"wrong-password\"}".formatted(username)))
                .andExpect(status().isUnauthorized())
                .andReturn().getResponse().getHeader(REFRESH);

        assertThat(refresh).isNull();
    }

    @Test
    @DisplayName("로그아웃하면 그 Refresh Token 으로는 다시 발급받을 수 없다")
    void logout_revokesRefreshToken() throws Exception {
        String refresh = login(signUp());
        String access = issueAccess(refresh);

        mockMvc.perform(post("/api/logout").header(ACCESS, access))
                .andExpect(status().isOk());

        mockMvc.perform(post("/api/auth").header(REFRESH, refresh))
                .andExpect(status().isUnauthorized());
    }

    @Test
    @DisplayName("다시 로그인하면 이전 Refresh Token 은 폐기된다")
    void relogin_revokesPreviousRefreshToken() throws Exception {
        String username = signUp();
        String first = login(username);
        String second = login(username);

        mockMvc.perform(post("/api/auth").header(REFRESH, first))
                .andExpect(status().isUnauthorized());

        assertThat(issueAccess(second)).isNotBlank();
    }

    @Test
    @DisplayName("Refresh Token 을 Access Token 자리에 쓸 수 없다")
    void refreshToken_isNotAccessToken() throws Exception {
        String refresh = login(signUp());

        mockMvc.perform(get("/api/user/list").header(ACCESS, refresh))
                .andExpect(status().isUnauthorized());
    }

    @Test
    @DisplayName("위조한 토큰은 401 로 막힌다")
    void forgedToken_isRejected() throws Exception {
        mockMvc.perform(get("/api/user/list").header(ACCESS, "Bearer not.a.token"))
                .andExpect(status().isUnauthorized());
    }
}
