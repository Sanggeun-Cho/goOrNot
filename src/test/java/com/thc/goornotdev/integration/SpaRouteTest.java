package com.thc.goornotdev.integration;

import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.DynamicTest;
import org.junit.jupiter.api.TestFactory;

import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import java.util.regex.Pattern;
import java.util.stream.Stream;

import static org.assertj.core.api.Assertions.assertThat;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.forwardedUrl;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

/**
 * App.jsx 의 화면 주소를 서버가 전부 index.html 로 넘겨주는지 확인한다.
 *
 * 화면을 추가하고 DefaultPageController 를 빠뜨리면 새로고침·직접 진입에서만 404 가 나서
 * 배포 후에야 발견된다. 목록을 App.jsx 에서 직접 읽어 그 누락을 여기서 잡는다.
 */
class SpaRouteTest extends IntegrationTestSupport {
    private static final Path APP_JSX = Path.of("frontend", "src", "App.jsx");
    private static final Pattern ROUTE = Pattern.compile("path=\"(/[^\"]*)\"");

    @TestFactory
    @DisplayName("App.jsx 의 모든 화면 주소는 새로고침해도 열린다")
    Stream<DynamicTest> everyRouteIsForwarded() throws Exception {
        List<String> urls = ROUTE.matcher(Files.readString(APP_JSX)).results()
                .map(match -> match.group(1))
                .map(path -> "/app" + ("/".equals(path) ? "" : path.replaceAll(":[^/]+", "1")))
                .toList();

        // 파일 모양이 바뀌어 하나도 못 읽으면 검사 없이 통과해 버린다
        assertThat(urls).contains("/app", "/app/login");

        return urls.stream().map(url -> DynamicTest.dynamicTest(url, () ->
                mockMvc.perform(get(url))
                        .andExpect(status().isOk())
                        .andExpect(forwardedUrl("/app/index.html"))));
    }
}
