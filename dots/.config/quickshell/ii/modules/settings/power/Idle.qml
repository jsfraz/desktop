import QtQuick
import QtQuick.Layouts
import qs.services
import qs.modules.common
import qs.modules.common.widgets

ContentPage {
    forceWidth: true

    ContentSection {
        icon: "bedtime"
        title: Translation.tr("Idle")

        ConfigSwitch {
            buttonIcon: "monitor"
            text: Translation.tr("Turn off screen when idle")
            checked: Config.options.idle.blank.enable
            onCheckedChanged: {
                Config.options.idle.blank.enable = checked;
            }
        }

        ConfigSpinBox {
            icon: "timer"
            text: Translation.tr("Turn off screen after (minutes)")
            value: Config.options.idle.blank.timeout
            from: 1
            to: 120
            stepSize: 1
            enabled: Config.options.idle.blank.enable
            onValueChanged: {
                Config.options.idle.blank.timeout = value;
            }
        }

        ConfigSwitch {
            buttonIcon: "bedtime"
            text: Translation.tr("Suspend when idle")
            checked: Config.options.idle.suspend.enable
            onCheckedChanged: {
                Config.options.idle.suspend.enable = checked;
            }
        }

        ConfigSpinBox {
            icon: "timer"
            text: Translation.tr("Suspend after (minutes)")
            value: Config.options.idle.suspend.timeout
            from: 1
            to: 120
            stepSize: 1
            enabled: Config.options.idle.suspend.enable
            onValueChanged: {
                Config.options.idle.suspend.timeout = value;
            }
        }
    }
}
