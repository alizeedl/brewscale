# Base image: Maven 3.9 with Java 25 (Eclipse Temurin), based on Ubuntu.
FROM maven:3.9-eclipse-temurin-25

# Create an unprivileged user to run the application.
RUN useradd --system --shell /usr/sbin/nologin brewscale

# Work in a dedicated directory.
WORKDIR /brewscale

# Copy the project's files (except those in .dockerignore).
COPY ./ ./

# Build the application (produces target/brewscale.jar).
RUN mvn package

# Run the application as the unprivileged user, not as root.
USER brewscale

# Document the port the application listens on.
EXPOSE 3000

# Command run when a container starts.
CMD ["java", "-jar", "target/brewscale.jar"]
