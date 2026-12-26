import QtQuick
import QtQuick.Layouts
import qs.Common
import qs.Modules.Plugins
import qs.DCommon.Widgets
import qs.Modules.Settings.Widgets
import "Utils.js" as Utils

Column {
    id: root
    spacing: Theme.spacingL

    property bool useBuiltInIcons: widgetUseBuiltInIcons.value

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

    SliderSetting {
        id: maxLabelLength
        settingKey: "maxLabelLength"
        label: "Max label length"
        minimum: 5
        maximum: 100
        unit: " chars"
        defaultValue: 25
    }

    Column {
        spacing: 10
        width: parent.width

        Column {
            spacing: 5
            width: parent.width

            StringSetting {
                id: labelTemplate
                settingKey: "labelTemplate"
                label: "Label format"
                description: "Customize the widget label with placeholders and string modifiers."
                placeholder: "<layoutName>"
                defaultValue: "<layoutName>"
            }

            Text {
                property string previewLabel: Utils.renderTemplateString(labelTemplate.value, Utils.templateStringDataObj({
                    layoutID: "scrolling",
                    layoutName: "Scrolling",
                    workspaceIndex: 1,
                    workspaceName: "ws-1",
                    outputName: "HDMI-A-1"
                }), false, false)

                property string previewLabelShort: Utils.renderTemplateString(labelTemplate.value, Utils.templateStringDataObj({
                    layoutID: "scrolling",
                    layoutName: "Scrolling",
                    workspaceIndex: 1,
                    workspaceName: "ws-1",
                    outputName: "HDMI-A-1"
                }), false, true)

                textFormat: Text.RichText
                width: parent.width
                text: `
                    <span style="font-weight: medium;">Preview:</span> ${previewLabel.length > Number(maxLabelLength.value) ? previewLabel.slice(0, Number(maxLabelLength.value)) + "…" : previewLabel}
                    ${previewLabel === previewLabelShort ? '' : '<br/><span style="font-weight: medium;">Preview (short):</span> ' + previewLabelShort.length > Number(maxLabelLength.value) ? previewLabelShort.slice(0, Number(maxLabelLength.value)) + "…" : previewLabelShort}
                `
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
                        <li><code>[trunc(n, str?)]</code>: truncate the placeholder to <code>n</code> characters and append <code>str</code> to the end, if provided;</li>
                        <li><code>[truncCons(n, str?)]</code>: same as <code>trunc</code>, but outputs only consonants;</li>
                        <li><code>[upper]</code>: convert all characters to upper case;</li>
                        <li><code>[lower]</code>: convert all characters to lower case;</li>
                        <li><code>[title]</code>: convert the placeholder to <code>Title Case</code>;</li>
                        <li><code>[pad(n, str)]</code>: add <code>str</code> before the placeholder until it reaches a total length of <code>n</code>;</li>
                        <li><code>ifWorkspaceNamed</code>: only display the placeholder if the active workspace is named;</li>
                        <li><code>ifWorkspaceNotNamed</code>: the opposite of <code>ifWorkspaceNamed</code>;</li>
                        <li><code>ifShort</code>: only display the placeholder in the small widget version (i.e., vertical bar);</li>
                        <li><code>ifNotShort</code>: the opposite of <code>ifShort</code>;</li>
                        <li><code>bold(weight?)</code>: make the placeholder bold or set a custom font <code>weight</code>;</li>
                        <li><code>italic</code>: make the placeholder italic</li>
                    </ul>
                    <p>"?" are optional.</p>

                    <h4>Examples</h4>
                    <code>
                        &lt;layoutName&gt;<br/>
                        &lt;layoutName[title, bold(600)]&gt;<br/>
                        &lt;layoutName[truncCons(3)]&gt;<br/>
                        &lt;workspaceName[trunc(5, …)]&gt;<br/>
                        Workspace &lt;workspaceIndex[pad(3, 0)]&gt;<br/>
                        &lt;outputName[upper, italic]&gt;<br/>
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
        id: labelOrientation
        settingKey: "labelOrientation"
        label: "Label orientation"
        description: "How to orient the widget label in vertical bars."
        options: [
            {
                label: "Horizontal",
                value: "h"
            },
            {
                label: "Vertical (left)",
                value: "vl"
            },
            {
                label: "Vertical (right)",
                value: "vr"
            },
        ]
        defaultValue: "h"
    }

    SelectionSetting {
        settingKey: "widgetLabelSize"
        label: "Label size"
        options: [
            {
                label: "Extra small",
                value: String(Theme.fontSizeXSmall)
            },
            {
                label: "Small",
                value: String(Theme.fontSizeSmall)
            },
            {
                label: "Medium",
                value: String(Theme.fontSizeMedium)
            },
            {
                label: "Large",
                value: String(Theme.fontSizeLarge)
            },
        ]
        defaultValue: String(Theme.fontSizeSmall)
    }

    SelectionSetting {
        settingKey: "widgetIconSize"
        label: "Icon size"
        options: [
            {
                label: "Extra small",
                value: String(Theme.iconSizeSmall)
            },
            {
                label: "Small",
                value: String(Theme.iconSizeMedium)
            },
            {
                label: "Medium",
                value: String(Theme.iconSize)
            },
            {
                label: "Large",
                value: String(Theme.iconSizeLarge)
            },
        ]
        defaultValue: String(Theme.iconSizeSmall)
    }

    // SettingsButtonGroupRow {
    //     tags: ["None", "90°", "-90°", "Stack"]
    //     settingKey: "labelRotation"
    //     title: "Label rotation"
    //     description: "How to orient the widget label. \"Stack\" stacks the characters on top of each other."
    //     model: tags
    //     values: tags
    //     minButtonWidth: parent.width / 4 - buttonPadding * 3
    //     fallbackValue: "Stack"
    //
    //     onValueSelected: v => {
    //         console.error(v);
    //         value = v;
    //     }
    // }

    ToggleSetting {
        settingKey: "displayIcon"
        label: "Display icon"
        defaultValue: true
    }

    ToggleSetting {
        id: widgetUseBuiltInIcons
        settingKey: "widgetUseBuiltInIcons"
        label: "Use built-in layout icons"
        description: "You can customize the icons in the 'Layouts' tab if disable."
        defaultValue: true
    }
}
