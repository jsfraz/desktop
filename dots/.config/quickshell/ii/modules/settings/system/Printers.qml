import QtQuick
import QtQuick.Layouts
import qs.services
import qs.modules.common
import qs.modules.common.widgets

ContentPage {
    forceWidth: true

    ContentSection {
        icon: "print"
        title: Translation.tr("Printers")

        StyledText {
            Layout.fillWidth: true
            text: Translation.tr("Printing is not managed by the shell. CUPS is not installed on this system, so there is nothing to list or configure here yet.")
            font.pixelSize: Appearance.font.pixelSize.small
            color: Appearance.colors.colSubtext
            wrapMode: Text.Wrap
        }
    }
}
