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

    // 杭の深さ（m）
    property real depth: 0.0
    // 目標の深さ（m）
    property real targetDepth: 10.0
    // 目標以上になったら true（バインディングで自動計算）
    readonly property bool isOver: depth >= targetDepth

    // ダミーの制御部：0.1秒ごとに深さを 0.05 m ずつ増やす
    Timer {
        interval: 100
        running: true
        repeat: true
        onTriggered: {
            window.depth += 0.05
            if (window.depth > 18.0) {
                window.depth = 0.0   // 18 m を超えたら最初に戻す（練習用）
            }
        }
    }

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

        // 警告の帯：超えたときだけ見える（場所はずっと確保して、表示がガタつかないようにする）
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