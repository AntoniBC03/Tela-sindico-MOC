import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class DashboardPage extends StatelessWidget {
  DashboardPage({super.key});

  final List<_AreaData> _areaData = [
    _AreaData('Salão', 35),
    _AreaData('Churrasquei...', 28),
    _AreaData('Quadra', 20),
    _AreaData('Piscina', 17),
  ];

  final List<_AreaData> _solicitacoesMes = [
    _AreaData('Jan', 45),
    _AreaData('Fev', 52),
    _AreaData('Mar', 38),
    _AreaData('Abr', 61),
    _AreaData('Mai', 55),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FA),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Dashboard",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF212121),
                ),
              ),
              const SizedBox(height: 24),
              Wrap(
                spacing: 16,
                runSpacing: 16,
                children: [
                  _kpiTile(
                    title: "Agendamentos Ativos",
                    value: "12",
                    icon: Icons.event_note,
                    subtitle: "+2 hoje",
                    subtitleColor: Colors.green,
                  ),
                  _kpiTile(
                    title: "Áreas em Uso",
                    value: "3",
                    icon: Icons.home_outlined,
                    subtitle: "2 disponíveis",
                    subtitleColor: Colors.green,
                  ),
                  _kpiTile(
                    title: "Solicitações Pendentes",
                    value: "8",
                    icon: Icons.insert_drive_file_outlined,
                    subtitle: "-3 vs ontem",
                    subtitleColor: Colors.red,
                  ),
                  _kpiTile(
                    title: "Moradores",
                    value: "156",
                    icon: Icons.person_outline,
                    subtitle: "+4 este mês",
                    subtitleColor: Colors.green,
                  ),
                ],
              ),
              const SizedBox(height: 32),
              Row(
                children: [
                  Expanded(
                    child: SfCircularChart(
                      title: ChartTitle(text: "Uso das Áreas Comuns"),
                      legend: const Legend(isVisible: true),
                      series: <PieSeries<_AreaData, String>>[
                        PieSeries<_AreaData, String>(
                          dataSource: _areaData,
                          xValueMapper: (_AreaData data, _) => data.area,
                          yValueMapper: (_AreaData data, _) => data.uso,
                          dataLabelSettings:
                              const DataLabelSettings(isVisible: true),
                        )
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: SfCartesianChart(
                      title: ChartTitle(text: "Solicitações por Mês"),
                      primaryXAxis: CategoryAxis(),
                      series: <ColumnSeries<_AreaData, String>>[
                        ColumnSeries<_AreaData, String>(
                          dataSource: _solicitacoesMes,
                          xValueMapper: (_AreaData data, _) => data.area,
                          yValueMapper: (_AreaData data, _) => data.uso,
                          dataLabelSettings:
                              const DataLabelSettings(isVisible: true),
                          color: Color(0xFF1E88E5),
                        )
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _kpiTile({
    required String title,
    required String value,
    required IconData icon,
    required String subtitle,
    required Color subtitleColor,
  }) {
    return SizedBox(
      width: 250,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: const Color(0xFFE5E7EB)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 30, color: const Color(0xFF1E88E5)),
            const SizedBox(height: 10),
            Text(title,
                style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF6B7280))),
            const SizedBox(height: 6),
            Text(value,
                style: const TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF111827))),
            const SizedBox(height: 4),
            Text(subtitle,
                style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: subtitleColor)),
          ],
        ),
      ),
    );
  }
}

class _AreaData {
  final String area;
  final double uso;
  _AreaData(this.area, this.uso);
}
