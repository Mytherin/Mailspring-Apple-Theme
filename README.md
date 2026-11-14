<h1 align="center">Apple Theme for Mailspring</h1>

<p align="center">
  Make <a href="https://getmailspring.com">Mailspring</a> look like Apple Mail on macOS, in light <b>and</b> dark mode.
</p>

<p align="center">
  <a href="https://github.com/Mytherin/Mailspring-Apple-Theme/releases/latest"><img alt="Latest release" src="https://img.shields.io/github/v/release/Mytherin/Mailspring-Apple-Theme?label=download&style=flat-square"></a>
  <img alt="Light and dark" src="https://img.shields.io/badge/themes-light%20%2B%20dark-555?style=flat-square">
</p>

<table>
  <tr>
    <td><img alt="Apple (light)" src="docs/screenshot-light.png"></td>
    <td><img alt="Apple Dark" src="docs/screenshot-dark.png"></td>
  </tr>
  <tr>
    <td align="center"><b>Apple</b></td>
    <td align="center"><b>Apple Dark</b></td>
  </tr>
</table>

## Features

- **Two themes:** **Apple** (light) and **Apple Dark**, with colors sampled from Apple Mail on macOS.
- **Follows your system:** with Mailspring's *Automatic* theme setting, it switches between light and dark along with your OS.
- **Apple Mail sidebar:** rounded selection with a blue label, monochrome icons, plain unread counts, and disclosure chevrons.
- **Capsule toolbar:** related actions are grouped into rounded capsules, with a matching rounded search field.
- **New Message window:** clean header rows with hairline dividers, and a segmented formatting bar.

## Installation

1. Download **Apple.zip** (light) and/or **Apple-Dark.zip** (dark) from the [latest release](https://github.com/Mytherin/Mailspring-Apple-Theme/releases/latest) and unzip them.
2. In Mailspring, choose **Install Theme...** and select the unzipped **`Apple`** folder. Repeat for **`Apple-Dark`**. The menu item is in:
   - **Windows:** the menu button (☰) at the top right of the window
   - **macOS:** the **Mailspring** menu
   - **Linux:** the **Edit** menu
3. Choose **Change Theme...** from the same menu and pick the theme you want.

### Follow the system light / dark mode

In the theme picker (**Change Theme...**), choose **Automatic**, then set:

| Setting | Theme |
| --- | --- |
| *When light* | **Apple** |
| *When dark* | **Apple Dark** |

Mailspring then switches theme whenever your system does.

### Tip: show all accounts like Apple Mail

Click the small arrow next to the first sidebar heading and choose **All Accounts**. You'll get unified mailboxes at the top (each one expands per account) and a section per account below, like Apple Mail's sidebar.

## Development

| Path | What it is |
| --- | --- |
| `shared/styles/` | Stylesheets shared by both themes. Edit these, then run `node build.js`. |
| `apple-light/` | The **Apple** theme package. Its palette is `styles/ui-variables.less`; `styles/theme-overrides.less` holds light-only rules. |
| `apple-dark/` | The **Apple Dark** theme package, laid out the same way. |
| `build.js` | Copies `shared/styles/` into both theme packages. `node build.js --check` reports whether they are up to date. |
| `package.sh` | Builds `dist/Apple.zip` and `dist/Apple-Dark.zip`. |

Every color comes from a theme's `ui-variables.less`, and both palettes define the same variables. The other files in a theme's `styles/` folder are generated, so don't edit them directly; CI checks that they match `shared/styles/`.

To try your changes, install `apple-light/` and `apple-dark/` with **Install Theme...** (see Installation). Mailspring copies the folder when installing, so reinstall after rebuilding.

### Releasing

Bump `version` in `apple-light/package.json` and `apple-dark/package.json`, commit, then push a tag:

```sh
git tag v1.2.0
git push origin v1.2.0
```

GitHub Actions builds the zips and publishes them on a new release. (On a fork, enable Actions in the repository's *Actions* tab first.)

To republish an existing release (for example after a fix), move the tag and push it again; the workflow replaces that release's zips:

```sh
git tag -f -a v1.2.0 -m "v1.2.0"
git push -f origin v1.2.0
```

## Credits

- Based on Jamie Wilson's [Darkside](http://jamiewilson.io) theme.
- Discussion: [Apple theme on the Mailspring community forum](https://community.getmailspring.com/t/apple-theme-for-mailspring/5583).
- Tested with Mailspring 1.26 on Windows.

<sub>Not affiliated with Apple. Apple Mail and macOS are trademarks of Apple Inc.</sub>
