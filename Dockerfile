FROM ubuntu:24.04
ENV DEBIAN_FRONTEND=noninteractive
ENV NODE_ENV=production
WORKDIR /app
RUN apt-get update -y && apt-get install -y \
    curl ca-certificates unzip openjdk-21-jdk-headless \
    android-sdk android-sdk-platform-23 android-sdk-build-tools \
    aapt zipalign apksigner dalvik-exchange \
    && curl -fsSL https://deb.nodesource.com/setup_22.x | bash - \
    && apt-get install -y nodejs \
    && apt-get clean && rm -rf /var/lib/apt/lists/*
ENV ANDROID_HOME=/usr/lib/android-sdk
ENV ANDROID_JAR=/usr/lib/android-sdk/platforms/android-23/android.jar
ENV BUILD_TOOLS=/usr/lib/android-sdk/build-tools/29.0.3
ENV PORT=3000
COPY package*.json ./
RUN npm install --omit=dev
COPY . .
RUN mkdir -p jobs outputs uploads && chmod +x build-apk.sh
EXPOSE 3000
CMD ["node", "server.js"]
