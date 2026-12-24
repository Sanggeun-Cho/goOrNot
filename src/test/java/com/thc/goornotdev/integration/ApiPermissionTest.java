package com.thc.goornotdev.integration;

import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.DynamicTest;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.TestFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Qualifier;
import org.springframework.http.HttpMethod;
import org.springframework.http.MediaType;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.method.HandlerMethod;
import org.springframework.web.servlet.mvc.method.annotation.RequestMappingHandlerMapping;

import java.util.Map;
import java.util.Set;
import java.util.TreeMap;
import java.util.stream.Stream;

import static org.assertj.core.api.Assertions.assertThat;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.request;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

/**
 * 어떤 API 가 로그인 없이 열려 있는지를 여기 한 곳에 못박는다.
 *
 * 주소를 손으로 나열하지 않고 스프링에 등록된 것을 전부 꺼내 비교한다.
 * 새 API 를 만들고 권한을 빠뜨리면 이 테스트가 깨진다.
 */
class ApiPermissionTest extends IntegrationTestSupport {
    private static final String APP_PACKAGE = "com.thc.goornotdev";

    /** 로그인 없이 부를 수 있는 API. 늘리려면 이 목록을 의식적으로 고쳐야 한다 */
    private static final Set<String> PUBLIC_APIS = Set.of(
            "POST /api/auth",
            "POST /api/user",
            "GET /api/region/list",
            "POST /api/throw-session",
            "PUT /api/throw-session",
            "DELETE /api/throw-session",
            "GET /api/throw-session",
            "GET /api/throw-session/list",
            "POST /api/throw-round",
            "GET /api/throw-round",
            "GET /api/throw-round/list",
            "POST /api/throw-round/draw",
            "GET /api/throw-round/excluded"
    );

    @Autowired
    @Qualifier("requestMappingHandlerMapping")
    RequestMappingHandlerMapping handlerMapping;

    @Test
    @DisplayName("모든 API 에 @PreAuthorize 가 있고, permitAll 은 공개 목록과 정확히 같다")
    void everyApiDeclaresPermission() {
        Map<String, HandlerMethod> apis = restApis();

        assertThat(apis).isNotEmpty();
        assertThat(apis).allSatisfy((api, handler) ->
                assertThat(handler.getMethodAnnotation(PreAuthorize.class)).as(api).isNotNull());

        Set<String> opened = apis.entrySet().stream()
                .filter(entry -> "permitAll()".equals(
                        entry.getValue().getMethodAnnotation(PreAuthorize.class).value()))
                .map(Map.Entry::getKey)
                .collect(java.util.stream.Collectors.toSet());

        assertThat(opened).isEqualTo(PUBLIC_APIS);
    }

    @TestFactory
    @DisplayName("로그인이 필요한 API 는 비로그인 요청에 401 을 준다")
    Stream<DynamicTest> protectedApisRejectAnonymous() {
        return restApis().keySet().stream()
                .filter(api -> !PUBLIC_APIS.contains(api))
                .map(api -> DynamicTest.dynamicTest(api, () -> {
                    String[] parts = api.split(" ");

                    mockMvc.perform(request(HttpMethod.valueOf(parts[0]), parts[1])
                                    .contentType(MediaType.APPLICATION_JSON)
                                    .content("{}"))
                            .andExpect(status().isUnauthorized());
                }));
    }

    /** "메서드 주소" → 처리 메서드. 라이브러리가 등록한 주소(springdoc 등)는 뺀다 */
    private Map<String, HandlerMethod> restApis() {
        Map<String, HandlerMethod> apis = new TreeMap<>();

        handlerMapping.getHandlerMethods().forEach((info, handler) -> {
            Class<?> type = handler.getBeanType();

            if (!type.getName().startsWith(APP_PACKAGE) || !type.isAnnotationPresent(RestController.class)) {
                return;
            }

            info.getMethodsCondition().getMethods().forEach(method ->
                    info.getPatternValues().forEach(path -> apis.put(method + " " + path, handler)));
        });

        return apis;
    }
}
