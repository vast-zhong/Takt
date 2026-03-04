import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fl_chart/fl_chart.dart';
import '../providers/practice_provider.dart';

class StatisticsScreen extends StatelessWidget {
  const StatisticsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('练习统计'),
        backgroundColor: Colors.transparent,
      ),
      body: Consumer<PracticeProvider>(
        builder: (context, provider, child) {
          if (provider.records.isEmpty) {
            return const Center(
              child: Text(
                '暂无练习记录\n快去开始第一次训练吧！',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white54, fontSize: 16),
              ),
            );
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildSummaryCards(provider),
                const SizedBox(height: 24),
                const Text(
                  '最近练习趋势',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                _buildChart(provider),
                const SizedBox(height: 24),
                const Text(
                  '历史记录',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                _buildHistoryList(provider),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildSummaryCards(PracticeProvider provider) {
    return Row(
      children: [
        Expanded(
          child: _buildCard(
            '总时长',
            '${(provider.totalPracticeSeconds / 60).toStringAsFixed(1)}',
            '分钟',
            Colors.blue,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: _buildCard(
            '总和弦',
            '${provider.totalChordsPracticed}',
            '个',
            Colors.green,
          ),
        ),
      ],
    );
  }

  Widget _buildCard(String title, String value, String unit, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[850],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: TextStyle(color: Colors.white70)),
          const SizedBox(height: 8),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                value,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
              const SizedBox(width: 4),
              Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Text(unit, style: TextStyle(color: Colors.white54)),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildChart(PracticeProvider provider) {
    // Simple Line Chart showing duration per session
    // For demo, we take last 7 records
    final records = provider.records.take(7).toList().reversed.toList();
    
    return Container(
      height: 200,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[850],
        borderRadius: BorderRadius.circular(12),
      ),
      child: LineChart(
        LineChartData(
          gridData: FlGridData(show: false),
          titlesData: FlTitlesData(show: false),
          borderData: FlBorderData(show: false),
          lineBarsData: [
            LineChartBarData(
              spots: List.generate(records.length, (index) {
                return FlSpot(
                  index.toDouble(),
                  records[index].durationSeconds.toDouble(),
                );
              }),
              isCurved: true,
              color: Colors.orange,
              barWidth: 3,
              dotData: FlDotData(show: true),
              belowBarData: BarAreaData(
                show: true,
                color: Colors.orange.withOpacity(0.2),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHistoryList(PracticeProvider provider) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: provider.records.length,
      itemBuilder: (context, index) {
        final record = provider.records[index];
        return ListTile(
          contentPadding: EdgeInsets.zero,
          title: Text('${record.date.toString().split('.')[0]}'),
          subtitle: Text('时长: ${record.durationSeconds}s | 和弦: ${record.chordCount}'),
          trailing: Text(
            'BPM ${record.avgBpm.toStringAsFixed(0)}',
            style: const TextStyle(color: Colors.orange),
          ),
        );
      },
    );
  }
}
