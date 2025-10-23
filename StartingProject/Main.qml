import QtQuick

Window {

    // TODO: change the size to ensure it forms the standard business card ratio of approx 1:1.586
    // HINT: you may wish to use a binding

    width: 640
    height: width/1.586

    visible: true
    title: qsTr("Business Card")
    color: "white"

    component ContactInfo: QtObject {

        // This is a ContactInfo object which provides the properties to fill in.
        // You can create as many instances of this as you like with different property values.

        // show these properties all the time:
        property string name
        property url photo

        // Basic Info properties:
        property string occupation
        property string company

        // Detailed Info properties:
        property string address
        property string country
        property string phone
        property string email
        property url webSite
    }

    ContactInfo {
        id: myContactInfo

        // this is one example instance of a ContactInfo inline Component
        // showing how the properties are populated.

        name: "Tudo"
        photo: Qt.resolvedUrl("IDPhoto.png")
        occupation: "QML Enthusiast"
        company: "Nucare Soft"
        address: "Osong station"
        country: "VietNam"
        phone: "+01 2345 567 890"
        email: "dotu@server.com"
        webSite: Qt.url("https://www.qt.io")
    }

    /* Your solution should contain these key features:

        - A Text element for each of the ContactInfo properties.
        - The name and photo image should be shown all the time.
        - These should be grouped into two categories "Basic Info" and "Details".
        - Create a button using a MouseArea or TapHandler that can be used to
          toggle between showing the two categories of information.
        - Use a larger font size for the name
    */
    // 1. Using Rectangles with rounded corners for decoration and button styling

    Rectangle {
        id: borderRectangle

        anchors {
            fill: parent
            margins: 10
        }

        color: "transparent"
        border {
            color: "black"
            width: 2
        }
        radius: 15

        Item {
            id: borderItem
            anchors {
                fill: parent
                margins: borderRectangle.radius
            }

            //Make the frame for id Photo
            Rectangle {
                id: photoFrame

                anchors {
                    top: parent.top
                    right: parent.right

                }

                width: 200
                height: width

                color: "transparent"
                border {
                    color: "black"
                    width: 2
                }
                radius: 5
                //Add photo image
                Image {
                    id:  photoImage
                    anchors {
                        fill: parent
                        margins: photoFrame.radius
                    }

                    fillMode: Image.PreserveAspectFit

                    source: Qt.resolvedUrl("IDPhoto.png")
                }
            }

            // name:
            Text {
                id: nameText
                anchors {
                    left: parent.left
                    top: parent.top
                }

                text: myContactInfo.name

                font {
                    pixelSize: 50
                    weight: Font.Medium
                    capitalization: Font.AllUppercase
                }
            }

            //Button to show detail and a TapHandler
            Rectangle {
                id: detailButton
                property bool check: false
                property bool checkable: true

                signal clicked

                anchors {
                    left: parent.left
                    bottom: parent.bottom
                }

                width: 120
                height: width/3
                radius: height/2

                color: detailButton.check  || tapHander.pressed ? "white" : "black"
                border.color: detailButton.check  || tapHander.pressed ? "black" : "white"

                Text {
                    id: buttonText

                    anchors.centerIn: parent
                    text: qsTr("Details")
                    font.weight: Font.Bold

                    color: detailButton.check  || tapHander.pressed ? "back" : "white"

                }

                TapHandler {
                    id: tapHander
                    onTapped: {
                        if(detailButton.checkable) {
                            detailButton.check = !detailButton.check
                        }
                        detailButton.clicked()
                    }
                }

            }

            Item {
                id: basicInfo
                visible: !detailButton.check
                anchors {
                    top: nameText.bottom
                    topMargin: 10
                    left: parent.left
                    right: parent.right
                    bottom: parent.bottom
                }

                Text {
                    id: textOccupation
                    text: myContactInfo.occupation
                    font.pixelSize: 30
                }

                Text {
                    id: textCompany
                    text:myContactInfo.company
                    anchors.top: textOccupation.bottom
                    font.pixelSize: 30
                }

            }

            Item {
                id: detailInfo

                visible: detailButton.check

                anchors {
                    top: nameText.bottom
                    topMargin: 10
                    left: parent.left
                    right: parent.right
                    bottom: parent.bottom
                }

                Text {
                    id: textAddress
                    text: myContactInfo.address
                    font.pixelSize: 20
                }

                Text {
                    id: textCountry
                    text: myContactInfo.country
                    anchors.top: textAddress.bottom
                    font.pixelSize: 20

                }
                Text {
                    id: textPhone
                    text: myContactInfo.phone
                    anchors.top: textCountry.bottom
                    font.pixelSize: 20
                }
                Text {
                    id: textEmail
                    text: myContactInfo.email
                    anchors.top: textPhone.bottom
                    font.pixelSize: 20
                }
                Text {
                    id: textWebSite
                    text: myContactInfo.webSite
                    anchors.top: textEmail.bottom
                    font.pixelSize: 20
                }
            }
        }

    }
}


