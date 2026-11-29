# Giai đoạn 1: Build JAR bằng Gradle + JDK 17
FROM eclipse-temurin:17-jdk-alpine AS builder
WORKDIR /build

# Copy wrapper và mã nguồn
COPY gradlew .
COPY gradle gradle
COPY build.gradle settings.gradle ./
COPY src src

# Phân quyền thực thi và build JAR
RUN chmod +x gradlew && ./gradlew bootJar --no-daemon

# Giai đoạn 2: Image chạy chỉ chứa JRE 17 (Dung lượng < 350MB)
FROM eclipse-temurin:17-jre-alpine
WORKDIR /app

# Tạo non-root user và group
RUN addgroup -S appgroup && adduser -S appuser -G appgroup

# Copy tệp jar từ giai đoạn build
COPY --from=builder /build/build/libs/shoplite.jar app.jar

# Đổi quyền sở hữu file jar
RUN chown -R appuser:appgroup /app

# Sử dụng non-root user
USER appuser

EXPOSE 8080

ENTRYPOINT ["java", "-jar", "app.jar"]