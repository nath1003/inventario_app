import 'package:flutter/material.dart';
import 'package:charts_flutter/flutter.dart' as charts;
import '../../models/consumo.dart';

class ReporteConsumo extends StatefulWidget {
  @override
  State<ReporteConsumo> createState() => _ReporteConsumoState();
}

class _ReporteConsumoState extends State<ReporteConsumo> {
  DateTime fechaInicio = DateTime.now().subtract(Duration(days: 30));
  DateTime fechaFin = DateTime.now();
  String producto = '';
  String categoria = '';
  String proveedor = '';

  final List<Consumo> datosMock = [
    Consumo(producto: 'Arroz', categoria: 'Grano', proveedor: 'Proveedor A', cantidadConsumida: 50, stockRestante: 20),
    Consumo(producto: 'Aceite', categoria: 'Líquido', proveedor: 'Proveedor B', cantidadConsumida: 30, stockRestante: 10),
    Consumo(producto: 'Leche', categoria: 'Lácteo', proveedor: 'Proveedor C', cantidadConsumida: 40, stockRestante: 15),
  ];

  List<Consumo> get datosFiltrados {
    return datosMock.where((c) {
      final dentroRango = true; // Simulación
      final coincideProducto = producto.isEmpty || c.producto.toLowerCase().contains(producto.toLowerCase());
      final coincideCategoria = categoria.isEmpty || c.categoria.toLowerCase().contains(categoria.toLowerCase());
      final coincideProveedor = proveedor.isEmpty || c.proveedor.toLowerCase().contains(proveedor.toLowerCase());
      return dentroRango && coincideProducto && coincideCategoria && coincideProveedor;
    }).toList();
  }

  Widget buildGrafico() {
    final series = [
      charts.Series<Consumo, String>(
        id: 'Consumo',
        domainFn: (Consumo c, _) => c.producto,
        measureFn: (Consumo c, _) => c.cantidadConsumida,
        data: datosFiltrados,
        labelAccessorFn: (Consumo c, _) => '${c.cantidadConsumida}',
      )
    ];

    return SizedBox(
      height: 200,
      child: charts.BarChart(
        series,
        animate: true,
        vertical: true,
        barRendererDecorator: charts.BarLabelDecorator<String>(),
        domainAxis: charts.OrdinalAxisSpec(),
      ),
    );
  }

  void exportar() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Exportar a PDF/Excel (simulado)')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Reporte de Consumo')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Filtros
            Row(
              children: [
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(labelText: 'Producto'),
                    onChanged: (v) => setState(() => producto = v),
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(labelText: 'Categoría'),
                    onChanged: (v) => setState(() => categoria = v),
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(labelText: 'Proveedor'),
                    onChanged: (v) => setState(() => proveedor = v),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),

            // Gráfico
            buildGrafico(),
            SizedBox(height: 20),

            // Tabla
            Expanded(
              child: SingleChildScrollView(
                child: DataTable(
                  columns: const [
                    DataColumn(label: Text('Producto')),
                    DataColumn(label: Text('Categoría')),
                    DataColumn(label: Text('Proveedor')),
                    DataColumn(label: Text('Consumido')),
                    DataColumn(label: Text('Stock')),
                  ],
                  rows: datosFiltrados.map((c) {
                    return DataRow(cells: [
                      DataCell(Text(c.producto)),
                      DataCell(Text(c.categoria)),
                      DataCell(Text(c.proveedor)),
                      DataCell(Text('${c.cantidadConsumida}')),
                      DataCell(Text('${c.stockRestante}')),
                    ]);
                  }).toList(),
                ),
              ),
            ),

            // Botón exportar
            ElevatedButton.icon(
              onPressed: exportar,
              icon: Icon(Icons.download),
              label: Text('Exportar'),
            ),
          ],
        ),
      ),
    );
  }
}
