import QtQuick
import qs

// what the What's new sheet says about this release: the version's own section
// of CHANGELOG.md, written out by support/whatsnew/build-notes.py so the two
// never disagree. edit the changelog, then run that again, rather than this file.
// pictures are paths under assets/; one that is not there yet keeps its place
// while `placeholders` is on, and folds away once it is off
QtObject {
    // the sheet opens by itself once, on the first start of a shell whose
    // VERSION file says this
    readonly property string version: "0.1"
    readonly property string name: I18n.tr("First release")
    readonly property string date: I18n.tr("30 November 2026")
    readonly property bool placeholders: true
    readonly property var heroes: []
    readonly property string intro: "The first release of Vero: a Material 3 Expressive desktop for Hyprland, built on Quickshell."
    readonly property var sections: [
        {
            "level": 1,
            "icon": "palette",
            "title": I18n.tr("Look and feel"),
            "intro": "",
            "images": [],
            "items": [
                {
                    "text": "The V mark, drawn in your accent colour. Clock and Settings have new app icons.",
                    "code": ""
                }
            ]
        },
        {
            "level": 1,
            "icon": "update",
            "title": I18n.tr("Updates"),
            "intro": "",
            "images": [],
            "items": [
                {
                    "text": "Automatic update checks are off for now. To update, pull the latest source and run <code>./install.sh</code> again.",
                    "code": ""
                }
            ]
        }
    ]
    // the whole history, every version
    readonly property string fullUrl: "https://github.com/5aranx/vero/blob/main/CHANGELOG.md"
}
