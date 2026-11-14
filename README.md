This Mailspring theme is based on Apple Mail (iMail/iCloud Mail)

I used Jamie Wilson’s (http://jamiewilson.io) Darkside theme as a base template.


Only tested on Windows.
![Preview](/Preview1.0.1.png)
My Mailspring community post

https://community.getmailspring.com/t/apple-theme-for-mailspring/5583

**Dark mode:**

The `apple-dark` folder is a second theme, **Apple Dark**, that uses the Apple Mail dark mode colors.

1. Install both themes: in Mailspring choose *Install Theme...* and pick this folder, then do it again and pick the `apple-dark` folder.
2. Open the theme picker (*Change Theme...*), choose **Automatic**, then set *When light* to **Apple** and *When dark* to **Apple Dark**. Mailspring switches between them when your system switches.

You can also pick **Apple Dark** directly if you always want it dark.

For developers: all colors live in `styles/ui-variables.less` (light) and `apple-dark/styles/ui-variables.less` (dark). The other stylesheets are shared. After editing anything in `styles/`, run `node build-dark.js` to copy the changes into `apple-dark/styles`.

**Requirements:**

Requires Mailspring avatars addon*

https://github.com/Striffly/mailspring-avatars/releases

*Note: I am not affiliated with apple at all*
