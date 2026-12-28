# Dockerfile for 3DDesign project
# Based on gounthar/openscad:latest (compiled from source with experimental features)
# Adds project-specific tools, libraries, and scripts

FROM gounthar/openscad:latest

# Define arguments for user, group, uid, and gid
ARG user=openscad
ARG group=openscad
ARG uid=1000
ARG gid=1000

# Define the home directory for the OpenSCAD agent
ARG OPENSCAD_AGENT_HOME=/home/${user}
ENV HOME=${OPENSCAD_AGENT_HOME}

# Copy shell scripts from the local scripts directory to /usr/local/bin in the container
COPY scripts/*.sh /usr/local/bin/

# Switch to root for system installations
USER root

# Create a new group and user with the specified gid and uid, and create necessary directories
# Set the ownership of these directories to the newly created user and group
# Make the shell scripts executable
RUN groupadd -g ${gid} ${group} || true \
    && useradd -d "${OPENSCAD_AGENT_HOME}" -u "${uid}" -g "${gid}" -m -s /bin/bash "${user}" || true \
    && mkdir -p "${OPENSCAD_AGENT_HOME}" "${OPENSCAD_AGENT_HOME}"/.local/share/OpenSCAD/libraries/ "${OPENSCAD_AGENT_HOME}"/projects \
    && chown -R "${uid}":"${gid}" "${OPENSCAD_AGENT_HOME}" "${OPENSCAD_AGENT_HOME}"/.local/share/OpenSCAD/libraries/ \
    && chmod +x /usr/local/bin/*.sh

# Install additional packages not in base image
# GitHub CLI, fonts, and Python tools
RUN apt-get update && apt-get install -y --no-install-recommends \
    fontconfig \
    imagemagick \
    python3-pip \
    python3-venv \
    rsync \
    xauth \
    xvfb \
    # Technical fonts
    fonts-osifont \
    fonts-liberation2 \
    fonts-routed-gothic \
    && fc-cache -f -v \
    # Python virtual environment
    && python3 -m venv /opt/venv \
    && /opt/venv/bin/pip install colorama codespell markdown \
    # GitHub CLI
    && type -p curl >/dev/null || apt install curl -y \
    && curl -fsSL https://cli.github.com/packages/githubcli-archive-keyring.gpg | dd of=/usr/share/keyrings/githubcli-archive-keyring.gpg \
    && chmod go+r /usr/share/keyrings/githubcli-archive-keyring.gpg \
    && echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/githubcli-archive-keyring.gpg] https://cli.github.com/packages stable main" | tee /etc/apt/sources.list.d/github-cli.list > /dev/null \
    && apt update \
    && apt install gh -y \
    && rm -rf /var/lib/apt/lists/*

# Define volumes for the OpenSCAD agent home directory and other necessary directories
VOLUME "${OPENSCAD_AGENT_HOME}" "/tmp" "/run" "/var/run" "${OPENSCAD_AGENT_HOME}"/projects
WORKDIR "${OPENSCAD_AGENT_HOME}"/projects

# Set environment variables for language and path
ENV LANG='C.UTF-8' LC_ALL='C.UTF-8'
ENV PATH="${OPENSCAD_AGENT_HOME}/.local/share/OpenSCAD/libraries/NopSCADlib/scripts:/opt/venv/bin:${PATH}"

# Add the PATH and HOME environment variables to /etc/environment
RUN echo "PATH=${PATH}" >> /etc/environment \
    && echo "HOME=${HOME}" >> /etc/environment

# Switch to the openscad user
USER ${user}

# Install the OpenSCAD libraries, each one at a known commit. Their default branches change the shape of the
# models or break them, so an update is a change of this list, checked by rendering the models.
# dotSCAD, openscad-extra and bladegen keep their files in a subdirectory: only this one is kept, with the licence.
RUN set -eu; cd "${OPENSCAD_AGENT_HOME}"/.local/share/OpenSCAD/libraries/; \
    library() { \
        git init -q "$2"; \
        git -C "$2" fetch -q --depth 1 "https://github.com/$1/$2.git" "$3"; \
        git -C "$2" -c advice.detachedHead=false checkout -q FETCH_HEAD; \
        if [ -n "${4:-}" ]; then \
            cp "$2"/LICENSE* "$2/$4/"; mv "$2/$4" "$2.tmp"; rm -rf "$2"; mv "$2.tmp" "$2"; \
        fi; \
    }; \
    library BelfrySCAD BOSL2 e3d33174a6c971cccd78fd3d7913c18387b89a43; \
    library nophead NopSCADlib 7db2734fb6e4298f5840863b628861991e7d6c84; \
    library rcolyer threads-scad 7ff8eb1a1b09b4a602e12ee1e61f4dec6c8b9f13; \
    library hominoids SBC_Model_Framework 64d1d48bb469f93eed2c2c59d5366614d7167796; \
    library thehans funcutils fac6ac1269d3578b839ece088c03f404a76fb43b; \
    library tallakt bladegen 927d8748541cc025507075907def9bc59cd40aaf libraries/bladegen; \
    library JustinSDK dotSCAD bb33edfd75cba0edbb7971606a077b9c69d0b7d2 src; \
    library chrisspen openscad-extra d1f45684f92bd08495d26872476461851d5848f4 src; \
    curl -fsSL https://github.com/boltsparts/BOLTS_archive/releases/download/v0.4.1/boltsfc_0.4.1.tar.gz | tar xz

# Verify OpenSCAD version
RUN openscad --version

# Default command
CMD ["/usr/local/bin/openscad"]
