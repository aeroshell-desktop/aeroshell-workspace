import QtQuick
import QtQuick.Layouts

import org.kde.kirigami as Kirigami

import aeroshell.borealis.uxtheme as UxTheme

UxTheme.ImageItem {
    id: imageItem

    readonly property bool orb: UxTheme.StyleInfo.standard >= UxTheme.Style.SS_WINVISTAB2

    readonly property int buttonWidth: orb ? implicitWidth : row.x + row.implicitWidth + contentMargins.value.right
    readonly property int buttonHeight: implicitHeight

    property bool hovered: false
    property bool pressed: false
    property bool toggled: false
    property string location: "Bottom"

    width: buttonWidth
    height: buttonHeight

    classObject: UxTheme.ClassObject {
        id: cls

        className: {
            switch (UxTheme.StyleInfo.standard)
            {
            case UxTheme.Style.SS_WINVISTAB2:
            case UxTheme.Style.SS_WINVISTA:
                return "Start" + imageItem.location + "::Button";
                break;

            default:
                return "Start::Button";
                break;
            }
        }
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
        id: row

        x: contentMargins.value.left
        y: contentMargins.value.top

        spacing: 0

        visible: !imageItem.orb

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

            text: i18n("start")
            elide: Text.ElideRight
        }
    }
}
