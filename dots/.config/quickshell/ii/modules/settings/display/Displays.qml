import QtQuick
import QtQuick.Layouts
import Quickshell
import qs.services
import qs.modules.common
import qs.modules.common.widgets

ContentPage {
    forceWidth: true
    title: Translation.tr("Displays")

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

    ContentSection {
        icon: "fullscreen_exit"
        title: Translation.tr("Screen round corner")

        ConfigSelectionArray {
            currentValue: Config.options.appearance.fakeScreenRounding
            onSelected: newValue => {
                Config.options.appearance.fakeScreenRounding = newValue;
            }
            options: [
                {
                    displayName: Translation.tr("No"),
                    icon: "close",
                    value: 0
                },
                {
                    displayName: Translation.tr("Yes"),
                    icon: "check",
                    value: 1
                },
                {
                    displayName: Translation.tr("When not fullscreen"),
                    icon: "fullscreen_exit",
                    value: 2
                }
            ]
        }
    }

    ContentSection {
        icon: "nightlight"
        title: Translation.tr("Night light")

        ConfigSwitch {
            buttonIcon: "check"
            text: Translation.tr("Automatic")
            checked: Config.options.light.night.automatic
            onCheckedChanged: {
                Config.options.light.night.automatic = checked;
            }
            StyledToolTip {
                text: Translation.tr("Turns the warm color filter on between the times below")
            }
        }

        ConfigTextField {
            icon: "schedule"
            text: Translation.tr("From")
            value: Config.options.light.night.from
            placeholder: "19:00"
            onEdited: newValue => {
                Config.options.light.night.from = newValue;
            }
        }

        ConfigTextField {
            icon: "schedule"
            text: Translation.tr("To")
            value: Config.options.light.night.to
            placeholder: "06:30"
            onEdited: newValue => {
                Config.options.light.night.to = newValue;
            }
        }

        ConfigSpinBox {
            icon: "thermostat"
            text: Translation.tr("Color temperature (K)")
            value: Config.options.light.night.colorTemperature
            from: 1000
            to: 6500
            stepSize: 100
            onValueChanged: {
                Config.options.light.night.colorTemperature = value;
            }
        }
    }
}
