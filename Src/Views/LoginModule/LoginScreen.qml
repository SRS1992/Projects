// LoginScreen.qml
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Item {
    signal loginRequested(string username, string password)

    Rectangle {
        anchors.fill: parent
        color: "#001F3F" // Dark Blue

        ColumnLayout {
            anchors.centerIn: parent
            spacing: 20

            Label {
                text: "Login"
                font.pixelSize: 28
                color: "white"
                horizontalAlignment: Text.AlignHCenter
                Layout.alignment: Qt.AlignHCenter
            }

            TextField {
                id: usernameField
                placeholderText: "Username"
                width: 300
            }

            TextField {
                id: passwordField
                placeholderText: "Password"
                echoMode: TextInput.Password
                width: 300
            }

            Button {
                text: "Login"
                width: 300
                onClicked: {
                    loginRequested(usernameField.text, passwordField.text)
                }
            }
        }
    }
}
