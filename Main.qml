import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15

ApplicationWindow {
    visible: true
    width: 1024
    height: 600
    title: qsTr("Car Infotainment System")

    Rectangle {
        anchors.fill: parent
        color: "#00008B"  // Dark Blue background

        Loader {
            id: screenLoader
            anchors.fill: parent
            source: "qrc:/Src/Views/LoginModule/LoginScreen.qml"

            onLoaded: {
                if (item && item.loginRequested) {
                    item.loginRequested.connect(function(username, password) {
                        console.log("Login clicked: ", username, password)
                        // Handle navigation or authentication
                    })
                }
            }
        }
    }
}
