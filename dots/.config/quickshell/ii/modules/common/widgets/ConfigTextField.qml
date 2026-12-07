import qs.modules.common
import qs.modules.common.widgets
import QtQuick
import QtQuick.Layouts

// A labeled text field for a config value. Commits on Enter or focus loss
// instead of writing the config file on every keystroke.
RowLayout {
    id: root
    property string text: ""
    property string icon
    property string value: ""
    property string placeholder: ""
    signal edited(string newValue)

    spacing: 10
    Layout.fillWidth: true

    OptionalMaterialSymbol {
        icon: root.icon
        iconSize: Appearance.font.pixelSize.larger
    }
    StyledText {
        Layout.fillWidth: true
        text: root.text
        font.pixelSize: Appearance.font.pixelSize.small
        color: Appearance.colors.colOnSecondaryContainer
        wrapMode: Text.Wrap
    }
    MaterialTextField {
        id: textField
        Layout.preferredWidth: 240
        horizontalAlignment: TextInput.AlignRight
        placeholderText: root.placeholder
        Component.onCompleted: text = root.value
        onEditingFinished: {
            if (text !== root.value)
                root.edited(text);
        }
        Connections {
            target: root
            function onValueChanged() {
                if (!textField.activeFocus)
                    textField.text = root.value;
            }
        }
    }
}
