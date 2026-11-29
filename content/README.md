# Content layout

Hugo reads only this folder. The mdBook notes live in `notes/`, not here.

```
content/
  _index.md            home page (/)
  blog/
    _index.md          blog list page (/blog/)
    <slug>.md          one post per file, or <slug>/index.md for a post with images
                       -> /blog/<slug>/
  projects/
    _index.md          projects list page (/projects/)
    <project>/
      _index.md        project description (/projects/<project>/)
      <post>.md        dated project post -> /projects/<project>/<post>/
```

- Every post needs a `title` and `date` in its front matter (`+++ ... +++`).

Example blog post, saved as `content/blog/my-first-post.md`:

```
+++
title = "My first post"
date = "2026-11-28"
+++

Write the post here in Markdown.
```

Example project post, saved as `content/projects/my-project/first-update.md`:

```
+++
title = "First update"
date = "2026-11-28"
+++

Write the project note here in Markdown.
```
- Blog post URLs come from the title, so `title = "Hello"` gives `/blog/hello/`.
- Project posts have no dates shown on the page. That's intended.
- Add new project folders only when you have a project to write about.
- The home page body is in `_index.md`. Edit it there.
- Run `./build.sh` to build; `./build.sh --run` builds and serves on port 8000.
