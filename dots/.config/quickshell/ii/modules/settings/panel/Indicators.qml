import QtQuick
import QtQuick.Layouts
import qs.services
import qs.modules.common
import qs.modules.common.widgets

ContentPage {
    forceWidth: true

    ContentSection {
        icon: "notifications"
        title: Translation.tr("Notifications")

        ConfigSwitch {
            buttonIcon: "counter_2"
            text: Translation.tr("Unread indicator: show count")
            checked: Config.options.bar.indicators.notifications.showUnreadCount
            onCheckedChanged: {
                Config.options.bar.indicators.notifications.showUnreadCount = checked;
            }
        }
    }

    ContentSection {
        icon: "tooltip"
        title: Translation.tr("Tooltips")

        ConfigSwitch {
            buttonIcon: "ads_click"
            text: Translation.tr("Click to show")
            checked: Config.options.bar.tooltips.clickToShow
            onCheckedChanged: {
                Config.options.bar.tooltips.clickToShow = checked;
            }
        }
    }

    ContentSection {
        icon: "monitor_heart"
        title: Translation.tr("Resource usage")

        ConfigSwitch {
            buttonIcon: "memory"
            text: Translation.tr("Show CPU usage")
            checked: Config.options.bar.resources.alwaysShowCpu
            onCheckedChanged: {
                Config.options.bar.resources.alwaysShowCpu = checked;
            }
        }

        ConfigSwitch {
            buttonIcon: "swap_horiz"
            text: Translation.tr("Show swap usage")
            checked: Config.options.bar.resources.alwaysShowSwap
            onCheckedChanged: {
                Config.options.bar.resources.alwaysShowSwap = checked;
            }
        }

        ConfigSpinBox {
            icon: "warning"
            text: Translation.tr("CPU warning threshold (%)")
            value: Config.options.bar.resources.cpuWarningThreshold
            from: 0
            to: 100
            stepSize: 5
            onValueChanged: {
                Config.options.bar.resources.cpuWarningThreshold = value;
            }
        }

        ConfigSpinBox {
            icon: "warning"
            text: Translation.tr("Memory warning threshold (%)")
            value: Config.options.bar.resources.memoryWarningThreshold
            from: 0
            to: 100
            stepSize: 5
            onValueChanged: {
                Config.options.bar.resources.memoryWarningThreshold = value;
            }
        }

        ConfigSpinBox {
            icon: "warning"
            text: Translation.tr("Swap warning threshold (%)")
            value: Config.options.bar.resources.swapWarningThreshold
            from: 0
            to: 100
            stepSize: 5
            onValueChanged: {
                Config.options.bar.resources.swapWarningThreshold = value;
            }
        }
    }
}
