import QtQuick
import QtQuick.Layouts
import Quickshell
import qs.services
import qs.modules.common
import qs.modules.common.widgets

ContentPage {
    forceWidth: true

    ContentSection {
        icon: "monitor"
        title: Translation.tr("Monitors")

        Repeater {
            model: HyprlandData.monitors
            delegate: Rectangle {
                id: monitorEntry
                required property var modelData

                Layout.fillWidth: true
                implicitHeight: monitorRow.implicitHeight + 16
                radius: Appearance.rounding.normal
                color: Appearance.colors.colLayer2

                RowLayout {
                    id: monitorRow
                    anchors {
                        fill: parent
                        leftMargin: 16
                        rightMargin: 16
                    }
                    spacing: 12

                    MaterialSymbol {
                        text: "monitor"
                        iconSize: Appearance.font.pixelSize.larger
                        color: Appearance.colors.colOnLayer2
                    }
                    ColumnLayout {
                        Layout.fillWidth: true
                        spacing: 2
                        StyledText {
                            text: monitorEntry.modelData.name + (monitorEntry.modelData.focused ? "  •" : "")
                            font.pixelSize: Appearance.font.pixelSize.normal
                            color: Appearance.colors.colOnLayer2
                        }
                        StyledText {
                            text: Translation.tr("%1 × %2 @ %3 Hz · scale %4 · transform %5")
                                .arg(monitorEntry.modelData.width)
                                .arg(monitorEntry.modelData.height)
                                .arg(Math.round(monitorEntry.modelData.refreshRate))
                                .arg(monitorEntry.modelData.scale)
                                .arg(monitorEntry.modelData.transform)
                            font.pixelSize: Appearance.font.pixelSize.small
                            color: Appearance.colors.colSubtext
                        }
                    }
                }
            }
        }
    }

    ContentSection {
        icon: "edit"
        title: Translation.tr("Configuration")

        StyledText {
            Layout.fillWidth: true
            text: Translation.tr("Monitors are configured by Hyprland, not by the shell. Edit the monitor entries in the file below, then reload Hyprland.")
            font.pixelSize: Appearance.font.pixelSize.small
            color: Appearance.colors.colSubtext
            wrapMode: Text.Wrap
        }

        RippleButtonWithIcon {
            Layout.fillWidth: true
            materialIcon: "open_in_new"
            mainText: Translation.tr("Open monitor configuration")
            onClicked: {
                Quickshell.execDetached(["xdg-open", `${Directories.config}/hypr/hyprland/general.lua`]);
            }
        }

        RippleButtonWithIcon {
            Layout.fillWidth: true
            materialIcon: "content_copy"
            mainText: Translation.tr("Copy configuration path")
            onClicked: {
                Quickshell.clipboardText = `${Directories.config}/hypr/hyprland/general.lua`;
            }
        }
    }
}
