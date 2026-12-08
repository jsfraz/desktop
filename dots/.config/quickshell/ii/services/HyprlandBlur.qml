pragma Singleton
pragma ComponentBehavior: Bound

import QtQuick
import Quickshell
import qs.modules.common
import qs.services

/**
 * Applies the shell's blur settings to Hyprland.
 */
Singleton {
    id: root

    readonly property bool blurEnabled: Config.options.appearance.transparency.blur.enable
    readonly property bool automatic: Config.options.appearance.transparency.blur.automatic
    readonly property int manualSize: Config.options.appearance.transparency.blur.size
    readonly property int effectiveSize: root.automatic ? Appearance.autoBlurSize : root.manualSize

    property bool loaded: false
    property bool applied: false
    property bool appliedEnabled: false
    property int appliedSize: -1

    function load() {
        root.loaded = true;
        root.apply();
    }

    function apply() {
        if (!root.loaded || !Config.ready) return;

        const enabled = root.blurEnabled;
        const size = Math.max(1, Math.round(root.effectiveSize));
        if (root.applied && enabled === root.appliedEnabled && (!enabled || size === root.appliedSize)) return;

        root.applied = true;
        root.appliedEnabled = enabled;
        root.appliedSize = size;

        let command = `hyprctl keyword decoration:blur:enabled ${enabled ? "true" : "false"}`;
        if (enabled) command += `; hyprctl keyword decoration:blur:size ${size}`;
        Quickshell.execDetached(["bash", "-c", command]);

        HyprlandConfig.setMany({
            "decoration:blur:enabled": enabled ? "true" : "false",
            "decoration:blur:size": String(size)
        });
    }

    onBlurEnabledChanged: root.apply()
    onEffectiveSizeChanged: root.apply()

    Connections {
        target: Config
        function onReadyChanged() {
            root.apply();
        }
    }
}
