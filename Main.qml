import QtQuick
import QtQuick.Controls.Basic
import QtQuick.Layouts

ApplicationWindow {
    id: window
    width: 800
    height: 480
    visible: true
    title: qsTr("杭打ち機 モニター")
    color: "#1f1f1f"

    // ダミーの制御部（C++）
    DepthSource {
        id: source
    }

    // 杭の深さ（m）：C++の値をバインディングで受け取る
    property real depth: source.depth
    // 目標の深さ（m）
    property real targetDepth: 15.0
    // 目標以上になったら true
    readonly property bool isOver: depth >= targetDepth

    ColumnLayout {
        anchors.centerIn: parent
        spacing: 16

        Label {
            text: "杭の深さ"
            color: "#e0e0e0"
            font.pixelSize: 28
            Layout.alignment: Qt.AlignHCenter
        }

        Label {
            text: window.depth.toFixed(1) + " m"
            color: window.isOver ? "#ff5252" : "#ffffff"
            font.pixelSize: 110
            font.bold: true
            Layout.alignment: Qt.AlignHCenter
        }

        Label {
            text: "目標 " + window.targetDepth.toFixed(1) + " m"
            color: "#9e9e9e"
            font.pixelSize: 24
            Layout.alignment: Qt.AlignHCenter
        }

        Rectangle {
            color: "#c62828"
            radius: 8
            opacity: window.isOver ? 1 : 0
            Layout.preferredWidth: 680
            Layout.preferredHeight: 72
            Layout.alignment: Qt.AlignHCenter

            Label {
                anchors.centerIn: parent
                text: "！ 目標の深さを超えました　打ち込みを止めてください"
                color: "#ffffff"
                font.pixelSize: 26
                font.bold: true
            }
        }
    }
}