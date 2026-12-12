# - # - # - # - # - # - # - # - # - # - # - # - # - # - # - # - # - # - #
# MAP – study extent and fieldwork locations
# Based on RES_map_ESM_projection.R and RES_map_SHAPE_projection.R
# - # - # - # - # - # - # - # - # - # - # - # - # - # - # - # - # - # - #

make_fieldwork_map <- function(
    aoi_path = here::here("data", "extent_raw.gpkg"),
    fieldwork_path = here::here("data", "occurence", "20_23_fieldworks_localities.gpkg"),
    output_path = here::here("outputs", "fieldwork", "fieldwork_map.png"),
    target_epsg = 3035,
    map_padding_m = 10000,
    osm_type = "opentopomap",
    osm_zoomin = 1,
    extent_linewidth = 2,
    point_size = 4,
    point_stroke = 0.2,
    inset_xlim = c(-11, 47),
    inset_ylim = c(27, 62),
    width_mm = 180,
    height_mm = 180,
    dpi = 200,
    overwrite = TRUE
) {
  # Check input and output paths.
  for (path in c(aoi_path, fieldwork_path)) {
    if (!base::file.exists(path)) {
      base::stop("Input file does not exist: ", path)
    }
  }
  if (base::file.exists(output_path) && !overwrite) {
    base::stop("Output already exists and overwrite = FALSE: ", output_path)
  }
  base::dir.create(base::dirname(output_path), recursive = TRUE,
                   showWarnings = FALSE)
  osm_cache <- here::here("data", "__CACHE__", "osm")
  base::dir.create(osm_cache, recursive = TRUE, showWarnings = FALSE)

  # Same tile source and cache as the projection maps.
  rosm::register_tile_source(
    opentopomap = rosm::source_from_url_format(
      url_format = "https://tile.opentopomap.org/${z}/${x}/${y}.png",
      max_zoom = 17,
      attribution = base::paste(
        "Map data © OpenStreetMap contributors;",
        "DEM: SRTM, Sonny;",
        "map style © OpenTopoMap (CC-BY-SA)"
      )
    )
  )

  # Load original study extent and all fieldwork points.
  aoi <- sf::st_read(aoi_path, quiet = TRUE)
  fieldwork <- sf::st_read(fieldwork_path, quiet = TRUE)
  if (base::is.na(sf::st_crs(aoi)) || base::is.na(sf::st_crs(fieldwork))) {
    base::stop("Input layers must have a defined CRS.")
  }
  aoi <- sf::st_transform(sf::st_make_valid(aoi), target_epsg)
  fieldwork <- sf::st_transform(fieldwork, target_epsg)
  fieldwork <- fieldwork[!sf::st_is_empty(fieldwork), ]
  if (base::nrow(fieldwork) == 0L) {
    base::stop("No non-empty fieldwork geometries.")
  }
  if (!base::all(sf::st_geometry_type(fieldwork) %in% c("POINT", "MULTIPOINT"))) {
    base::stop("Fieldwork layer must contain point geometries.")
  }

  # Dissolve internal boundaries; retain the original AOI without masking.
  aoi <- sf::st_union(sf::st_geometry(aoi))
  extent_line <- sf::st_sf(geometry = sf::st_boundary(aoi))

  # Use a small margin around the raw AOI to keep its full outline visible.
  # Include fieldwork points if any are outside the AOI bounding box.
  bb_aoi <- sf::st_bbox(aoi)
  bb_fw <- sf::st_bbox(fieldwork)
  map_xlim <- c(
    base::min(bb_aoi[["xmin"]], bb_fw[["xmin"]]) - map_padding_m,
    base::max(bb_aoi[["xmax"]], bb_fw[["xmax"]]) + map_padding_m
  )
  map_ylim <- c(
    base::min(bb_aoi[["ymin"]], bb_fw[["ymin"]]) - map_padding_m,
    base::max(bb_aoi[["ymax"]], bb_fw[["ymax"]]) + map_padding_m
  )

  # Regional inset – the same style and geographic limits as the projections.
  map_bbox <- sf::st_as_sfc(sf::st_bbox(
    c(xmin = map_xlim[1], ymin = map_ylim[1],
      xmax = map_xlim[2], ymax = map_ylim[2]),
    crs = sf::st_crs(target_epsg)
  ))
  map_bbox_wgs84 <- sf::st_transform(map_bbox, 4326)
  countries <- rnaturalearth::ne_countries(scale = 50, returnclass = "sf")

  inset_map <- ggplot2::ggplot() +
    ggplot2::geom_sf(
      data = countries, fill = "grey92", colour = "grey55", linewidth = 0.18
    ) +
    ggplot2::geom_sf(
      data = map_bbox_wgs84, fill = scales::alpha("#D73027", 0.20),
      colour = "#D73027", linewidth = 0.65
    ) +
    ggplot2::coord_sf(xlim = inset_xlim, ylim = inset_ylim, expand = FALSE) +
    ggplot2::theme_void() +
    ggplot2::theme(
      panel.background = ggplot2::element_rect(
        fill = "white", colour = "black", linewidth = 0.5
      ),
      panel.border = ggplot2::element_rect(
        fill = NA, colour = "black", linewidth = 0.5
      ),
      plot.margin = ggplot2::margin(2, 2, 2, 2)
    )

  # Main map – replace the projection raster and colour bar with two symbols.
  main_map <- ggplot2::ggplot() +
    ggspatial::annotation_map_tile(
      type = osm_type, zoomin = osm_zoomin,
      cachedir = osm_cache, progress = "none"
    ) +
    ggplot2::geom_sf(
      data = extent_line,
      mapping = ggplot2::aes(colour = "Extent práce"),
      linewidth = extent_linewidth,
      show.legend = c(colour = TRUE, fill = FALSE),
      key_glyph = "path"
    ) +
    ggplot2::geom_sf(
      data = fieldwork,
      mapping = ggplot2::aes(fill = "Navštívené lokality"),
      shape = 21,
      colour = "black",
      size = point_size,
      stroke = point_stroke,
      show.legend = c(colour = FALSE, fill = TRUE),
      key_glyph = "point"
    ) +
    ggplot2::scale_colour_manual(
      name = NULL,
      values = c("Extent práce" = "black"),
      guide = ggplot2::guide_legend(order = 1)
    ) +
    ggplot2::scale_fill_manual(
      name = NULL,
      values = c("Navštívené lokality" = "white"),
      guide = ggplot2::guide_legend(
        order = 2,
        override.aes = list(size = 2, stroke = point_stroke)
      )
    ) +
    ggplot2::coord_sf(
      crs = sf::st_crs(target_epsg), datum = sf::st_crs(4326),
      xlim = map_xlim, ylim = map_ylim, expand = FALSE
    ) +
    ggplot2::labs(x = "Zeměpisná délka", y = "Zeměpisná šířka") +
    ggplot2::theme_bw(base_size = 9) +
    ggplot2::theme(
      panel.ontop = TRUE,
      panel.background = ggplot2::element_blank(),
      panel.grid.major = ggplot2::element_line(
        colour = scales::alpha("white", 0.65), linewidth = 0.18,
        linetype = "solid"
      ),
      panel.grid.minor = ggplot2::element_blank(),
      panel.border = ggplot2::element_rect(
        colour = "black", fill = NA, linewidth = 0.7
      ),
      axis.text = ggplot2::element_text(colour = "black", size = 9),
      axis.title = ggplot2::element_text(size = 9),
      plot.title = ggplot2::element_text(face = "italic", size = 11, hjust = 0),
      legend.position = "bottom",
      legend.box = "vertical",
      legend.box.just = "left",
      legend.direction = "horizontal",
      legend.title = ggplot2::element_text(size = 8),
      legend.text = ggplot2::element_text(size = 10),
      legend.key = ggplot2::element_blank(),
      legend.key.height = grid::unit(4, "mm"),
      legend.key.width = grid::unit(8, "mm"),
      legend.background = ggplot2::element_blank(),
      legend.box.background = ggplot2::element_rect(
        fill = scales::alpha("white", 0.88), colour = "black", linewidth = 0.35
      ),
      legend.margin = ggplot2::margin(0, 0, 0, 0),
      legend.box.margin = ggplot2::margin(4, 15, 3, 10),
      plot.margin = ggplot2::margin(8, 5, 5, 5)
    )

  # Same final composition as the existing projection maps.
  fieldwork_legend <- cowplot::get_legend(main_map)
  main_map <- main_map + ggplot2::theme(legend.position = "none")
  final_map <- cowplot::ggdraw(main_map) +
    cowplot::draw_grob(
      fieldwork_legend, x = 0.1, y = 0.1, width = 0.30, height = 0.105
    ) +
    cowplot::draw_plot(
      inset_map, x = 0.715, y = 0.7, width = 0.27, height = 0.27
    ) +
    cowplot::draw_label(
      base::paste(
        "Map data © OpenStreetMap contributors;",
        "DEM: SRTM, Sonny;", "© OpenTopoMap"
      ),
      x = 0.97, y = 0.97, hjust = 1, vjust = 1,
      size = 6.5, colour = "grey30"
    )

  output_device <- if (base::requireNamespace("ragg", quietly = TRUE)) {
    ragg::agg_png
  } else {
    "png"
  }
  ggplot2::ggsave(
    filename = output_path, plot = final_map, device = output_device,
    width = width_mm, height = height_mm, units = "mm", dpi = dpi, bg = "white"
  )
  base::message("Map saved to: ", output_path)
  base::invisible(list(output = output_path, plot = final_map))
}

# RUN
fieldwork_map <- make_fieldwork_map()
