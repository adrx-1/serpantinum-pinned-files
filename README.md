# Pinned Files for Serpantinum

Add several local files from the plugin settings. Each row previews images and animated GIFs as soon as its path is saved; another empty row appears automatically. Use **Añadir otro archivo** for more entries (up to 32). PNG, JPG/JPEG, GIF, WebP, BMP and SVG are previewed. Other file types show their filename and open with the default application.

Every saved file appears as a separate transparent, floating object. Drag with the left button to move it; drag with the right button to resize it. A thick, straight blue outline at the image edge marks resize mode; move the cursor away from the image's top-left corner to grow it and toward that corner to shrink it. The image keeps its aspect ratio, and the clickable outline follows its visible dimensions. Position and size are saved. Left-click opens the file; a right-click without dragging does nothing. Use the settings button or `serpantinum plugin window vam.pinned-files pins toggle` to show or hide all pins.

## Try it

```sh
serpantinum plugin link /path/to/serpantinum-pinned-files
```

Open **Settings → Plugins → Pinned Files**. Paste an absolute path into a row and press Enter, for example `/home/you/Pictures/reference.gif`. Use **Añadir otro archivo** or the new blank row to add another one.

Right-click any pinned item to close the overlay. Reopen all pins with:

```sh
serpantinum plugin window vam.pinned-files pins toggle
```

To inspect errors:

```sh
serpantinum plugin logs vam.pinned-files -f
```

## Publish

A public GitHub repository with these files at its root and a preview image is required. Submit the repository through Serpantinum's plugin submission form; listing requires maintainer approval.
