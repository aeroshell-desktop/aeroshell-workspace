import QtQuick
import QtQuick.Controls as QQC2

QQC2.Label {
	id: groupLabel

	font.hintingPreference: Font.PreferFullHinting
	font.kerning: Screen.devicePixelRatio == 1.0

	// hacks to make font rendering closer to ClearType.
	// subpixel rendering without this genuinely looks horrible
	QQC2.Label {
		anchors.fill: parent
		anchors.rightMargin: 1
		anchors.leftMargin: -1

		color: "#32000000"
		font.hintingPreference: parent.font.hintingPreference
		font.kerning: parent.font.kerning
		font.bold: parent.font.bold
		text: parent.text
		elide: parent.elide
		textFormat: parent.textFormat
		maximumLineCount: parent.maximumLineCount
		verticalAlignment: parent.verticalAlignment
		wrapMode: parent.wrapMode
		bottomPadding: parent.bottomPadding

		z: -1
	}

	QQC2.Label {
		anchors.fill: parent

		color: "#FFFFFFFF"
		font.hintingPreference: parent.font.hintingPreference
		font.kerning: parent.font.kerning
		font.bold: parent.font.bold
		text: parent.text
		elide: parent.elide
		textFormat: parent.textFormat
		maximumLineCount: parent.maximumLineCount
		verticalAlignment: parent.verticalAlignment
		wrapMode: parent.wrapMode
		bottomPadding: parent.bottomPadding

		z: -2
	}
}
