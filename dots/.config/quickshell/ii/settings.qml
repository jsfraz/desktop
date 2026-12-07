//@ pragma UseQApplication
//@ pragma Env QS_NO_RELOAD_POPUP=1
//@ pragma Env QT_QUICK_CONTROLS_STYLE=Basic
//@ pragma Env QT_QUICK_FLICKABLE_WHEEL_DECELERATION=10000

// Adjust this to make the app smaller or larger
//@ pragma Env QT_SCALE_FACTOR=1

import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import QtQuick.Window
import Quickshell
import qs.services
import qs.modules.common
import qs.modules.common.widgets
import qs.modules.common.functions as CF

ApplicationWindow {
    id: root
    property string firstRunFilePath: CF.FileUtils.trimFileProtocol(`${Directories.state}/user/first_run.txt`)
    property string firstRunFileContent: "This file is just here to confirm you've been greeted :>"
    property real contentPadding: 8
    property bool showNextTime: false
    property var pages: [
        {
            name: Translation.tr("Network"),
            icon: "wifi",
            subpages: [
                {
                    name: "",
                    component: "modules/settings/network/Network.qml"
                }
            ]
        },
        {
            name: Translation.tr("Bluetooth"),
            icon: "bluetooth",
            subpages: [
                {
                    name: "",
                    component: "modules/settings/bluetooth/Bluetooth.qml"
                }
            ]
        },
        {
            name: Translation.tr("Displays"),
            icon: "monitor",
            subpages: [
                {
                    name: Translation.tr("Monitors"),
                    icon: "monitor",
                    component: "modules/settings/display/Monitors.qml"
                },
                {
                    name: Translation.tr("Screen corners"),
                    icon: "fullscreen_exit",
                    component: "modules/settings/display/Corners.qml"
                },
                {
                    name: Translation.tr("Night light"),
                    icon: "nightlight",
                    component: "modules/settings/display/NightLight.qml"
                }
            ]
        },
        {
            name: Translation.tr("Sound"),
            icon: "volume_up",
            subpages: [
                {
                    name: Translation.tr("Devices"),
                    icon: "speaker",
                    component: "modules/settings/sound/Devices.qml"
                },
                {
                    name: Translation.tr("Protection"),
                    icon: "hearing",
                    component: "modules/settings/sound/Protection.qml"
                },
                {
                    name: Translation.tr("Sounds"),
                    icon: "notification_sound",
                    component: "modules/settings/sound/Sounds.qml"
                }
            ]
        },
        {
            name: Translation.tr("Power"),
            icon: "battery_android_full",
            subpages: [
                {
                    name: Translation.tr("Battery"),
                    icon: "battery_android_full",
                    component: "modules/settings/power/Battery.qml"
                },
                {
                    name: Translation.tr("Idle"),
                    icon: "bedtime",
                    component: "modules/settings/power/Idle.qml"
                }
            ]
        },
        {
            name: Translation.tr("Appearance"),
            icon: "palette",
            subpages: [
                {
                    name: Translation.tr("Wallpaper"),
                    icon: "wallpaper",
                    component: "modules/settings/appearance/Wallpaper.qml"
                },
                {
                    name: Translation.tr("Colors"),
                    icon: "palette",
                    component: "modules/settings/appearance/Colors.qml"
                },
                {
                    name: Translation.tr("Fonts"),
                    icon: "text_format",
                    component: "modules/settings/appearance/Fonts.qml"
                },
                {
                    name: Translation.tr("Transparency"),
                    icon: "ev_shadow",
                    component: "modules/settings/appearance/Transparency.qml"
                },
                {
                    name: Translation.tr("App and terminal theming"),
                    icon: "colors",
                    component: "modules/settings/appearance/Theming.qml"
                }
            ]
        },
        {
            name: Translation.tr("Keyboard & Mouse"),
            icon: "keyboard",
            subpages: [
                {
                    name: Translation.tr("Shortcuts"),
                    icon: "keyboard",
                    component: "modules/settings/keyboard/Cheatsheet.qml"
                },
                {
                    name: Translation.tr("Hardware"),
                    icon: "mouse",
                    component: "modules/settings/keyboard/Hardware.qml"
                },
                {
                    name: Translation.tr("Scrolling"),
                    icon: "swap_vert",
                    component: "modules/settings/keyboard/Scrolling.qml"
                },
                {
                    name: Translation.tr("On-screen keyboard"),
                    icon: "keyboard_alt",
                    component: "modules/settings/keyboard/OnScreenKeyboard.qml"
                }
            ]
        },
        {
            name: Translation.tr("Panel"),
            icon: "toast",
            iconRotation: 180,
            subpages: [
                {
                    name: Translation.tr("Behavior"),
                    icon: "tune",
                    component: "modules/settings/panel/Behavior.qml"
                },
                {
                    name: Translation.tr("Auto-hide"),
                    icon: "shelf_auto_hide",
                    component: "modules/settings/panel/AutoHide.qml"
                },
                {
                    name: Translation.tr("Indicators"),
                    icon: "monitor_heart",
                    component: "modules/settings/panel/Indicators.qml"
                },
                {
                    name: Translation.tr("Utility buttons"),
                    icon: "widgets",
                    component: "modules/settings/panel/Buttons.qml"
                },
                {
                    name: Translation.tr("Workspaces"),
                    icon: "workspaces",
                    component: "modules/settings/panel/Workspaces.qml"
                },
                {
                    name: Translation.tr("Sidebars"),
                    icon: "side_navigation",
                    component: "modules/settings/panel/Sidebars.qml"
                },
                {
                    name: Translation.tr("Tray"),
                    icon: "shelf_position",
                    component: "modules/settings/panel/Tray.qml"
                }
            ]
        },
        {
            name: Translation.tr("Desktop & Widgets"),
            icon: "widgets",
            subpages: [
                {
                    name: Translation.tr("Clock"),
                    icon: "schedule",
                    component: "modules/settings/desktop/Clock.qml"
                },
                {
                    name: Translation.tr("Weather"),
                    icon: "weather_mix",
                    component: "modules/settings/desktop/Weather.qml"
                },
                {
                    name: Translation.tr("Parallax"),
                    icon: "sync_alt",
                    component: "modules/settings/desktop/Parallax.qml"
                },
                {
                    name: Translation.tr("Dock"),
                    icon: "call_to_action",
                    component: "modules/settings/desktop/Dock.qml"
                }
            ]
        },
        {
            name: Translation.tr("Notifications"),
            icon: "notifications",
            subpages: [
                {
                    name: "",
                    component: "modules/settings/notifications/Notifications.qml"
                }
            ]
        },
        {
            name: Translation.tr("Lock Screen"),
            icon: "lock",
            subpages: [
                {
                    name: "",
                    component: "modules/settings/lock/LockScreen.qml"
                }
            ]
        },
        {
            name: Translation.tr("Services"),
            icon: "settings",
            subpages: [
                {
                    name: Translation.tr("AI"),
                    icon: "neurology",
                    component: "modules/settings/services/Ai.qml"
                },
                {
                    name: Translation.tr("Translation"),
                    icon: "translate",
                    component: "modules/settings/services/TranslationService.qml"
                },
                {
                    name: Translation.tr("Search"),
                    icon: "search",
                    component: "modules/settings/services/Search.qml"
                },
                {
                    name: Translation.tr("Weather"),
                    icon: "weather_mix",
                    component: "modules/settings/services/Weather.qml"
                },
                {
                    name: Translation.tr("Music Recognition"),
                    icon: "music_cast",
                    component: "modules/settings/services/MusicRecognition.qml"
                },
                {
                    name: Translation.tr("Save paths"),
                    icon: "file_open",
                    component: "modules/settings/services/Storage.qml"
                },
                {
                    name: Translation.tr("Resources"),
                    icon: "memory",
                    component: "modules/settings/services/Resources.qml"
                },
                {
                    name: Translation.tr("Launcher"),
                    icon: "apps",
                    component: "modules/settings/services/Launcher.qml"
                }
            ]
        },
        {
            name: Translation.tr("System"),
            icon: "computer",
            subpages: [
                {
                    name: Translation.tr("Region & Language"),
                    icon: "language",
                    component: "modules/settings/system/RegionLanguage.qml"
                },
                {
                    name: Translation.tr("Date & Time"),
                    icon: "schedule",
                    component: "modules/settings/system/DateTime.qml"
                },
                {
                    name: Translation.tr("Default apps"),
                    icon: "apps",
                    component: "modules/settings/system/DefaultApps.qml"
                },
                {
                    name: Translation.tr("Printers"),
                    icon: "print",
                    component: "modules/settings/system/Printers.qml"
                },
                {
                    name: Translation.tr("About"),
                    icon: "info",
                    component: "modules/settings/system/About.qml"
                }
            ]
        },
        {
            name: Translation.tr("Advanced"),
            icon: "construction",
            subpages: [
                {
                    name: "",
                    component: "modules/settings/advanced/Advanced.qml"
                }
            ]
        }
    ]
    property int currentPage: 0
    property int subpageIndex: -1

    readonly property var currentCategory: root.pages[root.currentPage]
    readonly property var currentSubpage: root.currentCategory.subpages[Math.min(Math.max(0, root.subpageIndex), root.currentCategory.subpages.length - 1)]
    readonly property bool showingCategoryList: root.currentCategory.subpages.length > 1 && root.subpageIndex < 0
    readonly property bool showingSubpage: root.currentCategory.subpages.length > 1 && root.subpageIndex >= 0
    readonly property string activeComponent: root.showingCategoryList ? "" : root.currentSubpage.component

    function openPage(index) {
        root.currentPage = index;
        root.subpageIndex = -1;
    }

    function openSubpage(index) {
        root.subpageIndex = index;
    }

    function goBack() {
        if (pageExitAnim.running)
            return;
        pageExitAnim.start();
    }

    visible: true
    onClosing: Qt.quit()
    title: "illogical-impulse Settings"

    Component.onCompleted: {
        MaterialThemeLoader.reapplyTheme()
        Config.readWriteDelay = 0 // Settings app always only sets one var at a time so delay isn't needed
    }

    minimumWidth: 860
    minimumHeight: 500
    width: 1100
    height: 750
    color: Appearance.m3colors.m3background

    Component { // Landing page of a category with multiple subpages
        id: categoryListPage
        ContentPage {
            forceWidth: true
            title: root.currentCategory.name

            ColumnLayout {
                Layout.fillWidth: true
                spacing: 8

                Repeater {
                    model: root.currentCategory.subpages
                    delegate: RippleButton {
                        id: subpageButton
                        required property int index
                        required property var modelData
                        Layout.fillWidth: true
                        implicitHeight: 60
                        horizontalPadding: 16
                        verticalPadding: 8
                        buttonRadius: Appearance.rounding.large
                        colBackground: Appearance.colors.colLayer2
                        colBackgroundHover: Appearance.colors.colLayer2Hover
                        onClicked: root.openSubpage(subpageButton.index)
                        contentItem: RowLayout {
                            spacing: 16
                            MaterialSymbol {
                                text: subpageButton.modelData.icon
                                iconSize: Appearance.font.pixelSize.hugeass
                                color: Appearance.colors.colOnLayer2
                            }
                            StyledText {
                                Layout.fillWidth: true
                                text: subpageButton.modelData.name
                                font.pixelSize: Appearance.font.pixelSize.normal
                                color: Appearance.colors.colOnLayer2
                            }
                            MaterialSymbol {
                                text: "chevron_right"
                                iconSize: Appearance.font.pixelSize.large
                                color: Appearance.colors.colSubtext
                            }
                        }
                    }
                }
            }
        }
    }

    ColumnLayout {
        anchors {
            fill: parent
            margins: contentPadding
        }

        Keys.onPressed: (event) => {
            if (event.modifiers === Qt.ControlModifier) {
                if (event.key === Qt.Key_PageDown) {
                    root.openPage(Math.min(root.currentPage + 1, root.pages.length - 1))
                    event.accepted = true;
                } 
                else if (event.key === Qt.Key_PageUp) {
                    root.openPage(Math.max(root.currentPage - 1, 0))
                    event.accepted = true;
                }
                else if (event.key === Qt.Key_Tab) {
                    root.openPage((root.currentPage + 1) % root.pages.length);
                    event.accepted = true;
                }
                else if (event.key === Qt.Key_Backtab) {
                    root.openPage((root.currentPage - 1 + root.pages.length) % root.pages.length);
                    event.accepted = true;
                }
            }
            else if (event.key === Qt.Key_Escape && root.showingSubpage) {
                root.goBack();
                event.accepted = true;
            }
        }

        Item { // Titlebar
            visible: Config.options?.windows.showTitlebar
            Layout.fillWidth: true
            Layout.fillHeight: false
            implicitHeight: Math.max(titleText.implicitHeight, windowControlsRow.implicitHeight)
            StyledText {
                id: titleText
                anchors {
                    left: Config.options.windows.centerTitle ? undefined : parent.left
                    horizontalCenter: Config.options.windows.centerTitle ? parent.horizontalCenter : undefined
                    verticalCenter: parent.verticalCenter
                    leftMargin: 12
                }
                color: Appearance.colors.colOnLayer0
                text: Translation.tr("Settings")
                font {
                    family: Appearance.font.family.title
                    pixelSize: Appearance.font.pixelSize.title
                    variableAxes: Appearance.font.variableAxes.title
                }
            }
            RowLayout { // Window controls row
                id: windowControlsRow
                anchors.verticalCenter: parent.verticalCenter
                anchors.right: parent.right
                RippleButton {
                    buttonRadius: Appearance.rounding.full
                    implicitWidth: 35
                    implicitHeight: 35
                    onClicked: root.close()
                    contentItem: MaterialSymbol {
                        anchors.centerIn: parent
                        horizontalAlignment: Text.AlignHCenter
                        text: "close"
                        iconSize: 20
                    }
                }
            }
        }

        RowLayout { // Window content with navigation rail and content pane
            Layout.fillWidth: true
            Layout.fillHeight: true
            spacing: contentPadding
            Item {
                id: navRailWrapper
                Layout.fillHeight: true
                Layout.margins: 5
                implicitWidth: 190
                NavigationRail { // Window content with navigation rail and content pane
                    id: navRail
                    anchors {
                        left: parent.left
                        right: parent.right
                        top: parent.top
                        bottom: parent.bottom
                    }
                    spacing: 10
                    expanded: true

                    Flickable { // Scrollable category list, the rail can be taller than the window
                        id: navFlickable
                        Layout.fillWidth: true
                        Layout.fillHeight: true
                        contentHeight: railTabs.implicitHeight
                        clip: true
                        boundsBehavior: Flickable.StopAtBounds

                        NavigationRailTabArray {
                            id: railTabs
                            width: navFlickable.width
                            height: implicitHeight
                            currentIndex: root.currentPage
                            expanded: navRail.expanded
                            Repeater {
                                model: root.pages
                                NavigationRailButton {
                                    required property var index
                                    required property var modelData
                                    toggled: root.currentPage === index
                                    onPressed: root.openPage(index);
                                    expanded: navRail.expanded
                                    buttonIcon: modelData.icon
                                    buttonIconRotation: modelData.iconRotation || 0
                                    buttonText: modelData.name
                                    showToggledHighlight: false
                                }
                            }
                        }
                    }
                }
            }
            Rectangle { // Content container
                Layout.fillWidth: true
                Layout.fillHeight: true
                color: Appearance.m3colors.m3surfaceContainerLow
                radius: Appearance.rounding.windowRounding - root.contentPadding

                ColumnLayout {
                    anchors.fill: parent
                    spacing: 0

                    RowLayout { // Subpage header with back button
                        opacity: root.showingSubpage ? 1 : 0
                        visible: opacity > 0
                        Behavior on opacity {
                            NumberAnimation {
                                duration: 150
                                easing.type: Easing.OutCubic
                            }
                        }
                        Layout.fillWidth: true
                        Layout.margins: 8
                        Layout.bottomMargin: 0
                        spacing: 4
                        RippleButton {
                            implicitWidth: 40
                            implicitHeight: 40
                            buttonRadius: Appearance.rounding.full
                            onClicked: root.goBack()
                            contentItem: MaterialSymbol {
                                anchors.centerIn: parent
                                horizontalAlignment: Text.AlignHCenter
                                text: "arrow_back"
                                iconSize: 20
                            }
                        }
                        ColumnLayout {
                            Layout.fillWidth: true
                            spacing: 0
                            StyledText {
                                text: root.currentCategory.name
                                font.pixelSize: Appearance.font.pixelSize.smaller
                                color: Appearance.colors.colSubtext
                            }
                            StyledText {
                                text: root.currentSubpage.name
                                font {
                                    family: Appearance.font.family.title
                                    pixelSize: Appearance.font.pixelSize.hugeass
                                    variableAxes: Appearance.font.variableAxes.title
                                }
                                color: Appearance.colors.colOnLayer0
                            }
                        }
                    }

                    Loader {
                        id: pageLoader
                        Layout.fillWidth: true
                        Layout.fillHeight: true

                        active: Config.ready
                        visible: !root.showingCategoryList
                        source: root.activeComponent
                        onSourceChanged: pageEnterAnim.restart()

                        transform: Translate {
                            id: pageShift
                            x: 0
                        }

                        SequentialAnimation { // Subpage opens: slides in from the right
                            id: pageEnterAnim
                            PropertyAction {
                                target: pageShift
                                property: "x"
                                value: 28
                            }
                            PropertyAction {
                                target: pageLoader
                                property: "opacity"
                                value: 0
                            }
                            ParallelAnimation {
                                NumberAnimation {
                                    target: pageShift
                                    property: "x"
                                    to: 0
                                    duration: 220
                                    easing.type: Easing.OutCubic
                                }
                                NumberAnimation {
                                    target: pageLoader
                                    property: "opacity"
                                    to: 1
                                    duration: 160
                                    easing.type: Easing.OutCubic
                                }
                            }
                        }

                        SequentialAnimation { // Subpage closes: slides out to the right, then the list shows
                            id: pageExitAnim
                            ParallelAnimation {
                                NumberAnimation {
                                    target: pageShift
                                    property: "x"
                                    to: 28
                                    duration: 160
                                    easing.type: Easing.InCubic
                                }
                                NumberAnimation {
                                    target: pageLoader
                                    property: "opacity"
                                    to: 0
                                    duration: 160
                                    easing.type: Easing.InCubic
                                }
                            }
                            ScriptAction {
                                script: {
                                    root.subpageIndex = -1;
                                    pageShift.x = 0;
                                    pageLoader.opacity = 1;
                                }
                            }
                        }
                    }

                    Loader {
                        id: categoryLoader
                        Layout.fillWidth: true
                        Layout.fillHeight: true
                        active: Config.ready && root.showingCategoryList
                        visible: active
                        sourceComponent: categoryListPage
                        onVisibleChanged: if (visible) categoryEnterAnim.restart()

                        transform: Translate {
                            id: categoryShift
                            x: 0
                        }

                        SequentialAnimation { // Going back: the list slides in from the right
                            id: categoryEnterAnim
                            PropertyAction {
                                target: categoryShift
                                property: "x"
                                value: 28
                            }
                            PropertyAction {
                                target: categoryLoader
                                property: "opacity"
                                value: 0
                            }
                            ParallelAnimation {
                                NumberAnimation {
                                    target: categoryShift
                                    property: "x"
                                    to: 0
                                    duration: 220
                                    easing.type: Easing.OutCubic
                                }
                                NumberAnimation {
                                    target: categoryLoader
                                    property: "opacity"
                                    to: 1
                                    duration: 160
                                    easing.type: Easing.OutCubic
                                }
                            }
                        }
                    }
                }
            }
        }
    }
}
