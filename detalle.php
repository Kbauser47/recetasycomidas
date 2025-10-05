<?php include("header.php"); ?>
<main>
<?php
include("conexion.php");

$id = isset($_GET['id']) ? intval($_GET['id']) : 0;

$sql = "SELECT p.nombre, p.descripcion, p.precio, p.tiempo_preparacion, p.imagen, p.ingredientes, p.pasos, c.nombre AS categoria
        FROM productos p 
        INNER JOIN categorias c ON p.categoria_id = c.id
        WHERE p.id = $id";

$resultado = $conn->query($sql);

if ($resultado->num_rows > 0) {
    $row = $resultado->fetch_assoc();
    ?>
    <section class="detalle-producto">
        <h1><?php echo $row['nombre']; ?></h1>
        <div class="detalle-contenido">
            <div class="ingredientes">
                <h2>Ingredientes</h2>
                <ul>
                    <?php
                    $ingredientes = explode("\n", $row['ingredientes']); // separa por línea
                    foreach($ingredientes as $ing) {
                        echo "<li>".htmlspecialchars($ing)."</li>";
                    }
                    ?>
                </ul>
            </div>
            <div class="imagen-producto">
                <img src="images/<?php echo $row['imagen']; ?>" alt="<?php echo $row['nombre']; ?>">
            </div>
        </div>
        <div class="preparacion">
            <h2 style = "text-align:center;">Preparación</h2>
            <ol>
                <?php
                $pasos = explode("\n", $row['pasos']); // separa por línea
                foreach($pasos as $paso) {
                    echo "<li><p>".htmlspecialchars($paso)."</p></li>";
                }
                ?>
            </ol>
        </div>
    </section>
<?php
} else {
    echo "<p>Producto no encontrado.</p>";
}
?>
</main>
<?php include("footer.php"); ?>
