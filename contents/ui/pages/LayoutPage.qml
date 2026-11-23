import "../components" as Components
import QtQuick
import QtQuick.Controls as QQC2
import QtQuick.Layouts

Flickable {
    id: page

    property var cfg
    property Item edgeSafeContainer: null

    contentHeight: layoutCol.implicitHeight + 40
    clip: true
    boundsBehavior: Flickable.StopAtBounds

    ColumnLayout {
        id: layoutCol

        spacing: 18

        anchors {
            left: parent.left
            right: parent.right
            top: parent.top
            margins: 24
        }

        Components.SectionLabel {
            text: "DIMENSIONS"
        }

        Components.Card {
            Layout.fillWidth: true

            Components.SettingRow {
                label: "Vertical Layout"

                Components.Toggle {
                    checked: cfg.verticalLayout
                    onToggled: cfg.verticalLayout = checked
                }

            }

            Components.Divider {
            }

            Components.SettingRow {
                label: "Fixed Width"

                Components.Toggle {
                    id: fwToggle

                    checked: cfg.useFixedWidth
                    onToggled: cfg.useFixedWidth = checked
                }

            }

            Components.Divider {
            }

            Components.SettingRow {
                label: "Widget Width"
                opacity: fwToggle.checked ? 1 : 0.3

                Components.SpinBox {
                    from: 100
                    to: 800
                    stepSize: 10
                    value: cfg.widgetWidth
                    enabled: fwToggle.checked
                    onValueModified: cfg.widgetWidth = value
                }

                Behavior on opacity {
                    NumberAnimation {
                        duration: 200
                    }

                }

            }

        }

        Components.SectionLabel {
            text: "VALUE WIDTH"
        }

        Components.Card {
            Layout.fillWidth: true

            Components.SettingRow {
                label: "Fixed Value Width"

                Components.Toggle {
                    id: flwToggle

                    checked: cfg.fixedLabelWidth
                    onToggled: cfg.fixedLabelWidth = checked
                }

            }

            Components.Divider {
            }

            Components.SettingRow {
                label: "Text Alignment"
                opacity: flwToggle.checked ? 1 : 0.3

                Components.ComboBox {
                    edgeSafeContainer: page.edgeSafeContainer
                    implicitWidth: 140
                    enabled: flwToggle.checked
                    model: ["Left", "Right", "Center"]
                    currentIndex: Math.max(0, Math.min(2, cfg.labelTextAlignment))
                    onActivated: function(i) {
                        cfg.labelTextAlignment = i;
                    }
                }

                Behavior on opacity {
                    NumberAnimation {
                        duration: 200
                    }

                }

            }

            Components.Divider {
            }

            Components.SettingRow {
                label: "Extra Width"
                opacity: flwToggle.checked ? 1 : 0.3

                Components.SpinBox {
                    from: 0
                    to: 40
                    value: cfg.fixedLabelWidthExtra
                    enabled: flwToggle.checked
                    onValueModified: cfg.fixedLabelWidthExtra = value
                }

                Behavior on opacity {
                    NumberAnimation {
                        duration: 200
                    }

                }

            }

        }

        Components.SectionLabel {
            text: "SPACING"
        }

        Components.Card {
            Layout.fillWidth: true

            Components.SettingRow {
                label: "Show Icons"

                Components.Toggle {
                    checked: cfg.showIcons
                    onToggled: cfg.showIcons = checked
                }

            }

            Components.Divider {
            }

            Components.SettingRow {
                label: "Item Spacing"

                Components.SpinBox {
                    from: 0
                    to: 50
                    value: cfg.itemSpacing
                    onValueModified: cfg.itemSpacing = value
                }

            }

            Components.Divider {
            }

            Components.SettingRow {
                label: "Icon-Label Spacing"

                Components.SpinBox {
                    from: 0
                    to: 20
                    value: cfg.iconTextSpacing
                    onValueModified: cfg.iconTextSpacing = value
                }

            }

        }

        Components.SectionLabel {
            text: "PADDING"
        }

        Components.Card {
            Layout.fillWidth: true

            Components.SettingRow {
                label: "Horizontal"

                Components.SpinBox {
                    from: 0
                    to: 50
                    value: cfg.horizontalPadding
                    onValueModified: cfg.horizontalPadding = value
                }

            }

            Components.Divider {
            }

            Components.SettingRow {
                label: "Vertical"

                Components.SpinBox {
                    from: 0
                    to: 50
                    value: cfg.verticalPadding
                    onValueModified: cfg.verticalPadding = value
                }

            }

        }

        Components.SectionLabel {
            text: "BACKGROUND"
        }

        Components.Card {
            Layout.fillWidth: true

            Text {
                text: "Desktop Opacity"
                color: Components.Theme.textPrimary
                font.pixelSize: 13
                Layout.fillWidth: true
                Layout.bottomMargin: 10

                HoverHandler {
                    cursorShape: Qt.IBeamCursor
                }

            }

            Components.Slider {
                Layout.fillWidth: true
                from: 0
                to: 100
                stepSize: 5
                value: cfg.bgOpacity
                onMoved: cfg.bgOpacity = value
            }

        }

    }

    QQC2.ScrollBar.vertical: QQC2.ScrollBar {
        policy: QQC2.ScrollBar.AsNeeded
    }

}
