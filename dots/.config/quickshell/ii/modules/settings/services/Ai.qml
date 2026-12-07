import QtQuick
import QtQuick.Layouts
import qs.services
import qs.modules.common
import qs.modules.common.widgets

ContentPage {
    forceWidth: true

    ContentSection {
        icon: "neurology"
        title: Translation.tr("AI")

        ContentSubsection {
            title: Translation.tr("System prompt")

            MaterialTextArea {
                Layout.fillWidth: true
                placeholderText: Translation.tr("System prompt")
                text: Config.options.ai.systemPrompt
                wrapMode: TextEdit.Wrap
                onTextChanged: {
                    Qt.callLater(() => {
                        Config.options.ai.systemPrompt = text;
                    });
                }
            }
        }

        ContentSubsection {
            title: Translation.tr("AI policy")

            ConfigSelectionArray {
                currentValue: Config.options.policies.ai
                onSelected: newValue => {
                    Config.options.policies.ai = newValue;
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
                        displayName: Translation.tr("Local only"),
                        icon: "sync_saved_locally",
                        value: 2
                    }
                ]
            }
        }

        ContentSubsection {
            title: Translation.tr("Tools")

            ConfigSelectionArray {
                currentValue: Config.options.ai.tool
                onSelected: newValue => {
                    Config.options.ai.tool = newValue;
                }
                options: [
                    {
                        displayName: Translation.tr("Search"),
                        icon: "search",
                        value: "search"
                    },
                    {
                        displayName: Translation.tr("Functions"),
                        icon: "function",
                        value: "functions"
                    },
                    {
                        displayName: Translation.tr("None"),
                        icon: "block",
                        value: "none"
                    }
                ]
            }
        }

        ConfigSwitch {
            buttonIcon: "animation"
            text: Translation.tr("Fade in AI text")
            checked: Config.options.sidebar.ai.textFadeIn
            onCheckedChanged: {
                Config.options.sidebar.ai.textFadeIn = checked;
            }
        }
    }
}
