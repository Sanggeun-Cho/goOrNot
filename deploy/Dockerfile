# 실행 전용 이미지. jar 는 CI 가 먼저 만들고, 이 파일은 그것을 Java 17 과 함께 묶기만 한다.
# 빌드 폴더에는 app.jar 하나만 둔다. 저장소 전체를 넘기면 .env 같은 파일이 섞일 수 있다
FROM eclipse-temurin:17-jre-jammy
RUN useradd --system --uid 10001 --no-create-home galle
WORKDIR /app
COPY app.jar app.jar
USER galle
ENTRYPOINT ["java", "-Xms256m", "-Xmx512m", "-jar", "/app/app.jar"]
