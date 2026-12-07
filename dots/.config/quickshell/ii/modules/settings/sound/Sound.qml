import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Services.Pipewire
import qs.services
import qs.modules.common
import qs.modules.common.widgets

ContentPage {
    forceWidth: true
    title: Translation.tr("Sound")

    ContentSection {
        icon: "volume_up"
        title: Translation.tr("Output")

        ContentSubsection {
            title: Translation.tr("Device")

            StyledComboBox {
                Layout.fillWidth: true
                model: Audio.outputDevices.map(node => Audio.friendlyDeviceName(node))
                currentIndex: {
                    const index = Audio.outputDevices.findIndex(node => node.id === Pipewire.defaultAudioSink?.id);
                    return index !== -1 ? index : 0;
                }
                onActivated: index => {
                    Audio.setDefaultSink(Audio.outputDevices[index]);
                }
            }
        }

        ContentSubsection {
            title: Translation.tr("Volume")

            StyledSlider {
                Layout.fillWidth: true
                from: 0
                to: Audio.hardMaxValue
                value: Audio.value
                configuration: StyledSlider.Configuration.M
                onMoved: {
                    if (Audio.sink)
                        Audio.sink.audio.volume = value;
                }
            }

            ConfigSwitch {
                buttonIcon: "volume_off"
                text: Translation.tr("Mute output")
                checked: Audio.sink?.audio.muted ?? false
                onCheckedChanged: {
                    if (Audio.sink)
                        Audio.sink.audio.muted = checked;
                }
            }
        }
    }

    ContentSection {
        icon: "mic"
        title: Translation.tr("Input")

        ContentSubsection {
            title: Translation.tr("Device")

            StyledComboBox {
                Layout.fillWidth: true
                model: Audio.inputDevices.map(node => Audio.friendlyDeviceName(node))
                currentIndex: {
                    const index = Audio.inputDevices.findIndex(node => node.id === Pipewire.defaultAudioSource?.id);
                    return index !== -1 ? index : 0;
                }
                onActivated: index => {
                    Audio.setDefaultSource(Audio.inputDevices[index]);
                }
            }
        }

        ConfigSwitch {
            buttonIcon: "mic_off"
            text: Translation.tr("Mute microphone")
            checked: Audio.source?.audio.muted ?? false
            onCheckedChanged: {
                if (Audio.source)
                    Audio.source.audio.muted = checked;
            }
        }
    }

    ContentSection {
        icon: "tune"
        title: Translation.tr("Mixer")

        RippleButtonWithIcon {
            Layout.fillWidth: true
            materialIcon: "tune"
            mainText: Translation.tr("Open application mixer")
            onClicked: {
                Quickshell.execDetached(["bash", "-c", `${Config.options.apps.volumeMixer}`]);
            }
        }
    }

    ContentSection {
        icon: "hearing"
        title: Translation.tr("Protection")

        ConfigSwitch {
            buttonIcon: "hearing"
            text: Translation.tr("Earbang protection")
            checked: Config.options.audio.protection.enable
            onCheckedChanged: {
                Config.options.audio.protection.enable = checked;
            }
            StyledToolTip {
                text: Translation.tr("Prevents abrupt increments and restricts volume limit")
            }
        }
        ConfigRow {
            enabled: Config.options.audio.protection.enable
            ConfigSpinBox {
                icon: "arrow_warm_up"
                text: Translation.tr("Max allowed increase")
                value: Config.options.audio.protection.maxAllowedIncrease
                from: 0
                to: 100
                stepSize: 2
                onValueChanged: {
                    Config.options.audio.protection.maxAllowedIncrease = value;
                }
            }
            ConfigSpinBox {
                icon: "vertical_align_top"
                text: Translation.tr("Volume limit")
                value: Config.options.audio.protection.maxAllowed
                from: 0
                to: 154 // pavucontrol allows up to 153%
                stepSize: 2
                onValueChanged: {
                    Config.options.audio.protection.maxAllowed = value;
                }
            }
        }
    }
}
