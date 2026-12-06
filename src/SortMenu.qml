import QtQuick

// The orders a folder can be in, plus whether folders group ahead of files
// (off by default, like macOS Finder) and whether the list's dates show
// their time (on by default). Ctrl+S steps through the orders from the keyboard.
FolioMenu {
    id: menu

    // The pane's, so sort order definitions live in one place.
    property var orders: []
    // The backend of the pane whose folder it sorts.
    property var target: backend
    // The window, whose dateTime says whether the list shows times.
    property var host: null

    Instantiator {
        model: menu.orders
        delegate: FolioMenuItem {
            required property var modelData
            text: modelData.label
            checked: menu.target.folder.sortMode === modelData.mode
            onTriggered: menu.target.chooseSort(modelData.mode)
        }
        onObjectAdded: (index, object) => menu.insertItem(index, object)
        onObjectRemoved: (index, object) => menu.removeItem(object)
    }

    MenuLine { }

    FolioMenuItem {
        text: qsTr("Folders first")
        checked: !!menu.target.folder.foldersFirst
        onTriggered: menu.target.setFoldersFirst(!menu.target.folder.foldersFirst)
    }

    FolioMenuItem {
        text: qsTr("Show time")
        checked: !!menu.host && !!menu.host.dateTime
        onTriggered: if (menu.host) menu.host.dateTime = !menu.host.dateTime
    }
}
