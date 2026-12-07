import QtQuick
import QtQuick.Layouts
import qs.services
import qs.modules.common
import qs.modules.common.widgets

ContentPage {
    forceWidth: true

    ContentSection {
        icon: "apps"
        title: Translation.tr("Pinned apps")

        ConfigTextField {
            icon: "push_pin"
            text: Translation.tr("Pinned apps")
            value: (Config.options.launcher.pinnedApps ?? []).join(", ")
            placeholder: Translation.tr("Comma-separated app IDs")
            onEdited: newValue => {
                Config.options.launcher.pinnedApps = newValue.split(",").map(name => name.trim()).filter(name => name.length > 0);
            }
        }
    }
}
