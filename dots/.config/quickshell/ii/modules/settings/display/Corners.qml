import QtQuick
import QtQuick.Layouts
import qs.services
import qs.modules.common
import qs.modules.common.widgets

ContentPage {
    forceWidth: true

    ContentSection {
        icon: "fullscreen_exit"
        title: Translation.tr("Screen round corner")

        ConfigSelectionArray {
            currentValue: Config.options.appearance.fakeScreenRounding
            onSelected: newValue => {
                Config.options.appearance.fakeScreenRounding = newValue;
            }
            options: [
                {
                    displayName: Translation.tr("No"),
                    icon: "close",
                    value: 0
                },
                {
                    displayName: Translation.tr("Yes"),
                    icon: "check",
                    value: 1
                },
                {
                    displayName: Translation.tr("When not fullscreen"),
                    icon: "fullscreen_exit",
                    value: 2
                }
            ]
        }
    }
}
