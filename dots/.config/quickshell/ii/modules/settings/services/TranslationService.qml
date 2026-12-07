import QtQuick
import QtQuick.Layouts
import qs.services
import qs.modules.common
import qs.modules.common.widgets

ContentPage {
    forceWidth: true

    ContentSection {
        icon: "translate"
        title: Translation.tr("Translation")

        ConfigSwitch {
            buttonIcon: "translate"
            text: Translation.tr('Enable translator')
            checked: Config.options.sidebar.translator.enable
            onCheckedChanged: {
                Config.options.sidebar.translator.enable = checked;
            }
        }

        ConfigSpinBox {
            icon: "av_timer"
            text: Translation.tr("Delay before translating (ms)")
            value: Config.options.sidebar.translator.delay
            from: 0
            to: 2000
            stepSize: 50
            onValueChanged: {
                Config.options.sidebar.translator.delay = value;
            }
            StyledToolTip {
                text: Translation.tr("Reduces rate limits and lag while typing")
            }
        }

        ContentSubsection {
            title: Translation.tr("Engine")
            tooltip: Translation.tr("Run 'trans -list-engines' for available engines. 'auto' should use Google.")

            ConfigTextField {
                icon: "dns"
                text: Translation.tr("Engine")
                value: Config.options.language.translator.engine
                placeholder: "auto"
                onEdited: newValue => {
                    Config.options.language.translator.engine = newValue;
                }
            }
        }

        ContentSubsection {
            title: Translation.tr("Languages")
            tooltip: Translation.tr("Language codes as used by the 'trans' command, 'auto' to detect")

            ConfigTextField {
                icon: "input"
                text: Translation.tr("Source language")
                value: Config.options.language.translator.sourceLanguage
                placeholder: "auto"
                onEdited: newValue => {
                    Config.options.language.translator.sourceLanguage = newValue;
                }
            }

            ConfigTextField {
                icon: "output"
                text: Translation.tr("Target language")
                value: Config.options.language.translator.targetLanguage
                placeholder: "auto"
                onEdited: newValue => {
                    Config.options.language.translator.targetLanguage = newValue;
                }
            }
        }
    }
}
