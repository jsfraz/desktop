import QtQuick
import QtQuick.Layouts
import qs.services
import qs.modules.common
import qs.modules.common.widgets

ContentPage {
    forceWidth: true

    ContentSection {
        icon: "sync_alt"
        title: Translation.tr("Parallax")

        ConfigSwitch {
            buttonIcon: "unfold_more_double"
            text: Translation.tr("Vertical")
            checked: Config.options.background.parallax.vertical
            onCheckedChanged: {
                Config.options.background.parallax.vertical = checked;
            }
        }

        ConfigSwitch {
            buttonIcon: "swap_vert"
            text: Translation.tr("Automatic vertical parallax")
            checked: Config.options.background.parallax.autoVertical
            onCheckedChanged: {
                Config.options.background.parallax.autoVertical = checked;
            }
            StyledToolTip {
                text: Translation.tr("Decides between horizontal and vertical parallax based on the wallpaper")
            }
        }

        ConfigRow {
            uniform: true
            ConfigSwitch {
                buttonIcon: "counter_1"
                text: Translation.tr("Depends on workspace")
                checked: Config.options.background.parallax.enableWorkspace
                onCheckedChanged: {
                    Config.options.background.parallax.enableWorkspace = checked;
                }
            }
            ConfigSwitch {
                buttonIcon: "side_navigation"
                text: Translation.tr("Depends on sidebars")
                checked: Config.options.background.parallax.enableSidebar
                onCheckedChanged: {
                    Config.options.background.parallax.enableSidebar = checked;
                }
            }
        }
        ConfigSpinBox {
            icon: "loupe"
            text: Translation.tr("Preferred wallpaper zoom (%)")
            value: Config.options.background.parallax.workspaceZoom * 100
            from: 10
            to: 200
            stepSize: 1
            onValueChanged: {
                Config.options.background.parallax.workspaceZoom = value / 100;
            }
        }

        ConfigSlider {
            text: Translation.tr("Widgets (%)")
            value: Config.options.background.parallax.widgetsFactor * 100
            usePercentTooltip: false
            textWidth: 220
            buttonIcon: "widgets"
            from: 0
            to: 300
            stopIndicatorValues: [120]
            onValueChanged: {
                Config.options.background.parallax.widgetsFactor = value / 100;
            }
        }
    }
}
