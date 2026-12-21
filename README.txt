CINEFINDER - UIKit + Storyboard + OMDb

ESTRUCTURA
- Data/MovieDto.swift: modelos Decodable para búsqueda y detalle.
- Utils/MovieApi.swift: llamadas a OMDb.
- ViewsCell/MovieViewCell.swift: celda de resultados (Kingfisher).
- ViewsControllers/ListViewController.swift: búsqueda y tabla.
- ViewsControllers/DetailViewController.swift: ficha de película.
- Views/Main.storyboard: navegación, lista, celda prototipo y detalle con conexiones.

ANTES DE EJECUTAR
1. Abre CineFinder.xcodeproj en Xcode.
2. En Utils/MovieApi.swift, sustituye PON_AQUI_TU_API_KEY por tu clave de OMDb.
3. Espera a que Xcode resuelva el paquete Swift Kingfisher. Si no lo hace: File > Packages > Resolve Package Versions.
4. Selecciona un simulador iPhone y pulsa Run.

USO
- Escribe el nombre de una película en la barra y pulsa Buscar/Intro.
- Toca un resultado para abrir su ficha completa.

NOTAS
- El Storyboard ya contiene la Navigation Controller, ListViewController, UITableView, celda prototipo MovieViewCell con reuse identifier 'Movie Cell', outlets de la celda, segue 'showDetail' y DetailViewController con sus outlets.
- No se incluye una clave API.
- Requiere iOS 15 o posterior.
