pragma Singleton
import qs
import qs.modules.common
import QtQuick
import Quickshell
import Quickshell.Wayland

/**
 * A nice wrapper for date and time strings.
 */
Singleton {
    id: root

    property alias inhibit: idleInhibitor.enabled
    inhibit: false

    Connections {
        target: Persistent
        function onReadyChanged() {
            if (!Persistent.isNewHyprlandInstance) {
                root.inhibit = Persistent.states.idle.inhibit;
            } else {
                Persistent.states.idle.inhibit = root.inhibit;
            }
        }
    }

    function toggleInhibit(active = null) {
        if (active !== null) {
            root.inhibit = active;
        } else {
            root.inhibit = !root.inhibit;
        }
        Persistent.states.idle.inhibit = root.inhibit;
    }

    IdleInhibitor {
        id: idleInhibitor
        window: PanelWindow {
            // Inhibitor requires a "visible" surface
            // Actually not lol
            implicitWidth: 0
            implicitHeight: 0
            color: "transparent"
            // Just in case...
            anchors {
                right: true
                bottom: true
            }
            // Make it not interactable
            mask: Region {
                item: null
            }
        }
    }

    // Accessing Idle at shell startup instantiates this singleton, so the timers below
    // run even before any UI that uses Idle (the idle inhibitor toggle) exists.
    function load() {}

    IdleMonitor {
        enabled: Config.options.idle.lock.enable
        timeout: Config.options.idle.lock.timeout * 60
        onIsIdleChanged: {
            if (isIdle) GlobalStates.lockRequested();
        }
    }

    IdleMonitor {
        enabled: Config.options.idle.blank.enable
        timeout: Config.options.idle.blank.timeout * 60
        onIsIdleChanged: {
            Quickshell.execDetached(["hyprctl", "dispatch", 'hl.dsp.dpms({ action = "' + (isIdle ? "disable" : "enable") + '" })']);
        }
    }

    IdleMonitor {
        enabled: Config.options.idle.suspend.enable
        timeout: Config.options.idle.suspend.timeout * 60
        onIsIdleChanged: {
            if (isIdle) Quickshell.execDetached(["bash", "-c", "systemctl suspend || loginctl suspend"]);
        }
    }
}
