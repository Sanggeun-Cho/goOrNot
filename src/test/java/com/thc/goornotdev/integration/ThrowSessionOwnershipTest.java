package com.thc.goornotdev.integration;

import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.springframework.http.MediaType;

import java.util.UUID;

import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.delete;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.put;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

/**
 * 여행(세션) API 는 로그인 없이 열려 있어서 소유권 검증이 유일한 방어선이다.
 *
 * 남의 여행에 접근했을 때 비로그인은 401, 로그인한 회원은 403 이다
 * (GlobalExceptionHandler.handleAccessDenied).
 */
class ThrowSessionOwnershipTest extends IntegrationTestSupport {

    private static String newDevice() {
        return UUID.randomUUID().toString();
    }

    private long createSession(String device) throws Exception {
        return idOf(mockMvc.perform(post("/api/throw-session")
                        .header(DEVICE, device)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"source\":\"RANDOM\",\"totalCount\":3}"))
                .andExpect(status().is2xxSuccessful())
                .andReturn());
    }

    private void link(long id, String device, String access) throws Exception {
        mockMvc.perform(put("/api/throw-session/user")
                        .header(DEVICE, device).header(ACCESS, access)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"id\":%d}".formatted(id)))
                .andExpect(status().isOk());
    }

    @Test
    @DisplayName("익명 여행은 만든 기기에서만 조회된다")
    void anonymousSession_isVisibleOnlyToItsDevice() throws Exception {
        String mine = newDevice();
        String other = newDevice();
        long id = createSession(mine);

        mockMvc.perform(get("/api/throw-session").param("id", "" + id).header(DEVICE, mine))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.totalCount").value(3));
        mockMvc.perform(get("/api/throw-session").param("id", "" + id).header(DEVICE, other))
                .andExpect(status().isUnauthorized());
        mockMvc.perform(get("/api/throw-session").param("id", "" + id))
                .andExpect(status().isUnauthorized());

        mockMvc.perform(get("/api/throw-session/list").header(DEVICE, mine))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.length()").value(1));
        mockMvc.perform(get("/api/throw-session/list").header(DEVICE, other))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.length()").value(0));
    }

    @Test
    @DisplayName("다른 기기는 익명 여행을 고치거나 지울 수 없다")
    void anonymousSession_cannotBeChangedByOtherDevice() throws Exception {
        String mine = newDevice();
        String other = newDevice();
        long id = createSession(mine);

        mockMvc.perform(put("/api/throw-session").header(DEVICE, other)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"id\":%d,\"totalCount\":9}".formatted(id)))
                .andExpect(status().isUnauthorized());
        mockMvc.perform(delete("/api/throw-session").header(DEVICE, other)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"id\":%d}".formatted(id)))
                .andExpect(status().isUnauthorized());

        mockMvc.perform(get("/api/throw-session").param("id", "" + id).header(DEVICE, mine))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.totalCount").value(3));
    }

    @Test
    @DisplayName("회원에게 연결된 여행은 본인만 보고, 같은 기기라도 로그아웃 상태면 볼 수 없다")
    void linkedSession_belongsToMember() throws Exception {
        String device = newDevice();
        long id = createSession(device);
        String owner = newMemberToken();
        String stranger = newMemberToken();

        link(id, device, owner);

        mockMvc.perform(get("/api/throw-session").param("id", "" + id).header(ACCESS, owner))
                .andExpect(status().isOk());
        mockMvc.perform(get("/api/throw-session").param("id", "" + id)
                        .header(ACCESS, stranger).header(DEVICE, device))
                .andExpect(status().isForbidden());
        mockMvc.perform(get("/api/throw-session").param("id", "" + id).header(DEVICE, device))
                .andExpect(status().isUnauthorized());
    }
}
