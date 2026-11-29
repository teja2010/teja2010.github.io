# Notes layout

These are the mdBook notes. The site builds them into `/notes/`.
This file is not a page: mdBook only publishes files listed in `SUMMARY.md`.

To add a chapter:

1. Create the Markdown file, e.g. `notes/N/6_New_Topic.md`, starting with a `# Title` line.
2. Add a line to `SUMMARY.md` where it should appear in the sidebar:

   ```
   - [N6 New topic](./N/6_New_Topic.md)
   ```

   An empty link, `- [Title]()`, makes a draft entry with no page yet.

3. Link to other pages with relative paths, e.g. `[Packet RX](2_Packet_RX_Basic.md)`.
   Link to the rest of the site with absolute paths, e.g. `[Blog](/blog/)`.
4. Images go in an `imgs/` folder next to the page: `![alt](imgs/picture.png)`.

Build and preview with `./build.sh --run`, then open http://localhost:8000/notes/.
