import QtQuick
import QtQuick.Layouts
import qs.services
import qs.modules.common
import qs.modules.common.widgets

ContentPage {
    forceWidth: true
    title: Translation.tr("Power")

    ContentSection {
        icon: "battery_android_full"
        title: Translation.tr("Battery")

        ConfigRow {
            uniform: true
            ConfigSpinBox {
                icon: "warning"
                text: Translation.tr("Low warning")
                value: Config.options.battery.low
                from: 0
                to: 100
                stepSize: 5
                onValueChanged: {
                    Config.options.battery.low = value;
                }
            }
            ConfigSpinBox {
                icon: "dangerous"
                text: Translation.tr("Critical warning")
                value: Config.options.battery.critical
                from: 0
                to: 100
                stepSize: 5
                onValueChanged: {
                    Config.options.battery.critical = value;
                }
            }
        }
        ConfigRow {
            uniform: false
            Layout.fillWidth: false
            ConfigSwitch {
                buttonIcon: "pause"
                text: Translation.tr("Automatic suspend")
                checked: Config.options.battery.automaticSuspend
                onCheckedChanged: {
                    Config.options.battery.automaticSuspend = checked;
                }
                StyledToolTip {
                    text: Translation.tr("Automatically suspends the system when battery is low")
                }
            }
            ConfigSpinBox {
                enabled: Config.options.battery.automaticSuspend
                text: Translation.tr("at")
                value: Config.options.battery.suspend
                from: 0
                to: 100
                stepSize: 5
                onValueChanged: {
                    Config.options.battery.suspend = value;
                }
            }
        }
        ConfigRow {
            uniform: true
            ConfigSpinBox {
                icon: "charger"
                text: Translation.tr("Full warning")
                value: Config.options.battery.full
                from: 0
                to: 101
                stepSize: 5
                onValueChanged: {
                    Config.options.battery.full = value;
                }
            }
        }
    }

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
