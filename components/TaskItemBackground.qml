import QtQuick

import aeroshell.borealis.uxtheme as UxTheme

Item {
	id: root

	property bool hovered: false
	property bool pressed: false
	property bool active: false
	property bool attention: false

	UxTheme.ImageItem {
		anchors.fill: parent

		classObject: UxTheme.ClassObject {
			className: "TaskBand::Toolbar"
			partID: 1
			stateID: {
				var baseId = 1;

				if (active) {
					baseId += 4;
				}

				if (pressed) {
					baseId += 2;
				} else if (hovered) {
					baseId += 1;
				}

				return baseId;
			}
		}
	}
}
