import QtQuick
import QtQuick.Layouts
import qs.services
import qs.modules.common
import qs.modules.common.widgets

ContentPage {
    forceWidth: true
    title: Translation.tr("Lock screen")

    ContentSection {
        ConfigSwitch {
            buttonIcon: "water_drop"
            text: Translation.tr('Use Hyprlock (instead of Quickshell)')
            checked: Config.options.lock.useHyprlock
            onCheckedChanged: {
                Config.options.lock.useHyprlock = checked;
            }
            StyledToolTip {
                text: Translation.tr("If you want to somehow use fingerprint unlock...")
            }
        }

        ConfigSwitch {
            buttonIcon: "account_circle"
            text: Translation.tr('Launch on startup')
            checked: Config.options.lock.launchOnStartup
            onCheckedChanged: {
                Config.options.lock.launchOnStartup = checked;
            }
        }

        ConfigSwitch {
            buttonIcon: "lock_clock"
            text: Translation.tr("Lock screen when idle")
            checked: Config.options.idle.lock.enable
            onCheckedChanged: {
                Config.options.idle.lock.enable = checked;
            }
        }

        ConfigSpinBox {
            icon: "timer"
            text: Translation.tr("Lock after (minutes)")
            value: Config.options.idle.lock.timeout
            from: 1
            to: 120
            stepSize: 1
            enabled: Config.options.idle.lock.enable
            onValueChanged: {
                Config.options.idle.lock.timeout = value;
            }
        }
    }

    ContentSection {
        icon: "shield"
        title: Translation.tr("Security")

        ConfigSwitch {
            buttonIcon: "settings_power"
            text: Translation.tr('Require password to power off/restart')
            checked: Config.options.lock.security.requirePasswordToPower
            onCheckedChanged: {
                Config.options.lock.security.requirePasswordToPower = checked;
            }
            StyledToolTip {
                text: Translation.tr("Remember that on most devices one can always hold the power button to force shutdown\nThis only makes it a tiny bit harder for accidents to happen")
            }
        }

        ConfigSwitch {
            buttonIcon: "key_vertical"
            text: Translation.tr('Also unlock keyring')
            checked: Config.options.lock.security.unlockKeyring
            onCheckedChanged: {
                Config.options.lock.security.unlockKeyring = checked;
            }
            StyledToolTip {
                text: Translation.tr("This is usually safe and needed for your browser and AI sidebar anyway\nMostly useful for those who use lock on startup instead of a display manager that does it (GDM, SDDM, etc.)")
            }
        }
    }

    ContentSection {
        icon: "palette"
        title: Translation.tr("Style")

        ConfigSwitch {
            buttonIcon: "center_focus_weak"
            text: Translation.tr('Center clock')
            checked: Config.options.lock.centerClock
            onCheckedChanged: {
                Config.options.lock.centerClock = checked;
            }
        }

        ConfigSwitch {
            buttonIcon: "info"
            text: Translation.tr('Show "Locked" text')
            checked: Config.options.lock.showLockedText
            onCheckedChanged: {
                Config.options.lock.showLockedText = checked;
            }
        }

        ConfigSwitch {
            buttonIcon: "shapes"
            text: Translation.tr('Use varying shapes for password characters')
            checked: Config.options.lock.materialShapeChars
            onCheckedChanged: {
                Config.options.lock.materialShapeChars = checked;
            }
        }
    }

    ContentSection {
        icon: "blur_on"
        title: Translation.tr("Blur")

        ConfigSwitch {
            buttonIcon: "blur_on"
            text: Translation.tr('Enable blur')
            checked: Config.options.lock.blur.enable
            onCheckedChanged: {
                Config.options.lock.blur.enable = checked;
            }
        }

        ConfigSpinBox {
            icon: "blur_circular"
            text: Translation.tr("Blur radius")
            enabled: Config.options.lock.blur.enable
            value: Config.options.lock.blur.radius
            from: 0
            to: 200
            stepSize: 5
            onValueChanged: {
                Config.options.lock.blur.radius = value;
            }
        }

        ConfigSpinBox {
            icon: "loupe"
            text: Translation.tr("Extra wallpaper zoom (%)")
            value: Config.options.lock.blur.extraZoom * 100
            from: 1
            to: 150
            stepSize: 2
            onValueChanged: {
                Config.options.lock.blur.extraZoom = value / 100;
            }
        }
    }
}
