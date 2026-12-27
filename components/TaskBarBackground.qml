import QtQuick

import aeroshell.borealis.uxtheme as UxTheme

Item {
	id: root

	property int leftSideSize: 0
	property int rightSideSize: 0

	UxTheme.ImageItem {
		anchors.fill: parent

		classObject: UxTheme.ClassObject {
			className: "TaskBar"
			partID: 1
			stateID: 0
		}
	}

	UxTheme.ImageItem {
		anchors {
			right: parent.right
			top: parent.top
			bottom: parent.bottom
		}

		width: root.rightSideSize

		classObject: UxTheme.ClassObject {
			className: "TrayNotifyHoriz::TrayNotify"
			partID: 1
			stateID: 0
		}
	}
}
