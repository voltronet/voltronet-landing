locals {
  site_root = abspath("${path.module}/..")
  static_files = toset([
    for f in fileset(local.site_root, "**") : f
    if !startswith(f, "infra/") &&
      !startswith(f, ".git/") &&
      !startswith(f, ".github/") &&
      !startswith(f, "Screenshot ") &&
      !endswith(f, ".md") &&
      !endswith(f, ".sh") &&
      !contains(["index.html", ".gitignore", "Dockerfile", "LICENSE", "nginx.conf"], f)
  ])

  mime_types = {
    "css"  = "text/css; charset=utf-8"
    "js"   = "application/javascript; charset=utf-8"
    "svg"  = "image/svg+xml"
    "png"  = "image/png"
    "jpg"  = "image/jpeg"
    "jpeg" = "image/jpeg"
    "webp" = "image/webp"
    "json" = "application/json"
  }
}
