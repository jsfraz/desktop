import QtQuick
import QtQuick.Layouts
import qs.services
import qs.modules.common
import qs.modules.common.widgets

ContentPage {
    forceWidth: true

    ContentSection {
        icon: "notification_sound"
        title: Translation.tr("Sounds")

        ConfigRow {
            uniform: true
            ConfigSwitch {
                buttonIcon: "battery_android_full"
                text: Translation.tr("Battery")
                checked: Config.options.sounds.battery
                onCheckedChanged: {
                    Config.options.sounds.battery = checked;
                }
            }
            ConfigSwitch {
                buttonIcon: "av_timer"
                text: Translation.tr("Pomodoro")
                checked: Config.options.sounds.pomodoro
                onCheckedChanged: {
                    Config.options.sounds.pomodoro = checked;
                }
            }
        }

        ConfigTextField {
            icon: "library_music"
            text: Translation.tr("Sound theme")
            value: Config.options.sounds.theme
            placeholder: "freedesktop"
            onEdited: newValue => {
                Config.options.sounds.theme = newValue;
            }
        }
    }
}
