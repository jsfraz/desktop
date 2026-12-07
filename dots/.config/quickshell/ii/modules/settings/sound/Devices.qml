import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Services.Pipewire
import qs.services
import qs.modules.common
import qs.modules.common.widgets

ContentPage {
    forceWidth: true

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
}
