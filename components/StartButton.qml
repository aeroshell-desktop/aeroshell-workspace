import QtQuick
import QtQuick.Layouts

import org.kde.plasma.core as PlasmaCore
import org.kde.kirigami as Kirigami

import aeroshell.components.private as Private
import aeroshell.borealis.uxtheme as UxTheme

Item {
    id: root

    signal triggered()

    readonly property bool hovered: hoverHandler.hovered
    readonly property bool pressed: tapHandler.pressed
    readonly property bool floating: false

    property bool toggled: false

    property url imageSource: ""
    onImageSourceChanged: repositionWindow();

    implicitWidth: buttonLoader.item?.buttonWidth ?? 0
    implicitHeight: buttonLoader.item?.buttonHeight ?? 0

    onXChanged: repositionWindow();
    onYChanged: repositionWindow();
    onWidthChanged: repositionWindow();
    onHeightChanged: repositionWindow();

    function repositionWindow() {
        if (floating && buttonLoader.item) {
            buttonLoader.item.position();
        }
    }

    QtObject {
        id: internal

        property bool creationCompleted: false
    }

    HoverHandler { id: hoverHandler }
    TapHandler { id: tapHandler; onTapped: root.triggered() }

    Loader {
        id: buttonLoader

        anchors.centerIn: parent
        anchors.verticalCenter: parent.verticalCenter

        sourceComponent: root.floating ? floatingButton : button
        asynchronous: false
        active: internal.creationCompleted

        Binding {
            target: buttonLoader.item
            property: "hovered"
            value: root.hovered
        }
        Binding {
            target: buttonLoader.item
            property: "pressed"
            value: root.pressed
        }
        Binding {
            target: buttonLoader.item
            property: "toggled"
            value: root.toggled
        }

        Component {
            id: floatingButton

            // BUG: positioning stops working when changing any orb related property
            PlasmaCore.Dialog {
                id: buttonWindow

                readonly property alias buttonWidth: buttonWindowItem.implicitWidth
                readonly property alias buttonHeight: buttonWindowItem.implicitHeight

                property bool hovered: false
                property bool pressed: false
                property bool toggled: false

                function position() {
                    var pos = root.parent.mapToGlobal(root.x, root.y);

                    if (pos.y + height > Screen.height) {
                        pos.y = Screen.height - height;
                    }

                    x = pos.x;
                    y = pos.y;
                }

                onWidthChanged: position();
                onHeightChanged: position();

                flags: Qt.WindowTransparentForInput | Qt.WindowStaysOnTopHint
                title: "__AEROSHELL_STARTBUTTON"
                // Tooltip because it's the only type that can overlap everything and not be overlapped
                // by other windows like the SevenStart/VistaStart menu one
                type: PlasmaCore.Dialog.Tooltip
                location: PlasmaCore.Types.Floating
                backgroundHints: PlasmaCore.Types.NoBackground

                visible: true

                mainItem: Item {
                    width: buttonWindowItem.implicitWidth < 100 ? 100 : buttonWindowItem.implicitWidth
                    height: buttonWindowItem.implicitHeight < 100 ? 100 : buttonWindowItem.implicitHeight

                    Item {
                        anchors.bottom: parent.bottom

                        width: buttonWindowItem.implicitWidth
                        height: root.height

                        UxTheme.ImageItem {
                            id: buttonWindowItem

                            classObject: UxTheme.ClassObject {
                                className: "Start::Button"
                                partID: 1
                                stateID: {
                                    var baseId = 1;
                                    if (buttonWindow.pressed || buttonWindow.toggled) {
                                        baseId = 3;
                                    } else if (buttonWindow.hovered) {
                                        baseId = 2;
                                    }
                                    return baseId;
                                }
                            }
                        }
                    }
                }

                Component.onCompleted: buttonWindow.position();
            }
        }

        Component {
            id: button

            UxTheme.ImageItem {
                id: imageItem

                readonly property alias buttonWidth: imageItem.implicitWidth
                readonly property alias buttonHeight: imageItem.implicitHeight

                property bool hovered: false
                property bool pressed: false
                property bool toggled: false

                classObject: UxTheme.ClassObject {
                    id: cls

                    className: "Start::Button"
                    partID: 1
                    stateID: {
                        var baseId = 1;
                        if (imageItem.pressed || imageItem.toggled) {
                            baseId = 3;
                        } else if (imageItem.hovered) {
                            baseId = 2;
                        }
                        return baseId;
                    }
                }

                RowLayout {
                    anchors {
                        fill: parent

                        leftMargin: contentMargins.value.left
                        rightMargin: contentMargins.value.right
                        topMargin: contentMargins.value.top
                        bottomMargin: contentMargins.value.bottom
                    }

                    spacing: 0

                    UxTheme.BindableProperty {
                        id: contentMargins

                        className: cls.className
                        partID: cls.partID
                        stateID: cls.stateID
                        name: "CONTENTMARGINS"
                    }

                    Kirigami.Icon {
                        Layout.alignment: Qt.AlignVCenter

                        implicitWidth: 25
                        implicitHeight: 20

                        roundToIconSize: false
                        source: "start-here-kde-plasma-borealis"
                    }

                    UxTheme.Text {
                        Layout.fillWidth: true

                        className: cls.className
                        partID: cls.partID
                        stateID: cls.stateID

                        text: "start"
                    }
                }
            }
        }
    }

    Component.onCompleted: internal.creationCompleted = true;
}
