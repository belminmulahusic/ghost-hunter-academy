# Based on https://gitlab.com/sdggames/godot-cicd/
ARG VERSION="4.3"
ARG RELEASE_NAME="beta2"
ARG GITHUB_NAME="godot-builds"

FROM ubuntu:24.04 as godot
ARG VERSION
ARG RELEASE_NAME
ARG GITHUB_NAME

# Install Dependencies
RUN apt-get update && apt-get install -y --no-install-recommends \

    wget \
    curl \
    unzip \
    zip \
    xvfb \
    git \
    libfontconfig1 \
    ca-certificates \
    python3-full \
    openjdk-17-jdk \
    && update-ca-certificates \
    && rm -rf /var/lib/apt/lists/*

ENV GODOT_HOME="/usr/local/bin"
ENV GODOT_BIN="$GODOT_HOME/godot"
ENV GODOT_VERSION=$VERSION

RUN mkdir -p $GODOT_HOME

# Install Godot
RUN wget -q https://github.com/godotengine/${GITHUB_NAME}/releases/download/${GODOT_VERSION}-${RELEASE_NAME}/Godot_v${GODOT_VERSION}-${RELEASE_NAME}_linux.x86_64.zip -P /tmp \
    && mkdir -p -v ~/.config/godot \
    && unzip -q /tmp/Godot_v${GODOT_VERSION}-${RELEASE_NAME}_linux.x86_64.zip -d $GODOT_HOME \
    && mv $GODOT_HOME/Godot_v${GODOT_VERSION}-${RELEASE_NAME}_linux.x86_64 $GODOT_BIN \
    && chmod u+x $GODOT_BIN \
    && rm /tmp/Godot_v${GODOT_VERSION}-${RELEASE_NAME}_linux.x86_64.zip

# Install GDToolKit
RUN mkdir -p $HOME/.venvs \
    && python3 -m venv $HOME/.venvs/ci \
    && $HOME/.venvs/ci/bin/python -m pip install gdtoolkit \
    && $HOME/.venvs/ci/bin/python -m pip install setuptools --upgrade

ENV PATH="$HOME/.venvs/ci/bin:$PATH"
ENV VIRTUAL_ENV ="$HOME/.venvs/ci"


# Install Dependencies for Unit Testing
RUN apt-get update && apt-get install -y --no-install-recommends \

    libx11-dev \
    libxcursor-dev \
    libxinerama-dev \
    libxrandr-dev \
    libxi-dev \
    libglu1-mesa-dev \
    && rm -rf /var/lib/apt/lists/*

# Install Export Templates
RUN wget -q https://github.com/godotengine/${GITHUB_NAME}/releases/download/${GODOT_VERSION}-${RELEASE_NAME}/Godot_v${GODOT_VERSION}-${RELEASE_NAME}_export_templates.tpz \

    && mkdir -p ~/.local/share/godot/templates/${GODOT_VERSION}.${RELEASE_NAME} \
    && ln -s ~/.local/share/godot/templates ~/.local/share/godot/export_templates \
    && unzip -q Godot_v${GODOT_VERSION}-${RELEASE_NAME}_export_templates.tpz \
    && mv templates/* ~/.local/share/godot/templates/${GODOT_VERSION}.${RELEASE_NAME} \
    && rm -f Godot_v${GODOT_VERSION}-${RELEASE_NAME}_export_templates.tpz

# Install Android SDK Dependencies
ENV ANDROID_HOME /root/android-sdk
RUN mkdir -p -v /root/android-sdk-installer/cmdline-tools \
    && cd /root/android-sdk-installer/cmdline-tools \
    && wget -q https://dl.google.com/android/repository/commandlinetools-linux-11076708_latest.zip \
    && unzip -q commandlinetools-linux-*.zip \
    && rm commandlinetools-linux-*.zip \
    && mv cmdline-tools latest \
    && mkdir -p -v /root/.android \
    && echo "count=0" > /root/.android/repositories.cfg \
    && yes | /root/android-sdk-installer/cmdline-tools/latest/bin/sdkmanager --licenses \
    && yes | /root/android-sdk-installer/cmdline-tools/latest/bin/sdkmanager --sdk_root=$ANDROID_HOME "platform-tools" "build-tools;33.0.2" "platforms;android-33" "cmdline-tools;latest" "cmake;3.10.2.4988404" "ndk;23.2.8568313"

# Create debug key for android
RUN keytool -keyalg RSA -genkeypair -alias androiddebugkey -keypass android -keystore debug.keystore -storepass android -dname "CN=Android Debug,O=Android,C=US" -validity 9999 \
    && mv debug.keystore /root/android-sdk/debug.keystore

# Configure Godot for Android Exports
RUN godot -e --headless --quit
RUN echo 'export/android/debug_keystore = "/root/android-sdk/debug.keystore"' >> ~/.config/godot/editor_settings-4.tres
RUN echo 'export/android/debug_keystore_user = "androiddebugkey"' >> ~/.config/godot/editor_settings-4.tres
RUN echo 'export/android/debug_keystore_pass = "android"' >> ~/.config/godot/editor_settings-4.tres
RUN echo 'export/android/android_sdk_path = "/root/android-sdk"' >> ~/.config/godot/editor_settings-4.tres
RUN echo 'export/android/java_sdk_path = "/usr/lib/jvm/java-17-openjdk-amd64"' >> ~/.config/godot/editor_settings-4.tres


# Install git-semver
RUN git clone https://github.com/markchalloner/git-semver.git && git-semver/install.sh

RUN git config --global user.name ci-pipeline
RUN git config --global user.email ci-pipeline

# Install release-cli
RUN curl --location --output /usr/local/bin/release-cli "https://gitlab.com/api/v4/projects/gitlab-org%2Frelease-cli/packages/generic/release-cli/latest/release-cli-linux-amd64" \
    && chmod +x /usr/local/bin/release-cli
