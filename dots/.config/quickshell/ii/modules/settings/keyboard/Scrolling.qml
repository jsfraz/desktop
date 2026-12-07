import QtQuick
import QtQuick.Layouts
import qs.services
import qs.modules.common
import qs.modules.common.widgets

ContentPage {
    forceWidth: true

    ContentSection {
        icon: "swap_vert"
        title: Translation.tr("Scrolling")

        ConfigSwitch {
            buttonIcon: "touch_app"
            text: Translation.tr("Faster scrolling with touchpad")
            checked: Config.options.interactions.scrolling.fasterTouchpadScroll
            onCheckedChanged: {
                Config.options.interactions.scrolling.fasterTouchpadScroll = checked;
            }
        }

        ConfigSpinBox {
            icon: "speed"
            text: Translation.tr("Mouse scroll delta threshold")
            value: Config.options.interactions.scrolling.mouseScrollDeltaThreshold
            from: 1
            to: 500
            stepSize: 10
            onValueChanged: {
                Config.options.interactions.scrolling.mouseScrollDeltaThreshold = value;
            }
            StyledToolTip {
                text: Translation.tr("A scroll delta at or above this value is treated as a mouse wheel instead of a touchpad")
            }
        }

        ConfigSpinBox {
            icon: "mouse"
            text: Translation.tr("Mouse scroll factor")
            value: Config.options.interactions.scrolling.mouseScrollFactor
            from: 1
            to: 500
            stepSize: 10
            onValueChanged: {
                Config.options.interactions.scrolling.mouseScrollFactor = value;
            }
        }

        ConfigSpinBox {
            icon: "touch_app"
            text: Translation.tr("Touchpad scroll factor")
            value: Config.options.interactions.scrolling.touchpadScrollFactor
            from: 1
            to: 1000
            stepSize: 10
            onValueChanged: {
                Config.options.interactions.scrolling.touchpadScrollFactor = value;
            }
        }
    }
}
