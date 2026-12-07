import QtQuick
import QtQuick.Layouts
import qs.services
import qs.modules.common
import qs.modules.common.widgets

ContentPage {
    forceWidth: true

    ContentSection {
        icon: "keyboard"
        title: Translation.tr("On-screen keyboard")

        ContentSubsection {
            title: Translation.tr("Layout")

            StyledComboBox {
                Layout.fillWidth: true
                model: ["English (US)", "German", "Russian"]
                currentIndex: Math.max(0, model.indexOf(Config.options.osk.layout))
                onActivated: index => {
                    Config.options.osk.layout = model[index];
                }
            }
        }

        ConfigSwitch {
            buttonIcon: "keep"
            text: Translation.tr("Pinned on startup")
            checked: Config.options.osk.pinnedOnStartup
            onCheckedChanged: {
                Config.options.osk.pinnedOnStartup = checked;
            }
        }
    }
}
