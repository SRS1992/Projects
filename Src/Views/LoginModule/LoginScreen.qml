import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15

Item {
    id: loginScreen
    width: 1024
    height: 600

    signal loginRequested(string username, string password)

    Rectangle {
        anchors.fill: parent
        color: "#0D1B2A"  // Deep Navy Blue

        ColumnLayout {
            anchors.centerIn: parent
            spacing: 30

            Text {
                text: "AutoNova"
                font.pixelSize: 36
                font.bold: true
                color: "#E0E1DD"
                horizontalAlignment: Text.AlignHCenter
                Layout.alignment: Qt.AlignHCenter
            }

            Rectangle {
                width: 380
                height: 220
                radius: 12
                color: "#1B263B"
                border.color: "#415A77"
                border.width: 2
                anchors.horizontalCenter: parent.horizontalCenter

                ColumnLayout {
                    anchors.fill: parent
                    anchors.margins: 20
                    spacing: 20

                    TextField {
                        id: usernameField
                        placeholderText: "Username"
                        font.pixelSize: 16
                        color: "white"
                        padding: 10
                        background: Rectangle {
                            radius: 6
                            color: "#778DA9"
                        }
                        Layout.fillWidth: true
                    }

                    TextField {
                        id: passwordField
                        placeholderText: "Password"
                        echoMode: TextInput.Password
                        font.pixelSize: 16
                        color: "white"
                        padding: 10
                        background: Rectangle {
                            radius: 6
                            color: "#778DA9"
                        }
                        Layout.fillWidth: true
                    }

                    Button {
                        text: "Login"
                        font.bold: true
                        font.pixelSize: 16
                        padding: 10
                        background: Rectangle {
                            color: "#0D6EFD"
                            radius: 6
                        }
                        contentItem: Text {
                            text: qsTr("Login")
                            color: "white"
                            font.bold: true
                            font.pixelSize: 16
                            horizontalAlignment: Text.AlignHCenter
                            verticalAlignment: Text.AlignVCenter
                        }
                        Layout.alignment: Qt.AlignHCenter

                        onClicked: {
                            loginRequested(usernameField.text, passwordField.text)
                        }
                    }
                }
            }
        }
    }
}
