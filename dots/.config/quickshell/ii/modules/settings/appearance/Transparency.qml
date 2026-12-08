import QtQuick
import QtQuick.Layouts
import qs.services
import qs.modules.common
import qs.modules.common.widgets

ContentPage {
    forceWidth: true

    ContentSection {
        icon: "ev_shadow"
        title: Translation.tr("Transparency")

        ConfigSwitch {
            buttonIcon: "ev_shadow"
            text: Translation.tr("Enable transparency")
            checked: Config.options.appearance.transparency.enable
            onCheckedChanged: {
                Config.options.appearance.transparency.enable = checked;
            }
        }

        ConfigSwitch {
            buttonIcon: "auto_awesome"
            text: Translation.tr("Automatic")
            enabled: Config.options.appearance.transparency.enable
            checked: Config.options.appearance.transparency.automatic
            onCheckedChanged: {
                Config.options.appearance.transparency.automatic = checked;
            }
            StyledToolTip {
                text: Translation.tr("When enabled, the shell picks the transparency values itself")
            }
        }

        ConfigSlider {
            text: Translation.tr("Background (%)")
            enabled: !Config.options.appearance.transparency.automatic && Config.options.appearance.transparency.enable
            value: Config.options.appearance.transparency.backgroundTransparency * 100
            usePercentTooltip: false
            textWidth: 220
            buttonIcon: "opacity"
            from: 0
            to: 100
            onValueChanged: {
                Config.options.appearance.transparency.backgroundTransparency = value / 100;
            }
        }

        ConfigSlider {
            text: Translation.tr("Content (%)")
            enabled: !Config.options.appearance.transparency.automatic && Config.options.appearance.transparency.enable
            value: Config.options.appearance.transparency.contentTransparency * 100
            usePercentTooltip: false
            textWidth: 220
            buttonIcon: "opacity"
            from: 0
            to: 100
            onValueChanged: {
                Config.options.appearance.transparency.contentTransparency = value / 100;
            }
        }
    }

    ContentSection {
        icon: "blur_on"
        title: Translation.tr("Blur")

        ConfigSwitch {
            buttonIcon: "blur_on"
            text: Translation.tr("Enable blur")
            checked: Config.options.appearance.transparency.blur.enable
            onCheckedChanged: {
                Config.options.appearance.transparency.blur.enable = checked;
            }
        }

        ConfigSwitch {
            buttonIcon: "auto_awesome"
            text: Translation.tr("Automatic")
            enabled: Config.options.appearance.transparency.blur.enable
            checked: Config.options.appearance.transparency.blur.automatic
            onCheckedChanged: {
                Config.options.appearance.transparency.blur.automatic = checked;
            }
            StyledToolTip {
                text: Translation.tr("When enabled, the shell picks the blur radius itself")
            }
        }

        ConfigSlider {
            text: Translation.tr("Blur radius")
            enabled: Config.options.appearance.transparency.blur.enable && !Config.options.appearance.transparency.blur.automatic
            value: Config.options.appearance.transparency.blur.size
            usePercentTooltip: false
            textWidth: 220
            buttonIcon: "blur_on"
            from: 1
            to: 30
            onValueChanged: {
                Config.options.appearance.transparency.blur.size = Math.round(value);
            }
        }
    }
}
