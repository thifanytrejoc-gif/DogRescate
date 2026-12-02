
<?php

require_once("./dompdf/autoload.inc.php");
use Dompdf\Dompdf;

$html = '<html>
    <body>
        <p>Hola mundo</p>
    </body>
</html>';

$dompdf = new Dompdf();
$dompdf->loadHtml($html);
$dompdf->render();
$dompdf->stream("reporte1.pdf", array("Attachment" => true));

?>

