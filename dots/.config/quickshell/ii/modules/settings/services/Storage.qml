import QtQuick
import QtQuick.Layouts
import qs.services
import qs.modules.common
import qs.modules.common.widgets

ContentPage {
    forceWidth: true

    ContentSection {
        icon: "file_open"
        title: Translation.tr("Save paths")

        ContentSubsection {
            title: Translation.tr("Video recording path")

            MaterialTextArea {
                Layout.fillWidth: true
                placeholderText: Translation.tr("Video Recording Path")
                text: Config.options.screenRecord.savePath
                wrapMode: TextEdit.Wrap
                onTextChanged: {
                    Config.options.screenRecord.savePath = text;
                }
            }
        }

        ContentSubsection {
            title: Translation.tr("Screenshot path")
            tooltip: Translation.tr("Leave empty to only copy to the clipboard")

            MaterialTextArea {
                Layout.fillWidth: true
                placeholderText: Translation.tr("Screenshot Path (leave empty to just copy)")
                text: Config.options.screenSnip.savePath
                wrapMode: TextEdit.Wrap
                onTextChanged: {
                    Config.options.screenSnip.savePath = text;
                }
            }
        }
    }
}
