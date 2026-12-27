# Pinned Files for Serpantinum

Add several local files from the plugin settings. Each row previews images and animated GIFs as soon as its path is saved; another empty row appears automatically. Use **Añadir otro archivo** for more entries (up to 32). PNG, JPG/JPEG, GIF, WebP, BMP and SVG are previewed. Other file types show their filename and open with the default application.

Every saved file appears as a separate transparent, floating object. Drag with the left button to move it; drag with the right button to resize it. A thick, straight blue outline at the image edge marks resize mode; move the cursor away from the image's top-left corner to grow it and toward that corner to shrink it. The image keeps its aspect ratio, and the clickable outline follows its visible dimensions. Position and size are saved. Left-click opens the file; a right-click without dragging does nothing. Use the settings button or `serpantinum plugin window vam.pinned-files pins toggle` to show or hide all pins.

## Try it with the included GIF

```sh
git clone https://github.com/adrx-1/serpantinum-pinned-files.git
cd serpantinum-pinned-files
serpantinum plugin link .
realpath gato-bailando.gif
```

Open **Settings → Plugins → Pinned Files**. Copy the absolute path printed by `realpath` into the first **Ruta del archivo** field and press Enter. The GIF should appear as a floating animated image. Use **Añadir otro archivo** to add more local files; each path gets a preview in settings and a separate floating pin.

Use the settings button to show or hide all pins, or run:

```sh
serpantinum plugin window vam.pinned-files pins toggle
```

To inspect errors:

```sh
serpantinum plugin logs vam.pinned-files -f
```

## Publish

Source repository: https://github.com/adrx-1/serpantinum-pinned-files

Marketplace submission uses Serpantinum's plugin submission form and requires maintainer approval.
