import QtQuick
import QtQuick.Layouts
import qs.services
import qs.modules.common
import qs.modules.common.widgets

ContentPage {
    forceWidth: true

    ContentSection {
        icon: "call_to_action"
        title: Translation.tr("Dock")

        ConfigSwitch {
            buttonIcon: "check"
            text: Translation.tr("Enable")
            checked: Config.options.dock.enable
            onCheckedChanged: {
                Config.options.dock.enable = checked;
            }
        }

        ConfigRow {
            uniform: true
            ConfigSwitch {
                buttonIcon: "highlight_mouse_cursor"
                text: Translation.tr("Hover to reveal")
                checked: Config.options.dock.hoverToReveal
                onCheckedChanged: {
                    Config.options.dock.hoverToReveal = checked;
                }
            }
            ConfigSwitch {
                buttonIcon: "keep"
                text: Translation.tr("Pinned on startup")
                checked: Config.options.dock.pinnedOnStartup
                onCheckedChanged: {
                    Config.options.dock.pinnedOnStartup = checked;
                }
            }
        }
        ConfigSwitch {
            buttonIcon: "colors"
            text: Translation.tr("Tint app icons")
            checked: Config.options.dock.monochromeIcons
            onCheckedChanged: {
                Config.options.dock.monochromeIcons = checked;
            }
        }

        ConfigRow {
            uniform: true
            ConfigSpinBox {
                icon: "height"
                text: Translation.tr("Height")
                value: Config.options.dock.height
                from: 30
                to: 150
                stepSize: 2
                onValueChanged: {
                    Config.options.dock.height = value;
                }
            }
            ConfigSpinBox {
                icon: "vertical_align_bottom"
                text: Translation.tr("Hover region height")
                value: Config.options.dock.hoverRegionHeight
                from: 1
                to: 30
                stepSize: 1
                onValueChanged: {
                    Config.options.dock.hoverRegionHeight = value;
                }
            }
        }

        ConfigTextField {
            icon: "push_pin"
            text: Translation.tr("Pinned apps")
            value: (Config.options.dock.pinnedApps ?? []).join(", ")
            placeholder: Translation.tr("Comma-separated app IDs")
            onEdited: newValue => {
                Config.options.dock.pinnedApps = newValue.split(",").map(name => name.trim()).filter(name => name.length > 0);
            }
        }

        ConfigTextField {
            icon: "block"
            text: Translation.tr("Ignored apps (regex)")
            value: (Config.options.dock.ignoredAppRegexes ?? []).join(", ")
            placeholder: Translation.tr("Comma-separated regexes")
            onEdited: newValue => {
                Config.options.dock.ignoredAppRegexes = newValue.split(",").map(name => name.trim()).filter(name => name.length > 0);
            }
        }
    }
}
