import QtQuick
import QtQuick.Controls.Basic
import QtQuick.Layouts
import net.asivery.AppLoad 1.0

Rectangle {
    id: root
    color: "#ffffff"

    // Required by AppLoad
    signal close
    function unloading() {
        endpoint.terminate(); // remove this line if backend should stay running
    }

    property string statusText: "Ready"

    AppLoad {
        id: endpoint
        applicationID: "rm-toolbox-app"

        onMessageReceived: (type, contents) => {
            root.statusText = "Msg " + type + ": " + contents;
        }
    }

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 6
        spacing: 2

        Rectangle {
            Layout.alignment: Qt.AlignHCenter | Qt.AlignTop
            Layout.topMargin: 50
            Layout.preferredWidth: 1350
            Layout.preferredHeight: 1000
            radius: 15
            border.color: "black"
            border.width: 5
        }

        Item {
            Layout.fillHeight: true
            Layout.fillWidth: true
            Layout.alignment: Qt.AlignCenter

            RowLayout {
                anchors.fill: parent

                Rectangle {
                    Layout.alignment: Qt.AlignCenter
                    Layout.preferredWidth: 150
                    Layout.preferredHeight: 150
                    border.color: "black"
                    border.width: 8
                    radius: 10000
                    // Layout.rightMargin: 20
                }

                Rectangle {
                    Layout.alignment: Qt.AlignCenter
                    Layout.preferredWidth: 150
                    Layout.preferredHeight: 150
                    border.color: "black"
                    border.width: 8
                    radius: 10000
                }
            }
        }


//         Label {
//             text: "Toolbox"
//             font.pixelSize: 28
//             font.bold: true
//             color: "#000000"
//         }
//
//         Label {
//             text: root.statusText
//             font.pixelSize: 18
//             color: "#333333"
//             Layout.fillWidth: true
//             wrapMode: Text.WordWrap
//         }
//
//         Button {
//             text: "Ping Backend"
//             Layout.preferredHeight: 56
//             onClicked: endpoint.sendMessage(1, JSON.stringify({
//                 action: "ping"
//             }))
//         }
//
//         Item {
//             Layout.fillHeight: true
//         }
//
//         Button {
//             text: "Close"
//             Layout.preferredHeight: 56
//             onClicked: root.close()
//         }
    }
}
