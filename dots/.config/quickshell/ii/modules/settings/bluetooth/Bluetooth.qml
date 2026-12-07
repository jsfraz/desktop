import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Bluetooth
import qs.services
import qs.modules.common
import qs.modules.common.widgets
import "../../ii/sidebarRight/bluetoothDevices" as SidebarBluetooth

ContentPage {
    forceWidth: true
    title: Translation.tr("Bluetooth")
    subtitle: BluetoothStatus.enabled ? Translation.tr("On") : Translation.tr("Off")
    actionIcon: "settings"
    onActionClicked: {
        Quickshell.execDetached(["bash", "-c", `${Config.options.apps.bluetooth}`]);
    }

    ConfigSwitch {
        buttonIcon: "bluetooth"
        text: Translation.tr("Enable Bluetooth")
        enabled: BluetoothStatus.available
        checked: BluetoothStatus.enabled
        onCheckedChanged: {
            if (Bluetooth.defaultAdapter)
                Bluetooth.defaultAdapter.enabled = checked;
        }
    }

    ContentSection {
        icon: "devices"
        title: Translation.tr("Devices")

        Item {
            Layout.fillWidth: true
            Layout.preferredHeight: 360

            StyledListView {
                anchors.fill: parent
                clip: true
                spacing: 2
                animateAppearance: false
                animateMovement: false

                // Array model only, no ScriptModel: ScriptModel can leave delegates
                // behind when the list is emptied (e.g. when Bluetooth is turned off).
                model: BluetoothStatus.enabled ? BluetoothStatus.friendlyDeviceList : []
                delegate: SidebarBluetooth.BluetoothDeviceItem {
                    required property BluetoothDevice modelData
                    width: ListView.view.width
                    device: modelData
                }
            }

            PagePlaceholder {
                icon: "bluetooth_disabled"
                title: Translation.tr("No devices")
                description: BluetoothStatus.enabled ? "" : Translation.tr("Turn on Bluetooth to see devices")
                shown: !BluetoothStatus.enabled || BluetoothStatus.friendlyDeviceList.length === 0
            }
        }
    }
}
