import QtQuick
import QtQuick.Layouts
import QtQuick.Controls
import Quickshell.Networking

import qs.utils as Utils
import qs.services

Item {
    id: root
    implicitHeight: 200 + 20
    implicitWidth: 300

    property var details: {
        "ip_address": "",
        "gateway": "",
        "dns": "",
        "subnet": "",
        "security": "",
        "bssid": ""
    }

    anchors {
        top: parent.top
        topMargin: theme.barHeight + 5
        right: parent.right
    }

    Loader {
        active: Utils.States.showNetControlPanel
        anchors.fill: parent

        sourceComponent: Rectangle {
            anchors.fill: parent
            color: theme.bg
            border.width: 2
            border.color: theme.border

            ColumnLayout {
                anchors.fill: parent
                spacing: 0
                anchors.margins: 10

                ColumnLayout {
                    spacing: 0

                    Text {
                        text: displayTitle(Networking.devices.values)
                        font.bold: true
                        font.pixelSize: 14
                        color: theme.fg

                        function displayTitle(devices) {
                            let connectedDevice = devices.find(dev => dev.connected);
                            if (!connectedDevice)
                                return "Disconnected";

                            let {
                                state,
                                type,
                                address
                            } = connectedDevice;

                            return `${DeviceType.toString(type)} ${ConnectionState.toString(state)}`;
                        }
                    }

                    Text {
                        text: displayName(Networking.devices.values)
                        color: theme.fg

                        function displayName(devices) {
                            let connectedDevice = devices.find(dev => dev.connected);
                            if (!connectedDevice)
                                return "No connection";

                            let connectedNetwork = connectedDevice.networks.values.find(net => net.connected);

                            let {
                                type
                            } = connectedDevice;
                        }
                    }
                }

                Rectangle {
                    implicitHeight: 1
                    opacity: .4
                    implicitWidth: parent.implicitWidth
                }
            }
        }
    }
}
