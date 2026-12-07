import QtQuick
import QtQuick.Layouts
import qs.services
import qs.modules.common
import qs.modules.common.widgets

ContentPage {
    forceWidth: true

    ContentSection {
        icon: "text_format"
        title: Translation.tr("Fonts")

        Repeater {
            model: [
                {
                    key: "main",
                    title: Translation.tr("Main font"),
                    tooltip: Translation.tr("Used for general UI text"),
                    placeholder: Translation.tr("Font family name (e.g., Google Sans Flex)")
                },
                {
                    key: "numbers",
                    title: Translation.tr("Numbers font"),
                    tooltip: Translation.tr("Used for displaying numbers"),
                    placeholder: Translation.tr("Font family name")
                },
                {
                    key: "title",
                    title: Translation.tr("Title font"),
                    tooltip: Translation.tr("Used for headings and titles"),
                    placeholder: Translation.tr("Font family name")
                },
                {
                    key: "monospace",
                    title: Translation.tr("Monospace font"),
                    tooltip: Translation.tr("Used for code and terminal"),
                    placeholder: Translation.tr("Font family name (e.g., JetBrains Mono NF)")
                },
                {
                    key: "iconNerd",
                    title: Translation.tr("Nerd font icons"),
                    tooltip: Translation.tr("Font used for Nerd Font icons"),
                    placeholder: Translation.tr("Font family name (e.g., JetBrains Mono NF)")
                },
                {
                    key: "reading",
                    title: Translation.tr("Reading font"),
                    tooltip: Translation.tr("Used for reading large blocks of text"),
                    placeholder: Translation.tr("Font family name (e.g., Readex Pro)")
                },
                {
                    key: "expressive",
                    title: Translation.tr("Expressive font"),
                    tooltip: Translation.tr("Used for decorative/expressive text"),
                    placeholder: Translation.tr("Font family name (e.g., Space Grotesk)")
                }
            ]
            delegate: ContentSubsection {
                required property var modelData
                title: modelData.title
                tooltip: modelData.tooltip

                MaterialTextArea {
                    Layout.fillWidth: true
                    placeholderText: modelData.placeholder
                    text: Config.options.appearance.fonts[modelData.key]
                    wrapMode: TextEdit.NoWrap
                    onTextChanged: {
                        Config.options.appearance.fonts[modelData.key] = text;
                    }
                }
            }
        }
    }
}
