import QtQuick

import qs.utils as Utils

Text {
    text: sys.time
    color: theme.fg
    font.pixelSize: theme.fontSize
    font.family: theme.fontFamily
    font.bold: true

    MouseArea {
        anchors.fill: parent
        onClicked: () => {
            Utils.States.toggleCalendar();
        }
    }
}
