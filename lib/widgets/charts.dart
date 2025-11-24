import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

/// Pizza: Uso das Áreas Comuns (dados mock)
class UsageAreasChart extends StatelessWidget {
  final List<_AreaData> data;
  const UsageAreasChart({
    super.key,
    this.data = const [
      _AreaData('Salão', 35),
      _AreaData('Churrasqueira', 28),
      _AreaData('Quadra', 22),
      _AreaData('Piscina', 15),
    ],
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 250,
      child: SfCircularChart(
        legend: const Legend(isVisible: true, position: LegendPosition.bottom),
        series: <PieSeries<_AreaData, String>>[
          PieSeries<_AreaData, String>(
            dataSource: data,
            xValueMapper: (_AreaData d, _) => d.area,
            yValueMapper: (_AreaData d, _) => d.uso,
            dataLabelSettings: const DataLabelSettings(isVisible: true),
          ),
        ],
      ),
    );
  }
}

/// Linha: Solicitações por Mês (dados mock)
class RequestsByMonthChart extends StatelessWidget {
  final List<_SolicData> data;
  const RequestsByMonthChart({
    super.key,
    this.data = const [
      _SolicData('Jan', 42),
      _SolicData('Fev', 38),
      _SolicData('Mar', 50),
      _SolicData('Abr', 46),
      _SolicData('Mai', 62),
      _SolicData('Jun', 57),
    ],
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 250,
      child: SfCartesianChart(
        primaryXAxis: CategoryAxis(),
        series: <ChartSeries<_SolicData, String>>[
          LineSeries<_SolicData, String>(
            dataSource: data,
            xValueMapper: (_SolicData d, _) => d.mes,
            yValueMapper: (_SolicData d, _) => d.valor,
            markerSettings: const MarkerSettings(isVisible: true),
          ),
        ],
      ),
    );
  }
}

/// Tipos internos (mock)
class _AreaData {
  const _AreaData(this.area, this.uso);
  final String area;
  final double uso;
}

class _SolicData {
  const _SolicData(this.mes, this.valor);
  final String mes;
  final double valor;
}
