import QtQuick
import QtQuick.Layouts
import qs.services
import qs.modules.common
import qs.modules.common.widgets

ContentPage {
    forceWidth: true

    ContentSection {
        icon: "nightlight"
        title: Translation.tr("Night light")

        ConfigSwitch {
            buttonIcon: "check"
            text: Translation.tr("Automatic")
            checked: Config.options.light.night.automatic
            onCheckedChanged: {
                Config.options.light.night.automatic = checked;
            }
            StyledToolTip {
                text: Translation.tr("Turns the warm color filter on between the times below")
            }
        }

        ConfigTextField {
            icon: "schedule"
            text: Translation.tr("From")
            value: Config.options.light.night.from
            placeholder: "19:00"
            onEdited: newValue => {
                Config.options.light.night.from = newValue;
            }
        }

        ConfigTextField {
            icon: "schedule"
            text: Translation.tr("To")
            value: Config.options.light.night.to
            placeholder: "06:30"
            onEdited: newValue => {
                Config.options.light.night.to = newValue;
            }
        }

        ConfigSpinBox {
            icon: "thermostat"
            text: Translation.tr("Color temperature (K)")
            value: Config.options.light.night.colorTemperature
            from: 1000
            to: 6500
            stepSize: 100
            onValueChanged: {
                Config.options.light.night.colorTemperature = value;
            }
        }
    }
}
