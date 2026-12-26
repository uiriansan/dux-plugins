.pragma library

function findSettings(item) {
    while (item) {
        if (item.saveValue !== undefined && item.loadValue !== undefined)
            return item;
        item = item.parent;
    }
    return null;
}

function toCammelCase(str) {
  // Split on comma, comma+space, underscore, dash, uppercase letters and numbers after a string of letters:
  return String(str)
    .split(/[,|\s_-]|(?=[A-Z])|(?<=[a-zA-Z])(?=\d)/)
    .map((s, i) => {
      if (i === 0) return s;
      return s.toLowerCase().charAt(0).toUpperCase() + s.slice(1);
    })
    .join("");
}

function toTitleCase(str = "") {
    return String(str)
        .toLowerCase()
        .replace(/(?:^|\s)\S/g, (match) => match.toUpperCase());
}

function strTruncate(str, maxLength, elide = true, elideStr = "…") {
    if (maxLength > 0 && str.length > maxLength && str.length > maxLength - (elide ? elideStr.length : 0)) {
        str = str.slice(0, maxLength - (elide ? elideStr.length : 1));
        if (elide)
            str = str.trim() + elideStr;
    }
    return str;
}

function templateStringDataObj({ layoutID = "", layoutName = "", workspaceIndex = "", workspaceName = "", outputName = "", workspaceNamed = false }) {
    return {
        layoutID,
        layoutName,
        workspaceIndex,
        workspaceName,
        workspaceNameOrIndex: workspaceNamed ? workspaceName : workspaceIndex,
        outputName,
    };
}

function parseTemplateStringModifiers(str = "") {
    return str.match(/(?:[^,(]+(?:\([^)]*\))?)/g)?.map(mod => {
        const match = mod.trim().match(/^(\w+)(?:\((.*?)\))?$/);

        return match && {
            name: match[1],
            arg: match[2]?.replace(", ", ",").split(",").map(arg => arg.trim()) ?? []
        };
    }).filter(Boolean) ?? [];
}

function applyTemplateModifiers(value, mods, workspaceNamed, short, maxLength) {
    let fValue = value;

    let makeBold = false;
    let fontWeight;
    let makeItalic = false;

    for (const mod of mods) {
        switch (mod.name) {
            case "trunc":
                {
                    const maxLength = mod.arg?.[0] ?? fValue.length;
                    const suffix = mod.arg?.[1].trim() ?? null;
                    fValue = strTruncate(fValue, maxLength);
                }
                break;
            case "truncCons":
                {
                    const maxLength = mod.arg?.[0] ?? fValue.length;
                    const suffix = mod.arg?.[1].trim() ?? null;
                    const stripConsonants = fValue.replace(/[aeiou]/gi, "");
                    fValue = strTruncate(stripConsonants, maxLength);
                }
                break;
            case "upper":
                fValue = fValue.toUpperCase();
                break;
            case "lower":
                fValue = fValue.toLowerCase();
                break;
            case "title":
                fValue = toTitleCase(fValue);
                break;
            case "pad":
                {
                    const length = mod.arg?.[0] ?? 0;
                    const str = mod.arg?.[1] ?? "";
                    fValue = fValue.padStart(length, str);
                }
                break;
            case "ifWorkspaceNamed":
                if (!workspaceNamed)
                    fValue = "";
                break;
            case "ifWorkspaceNotNamed":
                if (workspaceNamed)
                    fValue = "";
                break;
            case "ifShort":
                if (!short)
                    fValue = "";
                break;
            case "ifNotShort":
                if (short)
                    fValue = "";
                break;
            case "bold":
                makeBold = true;
                fontWeight = mod.arg?.[0] ?? 600;
                break;
            case "italic":
                makeItalic = true;
                break;
        }
    }
    fValue = strTruncate(fValue, maxLength);

    if (makeBold || makeItalic) {
        const spanEl = `<span style="${makeBold ? 'font-weight: ' + String(fontWeight) + ';' : ''} ${makeItalic ? 'font-style: italic;' : ''}">`;
        fValue = `${spanEl}${fValue}</span>`
    }
    return fValue;
}

function renderTemplateString(str, data, workspaceNamed = false, short = false, maxLength = -1) {
    if (str.length === 0)
        return data.layoutName ?? "";

    const exp = /<(?:"((?:\\.|[^"\\])*)"|([a-zA-Z_$][\w$]*(?:::\w+)?))(?:\s*\[(.*?)\])?>/g;

    return str.replace(exp, (_, string, placeholder, mods) => {
        let value;

        if (string !== undefined) {
            // Remove HTML tags
            value = string.replace(/((?:<[^>]+>)|(?:&[a-zA-Z0-9#]+;))/g, "");
            // Remove quote escapes:
            value = value.replace(/\\(["\\])/g, "$1");
        } else {
            if (!Object.prototype.hasOwnProperty.call(data, placeholder))
                return "";

            value = String(data[placeholder] ?? "");
        }
        return applyTemplateModifiers(value, parseTemplateStringModifiers(mods), workspaceNamed, short, maxLength);
    });
}
