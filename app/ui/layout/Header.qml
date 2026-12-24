pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Layouts

import woof as WoofUi

RowLayout
{
    Layout.fillWidth: true
    Layout.maximumHeight: 30

    WoofUi.Dragwindow
    {
        layout_fill: true
    }

    WoofUi.WinControls {}
}
