import QtQuick
import QtQuick.Layouts
import Quickshell
import qs.services
import qs.modules.common
import qs.modules.common.widgets
import qs.modules.common.functions

ContentPage {
    forceWidth: true

    ContentSection {
        icon: "nest_clock_farsight_analog"
        title: Translation.tr("Date and time")

        ConfigSwitch {
            buttonIcon: "pace"
            text: Translation.tr("Second precision")
            checked: Config.options.time.secondPrecision
            onCheckedChanged: {
                Config.options.time.secondPrecision = checked;
            }
            StyledToolTip {
                text: Translation.tr("Enable if you want clocks to show seconds accurately")
            }
        }

        ContentSubsection {
            title: Translation.tr("Format")
            tooltip: ""

            ConfigSelectionArray {
                currentValue: Config.options.time.format
                onSelected: newValue => {
                    if (newValue === "hh:mm") {
                        Quickshell.execDetached(["bash", "-c", `sed -i 's/\\TIME12\\b/TIME/' '${FileUtils.trimFileProtocol(Directories.config)}/hypr/hyprlock.conf'`]);
                    } else {
                        Quickshell.execDetached(["bash", "-c", `sed -i 's/\\TIME\\b/TIME12/' '${FileUtils.trimFileProtocol(Directories.config)}/hypr/hyprlock.conf'`]);
                    }

                    Config.options.time.format = newValue;
                }
                options: [
                    {
                        displayName: Translation.tr("24h"),
                        value: "hh:mm"
                    },
                    {
                        displayName: Translation.tr("12h am/pm"),
                        value: "h:mm ap"
                    },
                    {
                        displayName: Translation.tr("12h AM/PM"),
                        value: "h:mm AP"
                    },
                ]
            }
        }

        ContentSubsection {
            title: Translation.tr("Date formats")
            tooltip: Translation.tr("Qt date format strings")

            ConfigTextField {
                icon: "calendar_today"
                text: Translation.tr("Short date")
                value: Config.options.time.shortDateFormat
                placeholder: "dd/MM"
                onEdited: newValue => {
                    Config.options.time.shortDateFormat = newValue;
                }
            }

            ConfigTextField {
                icon: "calendar_month"
                text: Translation.tr("Date without year")
                value: Config.options.time.dateFormat
                placeholder: "ddd, dd/MM"
                onEdited: newValue => {
                    Config.options.time.dateFormat = newValue;
                }
            }

            ConfigTextField {
                icon: "event"
                text: Translation.tr("Date with year")
                value: Config.options.time.dateWithYearFormat
                placeholder: "dd/MM/yyyy"
                onEdited: newValue => {
                    Config.options.time.dateWithYearFormat = newValue;
                }
            }
        }
    }

    ContentSection {
        icon: "timer"
        title: Translation.tr("Pomodoro")

        ConfigRow {
            uniform: true
            ConfigSpinBox {
                icon: "target"
                text: Translation.tr("Focus (min)")
                value: Config.options.time.pomodoro.focus / 60
                from: 1
                to: 120
                stepSize: 1
                onValueChanged: {
                    Config.options.time.pomodoro.focus = value * 60;
                }
            }
            ConfigSpinBox {
                icon: "free_breakfast"
                text: Translation.tr("Break (min)")
                value: Config.options.time.pomodoro.breakTime / 60
                from: 1
                to: 60
                stepSize: 1
                onValueChanged: {
                    Config.options.time.pomodoro.breakTime = value * 60;
                }
            }
        }

        ConfigRow {
            uniform: true
            ConfigSpinBox {
                icon: "hourglass"
                text: Translation.tr("Long break (min)")
                value: Config.options.time.pomodoro.longBreak / 60
                from: 1
                to: 120
                stepSize: 1
                onValueChanged: {
                    Config.options.time.pomodoro.longBreak = value * 60;
                }
            }
            ConfigSpinBox {
                icon: "repeat"
                text: Translation.tr("Cycles before long break")
                value: Config.options.time.pomodoro.cyclesBeforeLongBreak
                from: 1
                to: 12
                stepSize: 1
                onValueChanged: {
                    Config.options.time.pomodoro.cyclesBeforeLongBreak = value;
                }
            }
        }
    }
}
