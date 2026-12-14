# Blue Hour · kitchen dispatch

The iPhone subscribes to `/api/dispatch` over WebSocket. The server sends today's special order and broadcasts its replacement at midnight UTC. The app applies the bonus once per day, keeps the most recent edition through interruptions and falls back to the bundled menu offline. The subscription contains only `subscribe/1`. Restaurant progress stays on the device.

## Publish from a Mac

Keep `Backend` next to the iOS `SteakCards` source folder. Install Node.js 24 or later, then double-click **Publish.command**. The first run opens Netlify's sign-in and project selection if needed. Create a new project for Blue Hour or select the existing Blue Hour project. The terminal equivalent is `npm --prefix Backend run publish:ios` from the repository root.

The command installs the pinned WebSocket dependency, tests the service, runs a production deploy, contacts the published socket and writes its verified URL to `SteakCards/BlueWireHost.json`. **Build or archive the iPhone app after publication** so it includes that URL. Future backend updates on the same domain work with installed copies. The game has no server configuration screen or player accounts.

Netlify Server supports WebSockets on credit-based plans, including Free, and Enterprise with credits enabled. Its Early Access workflow uses a source build through Netlify CLI or a connected Git repository. The web dashboard’s drag-and-drop deploy uploads static build output. Use **Publish.command** for this server. [Netlify Server setup](https://docs.netlify.com/build/server/get-started/) · [Plan availability](https://docs.netlify.com/build/server/#early-access) · [Deployment methods](https://docs.netlify.com/deploy/create-deploys/)

The folder also works on its own. In that case the publishing command saves `BlueWireHost.json` inside `Backend`. Copy it to the iOS source folder before archiving.

## Local playtest

From `Backend`, run `npm ci` followed by `npm start`. The debug iPhone simulator build automatically connects to `ws://localhost:8787/api/dispatch` until a production URL has been embedded. A release build uses the bundled dispatch schedule until a published host is supplied at build time. Run `npm test` for a loopback WebSocket exchange and the midnight rollover test.

The host serves a live status page at `/` and machine-readable health at `/api/health`. Only Netlify's `public` directory is published as static content.

`GET /api/config` returns a JSON object with the direct Dropbox download link for `Optima8.json` in its `url` field.
