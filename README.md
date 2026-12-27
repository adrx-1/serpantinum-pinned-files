# Pinned Files for Serpantinum

## Install from GitHub

Run this command to install the latest published version:

```sh
serpantinum plugin install adrx-1/serpantinum-pinned-files
```

Then open **Settings → Plugins → Pinned Files** and choose **Elegir archivo**. Serpantinum opens its system file picker, Ski. Each selected file gets its own floating preview; use **Añadir archivo** to add more, up to 32. PNG, JPG/JPEG, GIF, WebP, BMP and SVG are previewed; MP4 videos play muted in a loop. Other file types show their filename and open with the default application.

Every saved file appears as a separate transparent, floating object. Drag with the left button to move it; drag with the right button to resize it. A thick, straight blue outline at the image edge marks resize mode; move the cursor away from the image's top-left corner to grow it and toward that corner to shrink it. The image keeps its aspect ratio, and the clickable outline follows its visible dimensions. Position and size are saved. Left-click opens the file; a right-click without dragging does nothing. Use the settings button or `serpantinum plugin window vam.pinned-files pins toggle` to show or hide all pins.

## Try it from the repository

To test the source checkout instead of installing the published plugin:

```sh
git clone https://github.com/adrx-1/serpantinum-pinned-files.git
cd serpantinum-pinned-files
serpantinum plugin link .
```

Open **Settings → Plugins → Pinned Files**, click **Elegir archivo**, choose `gato-bailando.gif` in Ski, and confirm the selection. The GIF should appear as a floating animated image. Click **Cambiar archivo** to choose a different file for that pin.

To inspect errors:

```sh
serpantinum plugin logs vam.pinned-files -f
```

## Publish

Source repository: https://github.com/adrx-1/serpantinum-pinned-files

Marketplace submission uses Serpantinum's plugin submission form and requires maintainer approval.
