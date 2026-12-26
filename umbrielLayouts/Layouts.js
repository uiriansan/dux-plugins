.pragma library

const defaults = [
    { id: "scrolling", name: "Scrolling", icon: "web_stories" },
    { id: "dwindle", name: "Dwindle", icon: "browse" },
    { id: "master", name: "Master", icon: "space_dashboard" },
    { id: "stacking", name: "Stacking", icon: "stacks" },
]

/* Stolen from omarluq/DMSMangoWMLayoutManager <https://github.com/omarluq/DMSMangoWMLayoutManager/blob/main/LayoutPreviewData.js> */
const iconData = {
    scrolling: [
        { x: 0.02, y: 0.18, w: 0.22, h: 0.64, opacity: 0.72 },
        { x: 0.2, y: 0.08, w: 0.24, h: 0.84, opacity: 0.82 },
        { x: 0.42, y: 0.0, w: 0.3, h: 1.0, accent: true, z: 2 },
        { x: 0.7, y: 0.08, w: 0.24, h: 0.84, opacity: 0.82 },
    ],
    dwindle: [
        { x: 0.0, y: 0.0, w: 0.5, h: 1.0, accent: true },
        { x: 0.52, y: 0.0, w: 0.48, h: 0.58 },
        { x: 0.52, y: 0.6, w: 0.24, h: 0.4 },
        { x: 0.76, y: 0.6, w: 0.24, h: 0.4 },
    ],
    master: [
        { x: 0.0, y: 0.0, w: 0.3, h: 0.48 },
        { x: 0.0, y: 0.52, w: 0.3, h: 0.48 },
        { x: 0.32, y: 0.0, w: 0.4, h: 1, accent: true },
        { x: 0.74, y: 0.0, w: 0.3, h: 0.48 },
        { x: 0.74, y: 0.52, w: 0.3, h: 0.48 },
    ],
    stacking: [
        { x: 0.08, y: 0.1, w: 0.34, h: 0.34, opacity: 0.65, z: 1 },
        { x: 0.64, y: 0.08, w: 0.34, h: 0.34, opacity: 0.65, z: 1 },
        { x: 0.0, y: 0.58, w: 0.36, h: 0.34, opacity: 0.75, z: 1 },
        { x: 0.64, y: 0.58, w: 0.34, h: 0.34, opacity: 0.75, z: 1 },
        { x: 0.25, y: 0.2, w: 0.5, h: 0.6, accent: true, z: 3 },
    ],
    unknown: [
        { x: 0.0, y: 0.0, w: 0.48, h: 0.48, accent: true },
        { x: 0.52, y: 0.0, w: 0.48, h: 0.48 },
        { x: 0.0, y: 0.52, w: 0.48, h: 0.48 },
        { x: 0.52, y: 0.52, w: 0.48, h: 0.48 }
    ]
};

function getIconDataFor(layout_id) {
    return iconData[layout_id] ?? iconData.unknown;
}

// property var presets: {
//    "scrolling": [
//        {
//            name: "a",
//            vertical: false,
//            default_extend_fraction: 0.5,
//            center_focused: "always",
//            center_last: true,
//        }
//    ],
//    "dwindle": [
//        {
//            preserve_split: false,
//            new_toward_cursor: false,
//        }
//    ],
//    "master": [
//        {
//            position: "center",
//            default_width_fraction: 0.55,
//            new_on_top: true,
//            new_becomes_master: false,
//        }
//    ],
//    "stacking": [
//        {}
//    ],
// }
