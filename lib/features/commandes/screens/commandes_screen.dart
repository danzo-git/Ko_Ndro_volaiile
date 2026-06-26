import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../shared/widgets/order_card.dart';

class CommandesScreen extends ConsumerStatefulWidget {
  const CommandesScreen({super.key});

  @override
  ConsumerState<CommandesScreen> createState() => _CommandesScreenState();
}

class _CommandesScreenState extends ConsumerState<CommandesScreen> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Mes Commandes', style: TextStyle(fontWeight: FontWeight.bold)),
          elevation: 0,
          backgroundColor: Colors.transparent,
          bottom: const TabBar(
            tabs: [
              Tab(text: 'En cours'),
              Tab(text: 'Historique'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            // Onglet En cours
            ListView(
              padding: const EdgeInsets.all(16.0),
              children: [
                OrderCard(
                  orderId: '#CMD-2023-004',
                  date: 'Aujourd\'hui, 10:30',
                  total: '120 000 FCFA',
                  status: OrderStatus.inTransit,
                  onReorder: () {},
                ),
                OrderCard(
                  orderId: '#CMD-2023-005',
                  date: 'Hier, 15:45',
                  total: '85 000 FCFA',
                  status: OrderStatus.pending,
                  onReorder: () {},
                ),
              ],
            ),
            // Onglet Historique
            ListView(
              padding: const EdgeInsets.all(16.0),
              children: [
                OrderCard(
                  orderId: '#CMD-2023-003',
                  date: '12 Octobre 2023',
                  total: '210 000 FCFA',
                  status: OrderStatus.delivered,
                  onReorder: () {},
                ),
                OrderCard(
                  orderId: '#CMD-2023-002',
                  date: '05 Octobre 2023',
                  total: '95 000 FCFA',
                  status: OrderStatus.delivered,
                  onReorder: () {},
                ),
                OrderCard(
                  orderId: '#CMD-2023-001',
                  date: '28 Septembre 2023',
                  total: '150 000 FCFA',
                  status: OrderStatus.cancelled,
                  onReorder: () {},
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
