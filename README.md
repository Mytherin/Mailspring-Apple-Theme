This Mailspring theme is based on Apple Mail (iMail/iCloud Mail)

I used Jamie Wilson’s (http://jamiewilson.io) Darkside theme as a base template.


Only tested on Windows.
![Preview](/Preview1.0.1.png)
My Mailspring community post

https://community.getmailspring.com/t/apple-theme-for-mailspring/5583

**Install:**

Download **Apple.zip** (light) and/or **Apple-Dark.zip** (dark) from the [latest release](https://github.com/Mytherin/Mailspring-Apple-Theme/releases/latest) and unzip them, then follow the steps below.

To publish a new release, bump `version` in both `package.json` files, then push a tag (`git tag v1.2.0 && git push origin v1.2.0`). GitHub Actions builds the zips with `package.sh` and attaches them to the release.

**Dark mode:**

The `apple-dark` folder is a second theme, **Apple Dark**, that uses the Apple Mail dark mode colors.

1. Install both themes: in Mailspring choose *Install Theme...* and pick this folder, then do it again and pick the `apple-dark` folder.
2. Open the theme picker (*Change Theme...*), choose **Automatic**, then set *When light* to **Apple** and *When dark* to **Apple Dark**. Mailspring switches between them when your system switches.

You can also pick **Apple Dark** directly if you always want it dark.

For developers: all colors live in `styles/ui-variables.less` (light) and `apple-dark/styles/ui-variables.less` (dark). The other stylesheets are shared. After editing anything in `styles/`, run `node build-dark.js` to copy the changes into `apple-dark/styles`.

*Note: I am not affiliated with apple at all*
