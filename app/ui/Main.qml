pragma ComponentBehavior: Bound // [self note]: shall be added in all qml files

import QtQuick
import QtQuick.Layouts

import ui
import woof as WoofUi

WoofUi.Window
{
    id: root

    ColumnLayout
    {
        anchors.fill: parent

        Header {}

        Body {}
    }
}
