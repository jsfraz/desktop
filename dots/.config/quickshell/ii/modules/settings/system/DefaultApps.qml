import QtQuick
import QtQuick.Layouts
import qs.services
import qs.modules.common
import qs.modules.common.widgets

ContentPage {
    forceWidth: true

    ContentSection {
        icon: "apps"
        title: Translation.tr("Default apps")

        StyledText {
            Layout.fillWidth: true
            text: Translation.tr("Commands that the shell runs for these actions")
            font.pixelSize: Appearance.font.pixelSize.small
            color: Appearance.colors.colSubtext
            wrapMode: Text.Wrap
        }

        ConfigTextField {
            icon: "terminal"
            text: Translation.tr("Terminal")
            value: Config.options.apps.terminal
            onEdited: newValue => {
                Config.options.apps.terminal = newValue;
            }
        }
        ConfigTextField {
            icon: "system_update"
            text: Translation.tr("System update")
            value: Config.options.apps.update
            onEdited: newValue => {
                Config.options.apps.update = newValue;
            }
        }
        ConfigTextField {
            icon: "monitor_heart"
            text: Translation.tr("Task manager")
            value: Config.options.apps.taskManager
            onEdited: newValue => {
                Config.options.apps.taskManager = newValue;
            }
        }
        ConfigTextField {
            icon: "wifi"
            text: Translation.tr("Network settings")
            value: Config.options.apps.network
            onEdited: newValue => {
                Config.options.apps.network = newValue;
            }
        }
        ConfigTextField {
            icon: "settings_ethernet"
            text: Translation.tr("Ethernet settings")
            value: Config.options.apps.networkEthernet
            onEdited: newValue => {
                Config.options.apps.networkEthernet = newValue;
            }
        }
        ConfigTextField {
            icon: "bluetooth"
            text: Translation.tr("Bluetooth settings")
            value: Config.options.apps.bluetooth
            onEdited: newValue => {
                Config.options.apps.bluetooth = newValue;
            }
        }
        ConfigTextField {
            icon: "tune"
            text: Translation.tr("Volume mixer")
            value: Config.options.apps.volumeMixer
            onEdited: newValue => {
                Config.options.apps.volumeMixer = newValue;
            }
        }
        ConfigTextField {
            icon: "person"
            text: Translation.tr("Manage user")
            value: Config.options.apps.manageUser
            onEdited: newValue => {
                Config.options.apps.manageUser = newValue;
            }
        }
        ConfigTextField {
            icon: "key"
            text: Translation.tr("Change password")
            value: Config.options.apps.changePassword
            onEdited: newValue => {
                Config.options.apps.changePassword = newValue;
            }
        }
    }
}
