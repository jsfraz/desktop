import QtQuick
import QtQuick.Layouts
import Quickshell
import qs.services
import qs.modules.common
import qs.modules.common.widgets

ContentPage {
    forceWidth: true

    ContentSection {
        icon: "keyboard"
        title: Translation.tr("Keyboard")

        RippleButtonWithIcon {
            Layout.fillWidth: true
            materialIcon: "keyboard"
            mainText: Translation.tr("Layout and repeat rate")
            onClicked: Quickshell.execDetached(["kcmshell6", "kcm_keyboard"])
        }
        RippleButtonWithIcon {
            Layout.fillWidth: true
            materialIcon: "keyboard_command_key"
            mainText: Translation.tr("Keyboard shortcuts")
            onClicked: Quickshell.execDetached(["kcmshell6", "kcm_keys"])
        }
    }

    ContentSection {
        icon: "mouse"
        title: Translation.tr("Mouse and touchpad")

        RippleButtonWithIcon {
            Layout.fillWidth: true
            materialIcon: "mouse"
            mainText: Translation.tr("Mouse")
            onClicked: Quickshell.execDetached(["kcmshell6", "kcm_mouse"])
        }
        RippleButtonWithIcon {
            Layout.fillWidth: true
            materialIcon: "touch_app"
            mainText: Translation.tr("Touchpad")
            onClicked: Quickshell.execDetached(["kcmshell6", "kcm_touchpad"])
        }
    }
}
