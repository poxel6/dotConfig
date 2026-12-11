#!/usr/bin/env bash
# Re-create the lock screen after resume so hyprlock opens a fresh
# fprintd session.
#
# Why: python3-validity + open-fprintd are restarted on resume by
# python3-validity-suspend-hotfix.service. A hyprlock instance that was
# already running before sleep keeps a dead fprintd device proxy/claim, so
# fingerprint auth is silently dead for the rest of that lock session
# (upstream hyprlock PRs #1049/#1098/#1095).
#
# Requires misc:allow_session_lock_restore = true in Hyprland, otherwise the
# replacement hyprlock instance is denied while the session is still locked.

set -u

# Keep the panel dark while we swap the lock client.
hyprctl dispatch dpms off >/dev/null 2>&1 || true

# Wait until open-fprintd has the reader registered again (up to ~6s).
for _ in $(seq 1 24); do
    if timeout 2 fprintd-list "$USER" >/dev/null 2>&1; then
        break
    fi
    sleep 0.25
done

if pgrep -x hyprlock >/dev/null; then
    # Kill the stale lock and wait for Hyprland to release it.
    pkill -x hyprlock
    for _ in $(seq 1 20); do
        pgrep -x hyprlock >/dev/null || break
        sleep 0.1
    done

    setsid -f hyprlock

    # Safety net: if the first attempt died, try once more.
    for _ in $(seq 1 30); do
        pgrep -x hyprlock >/dev/null && break
        sleep 0.1
    done
    pgrep -x hyprlock >/dev/null || setsid -f hyprlock

    # Give the new instance a moment to grab the lock and start verifying.
    sleep 0.7
else
    # No lock survived the sleep; lock now with a fresh instance.
    loginctl lock-session
fi

hyprctl dispatch dpms on >/dev/null 2>&1 || true
