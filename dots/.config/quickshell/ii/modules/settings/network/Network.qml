import QtQuick
import QtQuick.Layouts
import Quickshell
import qs.services
import qs.services.network
import qs.modules.common
import qs.modules.common.widgets
import "../../ii/sidebarRight/wifiNetworks" as SidebarWifi

ContentPage {
    forceWidth: true
    title: Translation.tr("Network")
    subtitle: Network.ethernet
        ? Translation.tr("Connected via Ethernet: %1").arg(Network.networkName)
        : (Network.wifiEnabled && Network.wifiStatus === "connected")
            ? Translation.tr("Connected to %1").arg(Network.networkName)
            : Translation.tr("Not connected")
    actionIcon: "settings"
    onActionClicked: {
        Quickshell.execDetached(["bash", "-c", `${Network.ethernet ? Config.options.apps.networkEthernet : Config.options.apps.network}`]);
    }

    ConfigSwitch {
        buttonIcon: "wifi"
        text: Translation.tr("Enable Wi-Fi")
        checked: Network.wifiEnabled
        // onClicked, not onCheckedChanged: writing `checked` by hand would break the
        // binding above and leave the switch out of sync while nmcli changes the radio.
        onClicked: Network.enableWifi(!Network.wifiEnabled)
    }

    ContentSection {
        icon: "wifi_find"
        title: Translation.tr("Available networks")

        RippleButtonWithIcon {
            Layout.fillWidth: true
            materialIcon: "refresh"
            mainText: Translation.tr("Rescan networks")
            enabled: Network.wifiEnabled && !Network.wifiScanning
            onClicked: Network.rescanWifi()
        }

        StyledIndeterminateProgressBar {
            visible: Network.wifiScanning
            Layout.fillWidth: true
        }

        Item {
            Layout.fillWidth: true
            Layout.preferredHeight: 360

            StyledListView {
                anchors.fill: parent
                clip: true
                spacing: 2
                animateAppearance: false
                animateMovement: false

                // A plain array model, not ScriptModel: ScriptModel leaves delegates
                // behind when the list is emptied (e.g. when the radio is turned off).
                model: Network.wifiEnabled ? Network.friendlyWifiNetworks.filter(network => network && network.ssid) : []
                delegate: SidebarWifi.WifiNetworkItem {
                    required property WifiAccessPoint modelData
                    width: ListView.view.width
                    wifiNetwork: modelData
                }
            }

            PagePlaceholder {
                icon: "wifi_find"
                title: Translation.tr("No networks")
                description: Network.wifiEnabled ? "" : Translation.tr("Turn on Wi-Fi to see networks")
                shown: !Network.wifiScanning && (!Network.wifiEnabled || Network.friendlyWifiNetworks.length === 0)
            }
        }
    }
}
