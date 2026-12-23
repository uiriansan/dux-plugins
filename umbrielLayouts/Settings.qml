import QtQuick
import QtQuick.Layouts
import qs.Common
import qs.Modules.Plugins
import qs.DCommon.Widgets
import qs.Modules.Settings.Widgets

import "Layouts.js" as Layouts
import "Utils.js" as Utils

PluginSettings {
    id: root
    pluginId: "umbrielLayoutHelper"

    property bool useBuiltInIcons: widgetUseBuiltInIcons.value && popoutUseBuiltInIcons.value

    Column {
        width: parent.width
        spacing: 20

        StyledText {
            width: parent.width
            text: "Bar widget"
            font.pixelSize: Theme.fontSizeLarge
            font.weight: Font.Bold
            color: Theme.surfaceText
        }

        ToggleSetting {
            settingKey: "layoutFollowFocus"
            label: "Follow focus"
            description: "Always display the layout of the focused workspace/output instead of the active layout on the output the bar is in."
            defaultValue: false
        }

        ToggleSetting {
            id: displayLabel
            settingKey: "displayLabel"
            label: "Display label"
            defaultValue: true
        }

        Column {
            spacing: 10
            width: parent.width

            Column {
                spacing: 5
                width: parent.width

                StringSetting {
                    id: labelFormat
                    settingKey: "labelTemplate"
                    label: "Label format"
                    description: "Customize the widget label with placeholders and string modifiers."
                    placeholder: "<layoutName>"
                    defaultValue: "<layoutName>"
                }

                Text {
                    textFormat: Text.RichText
                    width: parent.width
                    text: `<span style="font-weight: medium;">Preview:</span> ${Utils.renderTemplateString(labelFormat.value, Utils.templateStringDataObj({
                        layoutID: "scrolling",
                        layoutName: "Scrolling",
                        workspaceIndex: 1,
                        workspaceName: "ws-1",
                        outputName: "HDMI-A-1",
                        workspaceNamed: false,
                    }), false, false)}`
                    font.pixelSize: Theme.fontSizeSmall
                    color: Theme.surfaceText
                }
            }

            DCollapsibleSection {
                width: parent.width
                title: "Formatting options"
                expanded: false
                showBackground: true

                TextEdit {
                    readOnly: true
                    selectByMouse: true
                    textFormat: TextEdit.RichText
                    wrapMode: TextEdit.WordWrap
                    Layout.fillWidth: true
                    text: `
                        <h4>Placeholders</h4>
                        <p>Placeholders are wrapped in <code>"&lt;&gt;"</code>.</p>
                        <ul>
                            <li><code>&lt;layoutID&gt;</code></li>
                            <li><code>&lt;layoutName&gt;</code></li>
                            <li><code>&lt;workspaceIndex&gt;</code></li>
                            <li><code>&lt;workspaceName&gt;</code></li>
                            <li><code>&lt;workspaceNameOrIndex&gt;</code></li>
                            <li><code>&lt;outputName&gt;</code></li>
                            <li><code>&lt;"*"&gt;</code></li>
                        </ul>
                        <p>"*" can be any custom string.</p>

                        <h4>Modifiers</h4>
                        <p>You cad add any number of modifiers to the placeholders listed above by wrapping them in <code>"[]"</code>. Some modifiers require arguments, which are passed inside <code>"()"</code>.</p>
                        <ul>
                            <li><code>[trunc(n)]</code>: truncate the string to <code>n</code> characters</li>
                            <li><code>[truncCons(n)]</code>: same as <code>trunc</code>, but includes only consonants;</li>
                            <li><code>[upper]</code>: convert all characters to upper case;</li>
                            <li><code>[lower]</code>: convert all characters to lower case;</li>
                            <li><code>[title]</code>: convert the string to <code>Title Case</code>;</li>
                            <li><code>[pad(n, str)]</code>: add <code>str</code> before the placeholder until it reaches a total length of <code>n</code>;</li>
                            <li><code>ifWorkspaceNamed</code>: only display the placeholder if the active workspace is named;</li>
                            <li><code>ifWorkspaceNotNamed</code>: the opposite of <code>ifWorkspaceNamed</code>;</li>
                            <li><code>ifShort</code>: only display the placeholder in the small widget version (i.e., vertical bar);</li>
                            <li><code>ifNotShort</code>: the opposite of <code>ifShort</code>.</li>
                        </ul>

                        <h4>Examples</h4>
                        <code>
                            &lt;layoutName&gt;<br/>
                            &lt;layoutName[title]&gt;<br/>
                            &lt;layoutName[truncCons(3)]&gt;<br/>
                            Workspace &lt;workspaceIndex[pad(3, 0)]&gt;<br/>
                            &lt;outputName[upper]&gt;<br/>
                            &lt;"Workspace "[ifWorkspaceNotNamed]&gt; ...<br/>
                            &lt;"Workspace "[ifNotShort]&gt;&lt;"WS-"[ifShort]&gt; ...<br/>
                            &lt;workspaceNameOrIndex[title]&gt;
                        </code>
                    `
                    font.pixelSize: Theme.fontSizeSmall
                    color: Theme.surfaceText
                }
            }
        }

        SelectionSetting {
            settingKey: "iconSize"
            label: "Icon size"
            options: [
                {label: "Extra small", value: Theme.iconSizeSmall},
                {label: "Small", value: Theme.iconSizeMedium},
                {label: "Medium", value: Theme.iconSize},
                {label: "Large", value: Theme.iconSizeLarge},
            ]
            defaultValue: Theme.iconSizeSmall
        }

        SelectionSetting {
            settingKey: "labelSize"
            label: "Label size"
            options: [
                {label: "Extra small", value: Theme.fontSizeXSmall},
                {label: "Small", value: Theme.fontSizeSmall},
                {label: "Medium", value: Theme.fontSizeMedium},
                {label: "Large", value: Theme.fontSizeLarge},
            ]
            defaultValue: Theme.fontSizeSmall
        }

        ToggleSetting {
            id: widgetUseBuiltInIcons
            settingKey: "widgetUseBuiltInIcons"
            label: "Use built-in layout icons"
            description: "You can customize the icons in the 'Layouts' section if disable."
            defaultValue: true
        }

        Rectangle {
            width: parent.width
            height: Theme.dividerWidth
            color: Theme.outlineVariant
        }

        StyledText {
            width: parent.width
            text: "Popout"
            font.pixelSize: Theme.fontSizeLarge
            font.weight: Font.Bold
            color: Theme.surfaceText
        }

        ToggleSetting {
            settingKey: "popoutCloseOnLayoutSelect"
            label: "Close on layout selected"
            defaultValue: false
        }

        ToggleSetting {
            id: popoutUseBuiltInIcons
            settingKey: "popoutUseBuiltInIcons"
            label: "Use built-in layout icons"
            description: "You can customize the icons in the 'Layouts' section if disable."
            defaultValue: true
        }

        Column {
            width: parent.width
            spacing: 10

            StyledText {
                width: parent.width
                text: "Sections"
                font.pixelSize: Theme.fontSizeLarge
                font.weight: Font.Medium
                color: Theme.surfaceText
            }

            ToggleSetting {
                settingKey: "popoutSectionsLayouts"
                label: "Layouts"
                defaultValue: true
                enabled: false
            }

            ToggleSetting {
                settingKey: "popoutSectionsPresets"
                label: "Presets"
                defaultValue: true
            }
        } 

        Column {
            id: layoutsOptions
            width: parent.width
            spacing: 20

            Rectangle {
                width: parent.width
                height: Theme.dividerWidth
                color: Theme.outlineVariant
            }

            Column {
                width: parent.width

                spacing: 5

                StyledText {
                    width: parent.width
                    text: "Layouts"
                    font.pixelSize: Theme.fontSizeLarge
                    font.weight: Font.Bold
                    color: Theme.surfaceText
                }

                Text {
                    width: parent.width
                    textFormat: Text.RichText
                    text: 'Assign custom labels and icons for each layout. You can find all available icons on <a style="color: white; text-decoration: underline;" href="https://fonts.google.com/icons?">Google Fonts Material Icons</a>.'
                    font.pixelSize: Theme.fontSizeSmall
                    wrapMode: Text.WordWrap
                    color: Theme.surfaceText
                    onLinkActivated: (link) => Qt.openUrlExternally(link)

                    HoverHandler {
                        enabled: parent.hoveredLink !== ""
                        cursorShape: Qt.PointingHandCursor
                    }
                }
            }

            Repeater {
                model: Layouts.defaults
                delegate: Item {
                    required property var modelData

                    width: parent.width
                    height: childrenRect.height

                    RowLayout {
                        width: parent.width
                        spacing: Theme.spacingS

                        property string iconName: modelData.icon

                        StringSetting {
                            Layout.preferredWidth: parent.width / 2
                            settingKey: modelData.name.toLowerCase() + "Label"
                            label: modelData.name
                            placeholder: modelData.name
                            defaultValue: modelData.name
                        }

                        CustomStringSetting {
                            Layout.preferredWidth: parent.width / 2
                            settingKey: modelData.name.toLowerCase() + "Icon"
                            label: "Icon"
                            icon: parent.iconName
                            placeholder: modelData.icon
                            defaultValue: modelData.icon
                            enabled: !root.useBuiltInIcons
                            opacity: root.useBuiltInIcons ? 0.5 : 1.0

                            onTextChanged: {
                                parent.iconName = text;
                            }
                        }
                    }
                }
            }
        }

        Rectangle {
            width: parent.width
            height: Theme.dividerWidth
            color: Theme.outlineVariant
        }
    }

    // StyledText {
    //     width: parent.width
    //     text: "Commands to run when all sites are blocked"
    //     font.pixelSize: Theme.fontSizeSmall
    //     color: Theme.surfaceVariantText
    //     wrapMode: Text.WordWrap
    // }
    //
    // SelectionSetting {
    //     settingKey: "commandType"
    //     label: "Command type"
    //     options: [
    //         {label: "Script", value: "script"},
    //         {label: "Single command", value: "command"},
    //     ]
    //     defaultValue: "command"
    // }
    //
    // StringSetting {
    //     settingKey: "commandField"
    //     label: "Command"
    //     placeholder: "Enter command"
    //     defaultValue: ""
    // }
    //
    // StyledText {
    //     width: parent.width
    //     text: "Addresses"
    //     font.pixelSize: Theme.fontSizeLarge
    //     font.weight: Font.Bold
    //     color: Theme.surfaceText
    // }
    //
    // RowLayout {
    //     width: parent.width
    //     spacing: Theme.spacingS
    //
    //     DTextField {
    //         id: customField
    //         anchors.bottom: parent.bottom
    //         outlined: true
    //         labelText: "Custom label"
    //         Layout.fillWidth: true
    //         text: ""
    //         onTextChanged: {}
    //         onAccepted: {}
    //     }
    //
    //     DButton {
    //         id: addOverrideBtn
    //         anchors.bottom: parent.bottom
    //         iconName: "add"
    //         text: "Add"
    //         enabled: true
    //         onClicked: {}
    //     }
    // }
    //
    // Column {
    //     Repeater {
    //         model: root.overridesModel
    //
    //         delegate: Rectangle {
    //             id: overrideItem
    //             required property var modelData
    //
    //             width: overridesList.width
    //             height: 48
    //             radius: Theme.cornerRadius
    //             color: SettingsMetrics.controlColor
    //             border.width: 0
    //
    //             StyledText {
    //                 anchors.left: parent.left
    //                 anchors.right: removeOverrideBtn.left
    //                 anchors.leftMargin: Theme.spacingM
    //                 anchors.rightMargin: Theme.spacingM
    //                 anchors.verticalCenter: parent.verticalCenter
    //                 text: overrideItem.modelData.raw + "  →  " + overrideItem.modelData.label
    //                 font.pixelSize: Theme.fontSizeMedium
    //                 color: Theme.surfaceText
    //                 elide: Text.ElideRight
    //             }
    //
    //             DActionButton {
    //                 id: removeOverrideBtn
    //                 anchors.right: parent.right
    //                 anchors.rightMargin: Theme.spacingS
    //                 anchors.verticalCenter: parent.verticalCenter
    //                 iconName: "close"
    //                 Accessible.name: "Remove"
    //                 iconSize: 16
    //                 buttonSize: 32
    //                 circular: true
    //                 iconColor: Theme.error
    //             }
    //         }
    //     }
    // }
}
