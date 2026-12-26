#!/bin/bash

# Knuddels Chat App — Linux Start Script

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$SCRIPT_DIR"

# Resolve a flexible java path to the executable. Accepts:
#   1. JAVA_HOME directory (e.g. /opt/jdk-25)        → looks in bin/
#   2. bin/ directory directly (e.g. /opt/jdk-25/bin) → looks in .
#   3. Full executable (e.g. /opt/jdk-25/bin/java)    → uses as-is
# Echoes the executable path on success, nothing on failure.
resolve_java_exe() {
    local path="$1"
    [ -z "$path" ] && return
    # Case 3: direct executable
    if [ -f "$path" ] && [ -x "$path" ]; then
        echo "$path"
        return
    fi
    # Case 1 + 2: directory — try bin/java then ./java
    if [ -d "$path" ]; then
        if [ -x "$path/bin/java" ]; then
            echo "$path/bin/java"
            return
        fi
        if [ -x "$path/java" ]; then
            echo "$path/java"
            return
        fi
    fi
}

# Find best Java: override > detected > bundled > JAVA_HOME > system java
find_java() {
    # User override (stapp.java.home in stapp.properties)
    OVERRIDE=$(grep '^stapp\.java\.home=' "$SCRIPT_DIR/stapp.properties" 2>/dev/null | cut -d= -f2)
    OVERRIDE_EXE=$(resolve_java_exe "$OVERRIDE")
    if [ -n "$OVERRIDE_EXE" ]; then
        echo "$OVERRIDE_EXE"
        return
    fi

    # Last detected by updater (stapp.java.detected in stapp.properties)
    DETECTED=$(grep '^stapp\.java\.detected=' "$SCRIPT_DIR/stapp.properties" 2>/dev/null | cut -d= -f2)
    if [ -n "$DETECTED" ] && [ -x "$DETECTED" ]; then
        echo "$DETECTED"
        return
    fi

    # Bundled Java — prefer highest version from CommonFiles/Java*
    for dir in $(ls -d "$SCRIPT_DIR/CommonFiles/Java"* 2>/dev/null | sort -V -r); do
        if [ -x "$dir/bin/java" ]; then
            echo "$dir/bin/java"
            return
        fi
    done

    # JAVA_HOME (env var)
    JAVA_HOME_EXE=$(resolve_java_exe "$JAVA_HOME")
    if [ -n "$JAVA_HOME_EXE" ]; then
        echo "$JAVA_HOME_EXE"
        return
    fi

    # System java
    if command -v java &>/dev/null; then
        echo "java"
        return
    fi

    echo ""
}

JAVA_CMD=$(find_java)

if [ -z "$JAVA_CMD" ]; then
    echo "Fehler: Java wurde nicht gefunden."
    echo ""
    echo "Bitte installiere Java 17 oder neuer (empfohlen: Java 25 oder neuer):"
    echo "  Ubuntu/Debian: sudo apt install openjdk-25-jre   (oder openjdk-21-jre / openjdk-17-jre)"
    echo "  Fedora:        sudo dnf install java-25-openjdk  (oder java-21-openjdk / java-17-openjdk)"
    echo "  Arch:          sudo pacman -S jre25-openjdk      (oder jre21-openjdk / jre17-openjdk)"
    exit 1
fi

exec "$JAVA_CMD" -jar "$SCRIPT_DIR/kjupdate.jar" "$@"
