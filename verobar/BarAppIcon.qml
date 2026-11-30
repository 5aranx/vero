import QtQuick
import qs
import qs.veroicons

// an app's icon as the dock draws it: its tile in vero's icons, else the theme's
Item {
    id: appIcon

    property var app: null
    property string source: ""
    property real size: Theme.dp(24)
    property bool hovered: false
    readonly property string veroSlot: !appIcon.app || Prefs.envLegacyIcons ? "" : VeroIcons.slotFor(appIcon.app.appId, appIcon.app.icon, appIcon.app.name)

    width: appIcon.size
    height: appIcon.size

    // never off the main thread: an icon theme source loaded
    // asynchronously takes the whole shell down
    Image {
        anchors.fill: parent
        visible: appIcon.veroSlot === ""
        sourceSize.width: appIcon.size * 2
        sourceSize.height: appIcon.size * 2
        source: appIcon.veroSlot === "" ? appIcon.source : ""
        smooth: true
    }

    Loader {
        anchors.centerIn: parent
        active: appIcon.veroSlot !== ""

        sourceComponent: TonalIcon {
            size: appIcon.size
            slot: appIcon.veroSlot
            hovered: appIcon.hovered
        }

    }

}
