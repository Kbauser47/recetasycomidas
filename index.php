<?php include("header.php"); ?>
<main>
  <section class="categorias">
    <div class="botones-index">
      <div class="izq">
        <a href="index.php?cat=1" style = "background-image: url('images/sopas.jpeg');">Sopas</a>
        <a href="index.php?cat=2" style = "background-image: url('images/segundos.jpeg');">Segundos</a>
      </div>
      <div class="centro">
          <h1>AFOC</h1>
          <h4>Apredizaje de comida<br>boliviana-simple,<br>saludable y accesible</h4>
      </div>
      <div class="der">
        <a href="index.php?cat=3" style = "background-image: url('images/jugos.jpeg');">Jugos</a>
      <a href="index.php" style = "background-image: url('images/gen.jpg');">Todos</a>
      </div>
    </div>
  </section>

    <div class="productos">
      <h1 style = "color: #4c574dff;">Recetas</h1>
      <hr>
      <?php
      include("conexion.php");

      $categoria = isset($_GET['cat']) ? intval($_GET['cat']) : 0;

      if ($categoria > 0) {
          $sql = "SELECT p.id, p.nombre, p.descripcion, p.precio, p.tiempo_preparacion, p.imagen, c.nombre AS categoria 
                  FROM productos p 
                  INNER JOIN categorias c ON p.categoria_id = c.id 
                  WHERE c.id = $categoria";
      } else {
          $sql = "SELECT p.id, p.nombre, p.descripcion, p.precio, p.tiempo_preparacion, p.imagen, c.nombre AS categoria 
                  FROM productos p 
                  INNER JOIN categorias c ON p.categoria_id = c.id";
      }

      $resultado = $conn->query($sql);

      if ($resultado->num_rows > 0) {
          while($row = $resultado->fetch_assoc()) {
              echo "<div class='producto'>";
              echo "<img src='images/".$row['imagen']."' alt='".$row['nombre']."' '>";
              echo "<h3>".$row['nombre']."</h3>";
              echo "<p>".$row['descripcion']."</p>";
              echo "<p><strong>Precio aproximado:</strong> Bs ".$row['precio']."</p>";
              echo "<p><strong>Tiempo aproximado:</strong> ".$row['tiempo_preparacion']."</p>";
              echo "<p><strong>Tipo:</strong> ".$row['categoria']."</p>";
              echo "<a href='detalle.php?id=".$row['id']."'>Ver Detalles</a>";
              echo "</div>";
          }
      } else {
          echo "<p>No hay productos en esta categoría.</p>";
      }
      ?>
    </div>
  </section>
</main>
<?php include("footer.php"); ?>
