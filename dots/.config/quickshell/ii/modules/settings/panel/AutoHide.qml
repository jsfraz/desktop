import QtQuick
import QtQuick.Layouts
import qs.services
import qs.modules.common
import qs.modules.common.widgets

ContentPage {
    forceWidth: true

    ContentSection {
        icon: "shelf_auto_hide"
        title: Translation.tr("Auto-hide")

        ConfigSwitch {
            buttonIcon: "visibility_off"
            text: Translation.tr("Automatically hide")
            checked: Config.options.bar.autoHide.enable
            onCheckedChanged: {
                Config.options.bar.autoHide.enable = checked;
            }
        }

        ConfigSpinBox {
            icon: "height"
            text: Translation.tr("Hover region width (px)")
            value: Config.options.bar.autoHide.hoverRegionWidth
            from: 1
            to: 20
            stepSize: 1
            onValueChanged: {
                Config.options.bar.autoHide.hoverRegionWidth = value;
            }
        }

        ConfigSwitch {
            buttonIcon: "open_in_full"
            text: Translation.tr("Push windows aside")
            checked: Config.options.bar.autoHide.pushWindows
            onCheckedChanged: {
                Config.options.bar.autoHide.pushWindows = checked;
            }
        }
    }

    ContentSection {
        icon: "keyboard_command_key"
        title: Translation.tr("Show when pressing Super")

        ConfigSwitch {
            buttonIcon: "check"
            text: Translation.tr("Enable")
            checked: Config.options.bar.autoHide.showWhenPressingSuper.enable
            onCheckedChanged: {
                Config.options.bar.autoHide.showWhenPressingSuper.enable = checked;
            }
        }

        ConfigSpinBox {
            icon: "timer"
            text: Translation.tr("Delay (ms)")
            enabled: Config.options.bar.autoHide.showWhenPressingSuper.enable
            value: Config.options.bar.autoHide.showWhenPressingSuper.delay
            from: 0
            to: 1000
            stepSize: 10
            onValueChanged: {
                Config.options.bar.autoHide.showWhenPressingSuper.delay = value;
            }
        }
    }
}
